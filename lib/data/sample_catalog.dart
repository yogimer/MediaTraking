import '../domain/models.dart';
import 'catalog.dart';

/// A small built-in catalog, so the app runs before a TMDB key is set up. Ids
/// match TMDB, so titles tracked here pick up full details once a key is added.
/// Episode names and air dates are only filled in where they are known.
class SampleCatalog implements Catalog {
  const SampleCatalog();

  @override
  Future<List<TitleSummary>> search(String query) async {
    final q = _fold(query);
    return [
      for (final t in _titles)
        if (_fold(t.summary.name).contains(q)) t.summary,
    ];
  }

  @override
  Future<List<TitleSummary>> trending() async => [
    for (final t in _titles)
      if (t.summary.type == MediaType.series) t.summary,
  ];

  @override
  Future<List<TitleSummary>> popularMovies() async => [
    for (final t in _titles)
      if (t.summary.type == MediaType.movie) t.summary,
  ];

  @override
  Future<TitleDetails> details(String id) async => _titles.firstWhere(
    (t) => t.summary.id == id,
    orElse: () => throw const CatalogException(
      'This title needs a TMDB key. Add one in Settings.',
    ),
  );

  static String _fold(String s) => s.toLowerCase().replaceAll('ō', 'o');
}

TitleDetails _series(
  int id,
  String name,
  int year,
  String overview, {
  required List<String> genres,
  required int runtime,
  required List<EpisodeInfo> episodes,
  List<CastMember> cast = const [],
  bool ended = false,
}) => TitleDetails(
  summary: TitleSummary(
    id: 'tv:$id',
    type: MediaType.series,
    name: name,
    year: year,
    overview: overview,
  ),
  genres: genres,
  ended: ended,
  cast: cast,
  episodes: [
    for (final e in episodes)
      EpisodeInfo(
        season: e.season,
        number: e.number,
        name: e.name,
        airDate: e.airDate,
        runtime: runtime,
      ),
  ],
);

TitleDetails _movie(
  int id,
  String name,
  int year,
  int runtime,
  List<String> genres,
  String overview, [
  List<CastMember> cast = const [],
]) => TitleDetails(
  summary: TitleSummary(
    id: 'movie:$id',
    type: MediaType.movie,
    name: name,
    year: year,
    overview: overview,
  ),
  genres: genres,
  runtime: runtime,
  cast: cast,
);

/// A season without known episode names. All episodes carry the premiere date.
List<EpisodeInfo> _season(int season, int count, String airDate) => [
  for (var i = 1; i <= count; i++)
    EpisodeInfo(
      season: season,
      number: i,
      name: 'Episode $i',
      airDate: airDate,
    ),
];

List<EpisodeInfo> _named(int season, List<(String, String)> episodes) => [
  for (final (i, (name, date)) in episodes.indexed)
    EpisodeInfo(season: season, number: i + 1, name: name, airDate: date),
];

final List<TitleDetails> _titles = [
  _series(
    126308,
    'Shōgun',
    2024,
    'An English navigator shipwrecked in feudal Japan is pulled into a struggle between rival lords.',
    genres: ['Drama', 'History'],
    runtime: 58,
    cast: const [
      CastMember('Hiroyuki Sanada', 'Yoshii Toranaga'),
      CastMember('Cosmo Jarvis', 'John Blackthorne'),
      CastMember('Anna Sawai', 'Toda Mariko'),
      CastMember('Takehiro Hira', 'Ishido Kazunari'),
    ],
    episodes: _named(1, const [
      ('Anjin', '2024-02-27'),
      ('Servants of Two Masters', '2024-02-27'),
      ('Tomorrow Is Tomorrow', '2024-03-05'),
      ('The Eightfold Fence', '2024-03-12'),
      ('Broken to the Fist', '2024-03-19'),
      ('Ladies of the Willow World', '2024-03-26'),
      ('A Stick of Time', '2024-04-02'),
      ('The Abyss of Life', '2024-04-09'),
      ('Crimson Sky', '2024-04-16'),
      ('A Dream of a Dream', '2024-04-23'),
    ]),
  ),
  _series(
    106379,
    'Fallout',
    2024,
    'Two hundred years after the bombs fell, a vault dweller leaves her shelter and finds out what the surface has become.',
    genres: ['Sci-fi', 'Action'],
    runtime: 58,
    cast: const [
      CastMember('Ella Purnell', 'Lucy MacLean'),
      CastMember('Aaron Moten', 'Maximus'),
      CastMember('Walton Goggins', 'The Ghoul'),
    ],
    episodes: _named(1, const [
      ('The End', '2024-04-10'),
      ('The Target', '2024-04-10'),
      ('The Head', '2024-04-10'),
      ('The Ghouls', '2024-04-10'),
      ('The Past', '2024-04-10'),
      ('The Trap', '2024-04-10'),
      ('The Radio', '2024-04-10'),
      ('The Beginning', '2024-04-10'),
    ]),
  ),
  _series(
    66732,
    'Stranger Things',
    2016,
    'When a boy vanishes from a small Indiana town, his friends uncover a secret lab, strange forces and a girl with powers.',
    genres: ['Sci-fi', 'Drama', 'Mystery'],
    runtime: 60,
    ended: true,
    cast: const [
      CastMember('Millie Bobby Brown', 'Eleven'),
      CastMember('Finn Wolfhard', 'Mike Wheeler'),
      CastMember('Winona Ryder', 'Joyce Byers'),
      CastMember('David Harbour', 'Jim Hopper'),
    ],
    episodes: [
      ..._season(1, 8, '2016-07-15'),
      ..._season(2, 9, '2017-10-27'),
      ..._season(3, 8, '2019-07-04'),
      ..._season(4, 9, '2022-05-27'),
      ..._season(5, 8, '2025-11-26'),
    ],
  ),
  _series(
    1396,
    'Breaking Bad',
    2008,
    'A chemistry teacher with a cancer diagnosis starts making meth to provide for his family.',
    genres: ['Drama', 'Crime'],
    runtime: 47,
    ended: true,
    cast: const [
      CastMember('Bryan Cranston', 'Walter White'),
      CastMember('Aaron Paul', 'Jesse Pinkman'),
      CastMember('Anna Gunn', 'Skyler White'),
    ],
    episodes: [
      ..._season(1, 7, '2008-01-20'),
      ..._season(2, 13, '2009-03-08'),
      ..._season(3, 13, '2010-03-21'),
      ..._season(4, 13, '2011-07-17'),
      ..._season(5, 16, '2012-07-15'),
    ],
  ),
  _series(
    93405,
    'Squid Game',
    2021,
    "Hundreds of people deep in debt accept an invitation to play children's games for a huge prize, at a deadly cost.",
    genres: ['Drama', 'Mystery', 'Action'],
    runtime: 55,
    ended: true,
    cast: const [
      CastMember('Lee Jung-jae', 'Seong Gi-hun'),
      CastMember('Lee Byung-hun', 'The Front Man'),
    ],
    episodes: [
      ..._season(1, 9, '2021-09-17'),
      ..._season(2, 7, '2024-12-26'),
      ..._season(3, 6, '2025-06-27'),
    ],
  ),
  _series(
    100088,
    'The Last of Us',
    2023,
    'Twenty years after a fungal outbreak, a hardened survivor escorts a teenage girl across a ruined United States.',
    genres: ['Drama', 'Sci-fi'],
    runtime: 55,
    cast: const [
      CastMember('Pedro Pascal', 'Joel Miller'),
      CastMember('Bella Ramsey', 'Ellie Williams'),
    ],
    episodes: [..._season(1, 9, '2023-01-15'), ..._season(2, 7, '2025-04-13')],
  ),
  _series(
    136315,
    'The Bear',
    2022,
    "A fine-dining chef comes home to Chicago to run his late brother's sandwich shop.",
    genres: ['Drama', 'Comedy'],
    runtime: 33,
    cast: const [
      CastMember('Jeremy Allen White', 'Carmy Berzatto'),
      CastMember('Ayo Edebiri', 'Sydney Adamu'),
      CastMember('Ebon Moss-Bachrach', 'Richie Jerimovich'),
    ],
    episodes: [
      ..._season(1, 8, '2022-06-23'),
      ..._season(2, 10, '2023-06-22'),
      ..._season(3, 10, '2024-06-26'),
      ..._season(4, 10, '2025-06-25'),
    ],
  ),
  _movie(
    693134,
    'Dune: Part Two',
    2024,
    166,
    ['Sci-fi', 'Adventure'],
    'Paul Atreides unites with the Fremen while seeking revenge on the people who destroyed his family.',
    const [
      CastMember('Timothée Chalamet', 'Paul Atreides'),
      CastMember('Zendaya', 'Chani'),
      CastMember('Austin Butler', 'Feyd-Rautha'),
    ],
  ),
  _movie(
    438631,
    'Dune',
    2021,
    155,
    ['Sci-fi', 'Adventure'],
    'The heir of a noble family travels to the most dangerous planet in the universe to secure its most valuable resource.',
    const [
      CastMember('Timothée Chalamet', 'Paul Atreides'),
      CastMember('Rebecca Ferguson', 'Lady Jessica'),
    ],
  ),
  _movie(
    157336,
    'Interstellar',
    2014,
    169,
    ['Sci-fi', 'Drama', 'Adventure'],
    'With Earth running out of food, a former pilot joins a mission through a wormhole to find a new home for humanity.',
    const [
      CastMember('Matthew McConaughey', 'Cooper'),
      CastMember('Anne Hathaway', 'Brand'),
      CastMember('Jessica Chastain', 'Murph'),
    ],
  ),
  _movie(
    872585,
    'Oppenheimer',
    2023,
    181,
    ['Drama', 'History'],
    'The story of J. Robert Oppenheimer and his role in building the atomic bomb.',
    const [
      CastMember('Cillian Murphy', 'J. Robert Oppenheimer'),
      CastMember('Emily Blunt', 'Kitty Oppenheimer'),
    ],
  ),
  _movie(
    666277,
    'Past Lives',
    2023,
    106,
    ['Drama', 'Romance'],
    'Two childhood friends from Seoul reunite in New York for one week, two decades after they were separated.',
    const [CastMember('Greta Lee', 'Nora'), CastMember('Teo Yoo', 'Hae Sung')],
  ),
  _movie(
    545611,
    'Everything Everywhere All at Once',
    2022,
    139,
    ['Sci-fi', 'Comedy', 'Action'],
    'A laundromat owner in the middle of a tax audit learns she must connect with other versions of herself to save the multiverse.',
    const [
      CastMember('Michelle Yeoh', 'Evelyn Wang'),
      CastMember('Ke Huy Quan', 'Waymond Wang'),
    ],
  ),
  _movie(
    569094,
    'Spider-Man: Across the Spider-Verse',
    2023,
    140,
    ['Animation', 'Action', 'Adventure'],
    'Miles Morales crosses the multiverse and clashes with a society of Spider-People over how to handle a new threat.',
    const [
      CastMember('Shameik Moore', 'Miles Morales'),
      CastMember('Hailee Steinfeld', 'Gwen Stacy'),
    ],
  ),
];
