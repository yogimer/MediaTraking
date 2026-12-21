import 'dart:convert';

String exportJson(List<Map<String, Object?>> rows) =>
    const JsonEncoder.withIndent('  ').convert({'version': 1, 'library': rows});

/// One line per movie and per watched episode. A series without any watched
/// episode still gets one line, so nothing in the library is left out.
String exportCsv(List<Map<String, Object?>> rows) {
  const titleColumns = [
    'tmdb_id',
    'type',
    'title',
    'year',
    'status',
    'rating',
    'review',
    'notes',
    'waiting_for_dub',
    'added_at',
    'finished_at',
  ];
  const watchColumns = ['season', 'episode', 'watched_at', 'service', 'plays'];
  final lines = <String>[
    [...titleColumns, ...watchColumns].join(','),
  ];
  for (final row in rows) {
    final episodes = row['episodes'] as List<Map<String, Object?>>;
    for (final watch in episodes.isEmpty ? [row] : episodes) {
      lines.add(
        [
          for (final c in titleColumns) _cell(row[c]),
          for (final c in watchColumns) _cell(watch[c]),
        ].join(','),
      );
    }
  }
  return '${lines.join('\r\n')}\r\n';
}

String _cell(Object? value) {
  var text = '${value ?? ''}';
  // Stops spreadsheets from running text the user typed as a formula.
  if (value is String && text.startsWith(RegExp(r'[=+\-@]'))) text = "'$text";
  return text.contains(RegExp('[",\r\n]'))
      ? '"${text.replaceAll('"', '""')}"'
      : text;
}
