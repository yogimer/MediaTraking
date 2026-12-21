import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:media_tracking/data/catalog.dart';
import 'package:media_tracking/data/tmdb_catalog.dart';
import 'package:media_tracking/domain/models.dart';

void main() {
  final requests = <http.Request>[];
  TmdbCatalog catalog(Object? Function(Uri) answer, {String key = 'abc'}) {
    requests.clear();
    return TmdbCatalog(
      credential: key,
      region: 'IN',
      client: MockClient((r) async {
        requests.add(r);
        final body = answer(r.url);
        return body is int
            ? http.Response('{}', body)
            : http.Response.bytes(utf8.encode(jsonEncode(body)), 200);
      }),
    );
  }

  test('search keeps movies and series and drops people', () async {
    final results = await catalog(
      (_) => {
        'results': [
          {
            'id': 1,
            'media_type': 'tv',
            'name': 'Shōgun',
            'first_air_date': '2024-02-27',
          },
          {
            'id': 2,
            'media_type': 'movie',
            'title': 'Dune',
            'release_date': '',
            'poster_path': null,
          },
          {'id': 3, 'media_type': 'person', 'name': 'Someone'},
        ],
      },
    ).search('x & y');
    expect(results.map((r) => (r.id, r.name, r.year)), [
      ('tv:1', 'Shōgun', 2024),
      ('movie:2', 'Dune', null),
    ]);
    expect(requests.single.url.queryParameters['query'], 'x & y');
    expect(requests.single.url.queryParameters['api_key'], 'abc');
  });

  test('a read access token goes in the header, not the URL', () async {
    final token = 'e' * 200;
    await catalog((_) => {'results': []}, key: token).trending();
    expect(requests.single.headers['Authorization'], 'Bearer $token');
    expect(requests.single.url.toString(), isNot(contains(token)));
  });

  test('series load seasons in groups of 20', () async {
    final details = await catalog((url) {
      final append = url.queryParameters['append_to_response']!;
      if (append == 'credits,videos') {
        return {
          'id': 9,
          'name': 'Long one',
          'status': 'Returning Series',
          'episode_run_time': [24],
          'seasons': [
            for (var s = 0; s <= 24; s++) {'season_number': s},
          ],
        };
      }
      return {
        for (final s in append.split(','))
          s: {
            'episodes': [
              {
                'episode_number': 1,
                'name': '',
                'air_date': '',
                'runtime': null,
              },
            ],
          },
      };
    }).details('tv:9');
    expect(requests, hasLength(3));
    expect(details.episodes, hasLength(25));
    expect(details.ended, isFalse);
    final e = details.episodes.last;
    expect(
      (e.season, e.name, e.airDate, e.runtime),
      (24, 'Episode 1', null, 24),
    );
  });

  test('movies use the release date for the region', () async {
    final details = await catalog(
      (_) => {
        'id': 5,
        'title': 'M',
        'release_date': '2024-03-01',
        'runtime': 0,
        'release_dates': {
          'results': [
            {
              'iso_3166_1': 'IN',
              'release_dates': [
                {'type': 1, 'release_date': '2024-02-01T00:00:00.000Z'},
                {'type': 3, 'release_date': '2024-03-15T00:00:00.000Z'},
              ],
            },
          ],
        },
        'videos': {
          'results': [
            {'site': 'YouTube', 'type': 'Trailer', 'key': 'k1'},
          ],
        },
      },
    ).details('movie:5');
    expect(details.summary.type, MediaType.movie);
    expect(details.releaseDate, '2024-03-15');
    expect(details.runtime, isNull);
    expect(details.trailerUrl, 'https://www.youtube.com/watch?v=k1');
  });

  test('errors have messages people can read', () async {
    for (final code in [401, 429, 500]) {
      await expectLater(
        catalog((_) => code).trending(),
        throwsA(isA<CatalogException>()),
      );
    }
  });
}
