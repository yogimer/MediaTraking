// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TitlesTable extends Titles with TableInfo<$TitlesTable, TitleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TitlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MediaType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MediaType>($TitlesTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overviewMeta = const VerificationMeta(
    'overview',
  );
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
    'overview',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _genresMeta = const VerificationMeta('genres');
  @override
  late final GeneratedColumn<String> genres = GeneratedColumn<String>(
    'genres',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _runtimeMeta = const VerificationMeta(
    'runtime',
  );
  @override
  late final GeneratedColumn<int> runtime = GeneratedColumn<int>(
    'runtime',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _posterPathMeta = const VerificationMeta(
    'posterPath',
  );
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
    'poster_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backdropPathMeta = const VerificationMeta(
    'backdropPath',
  );
  @override
  late final GeneratedColumn<String> backdropPath = GeneratedColumn<String>(
    'backdrop_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _releaseDateMeta = const VerificationMeta(
    'releaseDate',
  );
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
    'release_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trailerUrlMeta = const VerificationMeta(
    'trailerUrl',
  );
  @override
  late final GeneratedColumn<String> trailerUrl = GeneratedColumn<String>(
    'trailer_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endedMeta = const VerificationMeta('ended');
  @override
  late final GeneratedColumn<bool> ended = GeneratedColumn<bool>(
    'ended',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ended" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _castJsonMeta = const VerificationMeta(
    'castJson',
  );
  @override
  late final GeneratedColumn<String> castJson = GeneratedColumn<String>(
    'cast_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<int> fetchedAt = GeneratedColumn<int>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    name,
    year,
    overview,
    genres,
    runtime,
    posterPath,
    backdropPath,
    releaseDate,
    trailerUrl,
    ended,
    castJson,
    fetchedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'titles';
  @override
  VerificationContext validateIntegrity(
    Insertable<TitleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('overview')) {
      context.handle(
        _overviewMeta,
        overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta),
      );
    }
    if (data.containsKey('genres')) {
      context.handle(
        _genresMeta,
        genres.isAcceptableOrUnknown(data['genres']!, _genresMeta),
      );
    }
    if (data.containsKey('runtime')) {
      context.handle(
        _runtimeMeta,
        runtime.isAcceptableOrUnknown(data['runtime']!, _runtimeMeta),
      );
    }
    if (data.containsKey('poster_path')) {
      context.handle(
        _posterPathMeta,
        posterPath.isAcceptableOrUnknown(data['poster_path']!, _posterPathMeta),
      );
    }
    if (data.containsKey('backdrop_path')) {
      context.handle(
        _backdropPathMeta,
        backdropPath.isAcceptableOrUnknown(
          data['backdrop_path']!,
          _backdropPathMeta,
        ),
      );
    }
    if (data.containsKey('release_date')) {
      context.handle(
        _releaseDateMeta,
        releaseDate.isAcceptableOrUnknown(
          data['release_date']!,
          _releaseDateMeta,
        ),
      );
    }
    if (data.containsKey('trailer_url')) {
      context.handle(
        _trailerUrlMeta,
        trailerUrl.isAcceptableOrUnknown(data['trailer_url']!, _trailerUrlMeta),
      );
    }
    if (data.containsKey('ended')) {
      context.handle(
        _endedMeta,
        ended.isAcceptableOrUnknown(data['ended']!, _endedMeta),
      );
    }
    if (data.containsKey('cast_json')) {
      context.handle(
        _castJsonMeta,
        castJson.isAcceptableOrUnknown(data['cast_json']!, _castJsonMeta),
      );
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TitleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TitleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: $TitlesTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      overview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overview'],
      )!,
      genres: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genres'],
      )!,
      runtime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}runtime'],
      ),
      posterPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poster_path'],
      ),
      backdropPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backdrop_path'],
      ),
      releaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}release_date'],
      ),
      trailerUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trailer_url'],
      ),
      ended: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ended'],
      )!,
      castJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cast_json'],
      )!,
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $TitlesTable createAlias(String alias) {
    return $TitlesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MediaType, String, String> $convertertype =
      const EnumNameConverter<MediaType>(MediaType.values);
}

class TitleRow extends DataClass implements Insertable<TitleRow> {
  final String id;
  final MediaType type;
  final String name;
  final int? year;
  final String overview;

  /// Pipe-separated.
  final String genres;
  final int? runtime;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;
  final String? trailerUrl;
  final bool ended;
  final String castJson;
  final int fetchedAt;
  const TitleRow({
    required this.id,
    required this.type,
    required this.name,
    this.year,
    required this.overview,
    required this.genres,
    this.runtime,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    this.trailerUrl,
    required this.ended,
    required this.castJson,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['type'] = Variable<String>($TitlesTable.$convertertype.toSql(type));
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    map['overview'] = Variable<String>(overview);
    map['genres'] = Variable<String>(genres);
    if (!nullToAbsent || runtime != null) {
      map['runtime'] = Variable<int>(runtime);
    }
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    if (!nullToAbsent || backdropPath != null) {
      map['backdrop_path'] = Variable<String>(backdropPath);
    }
    if (!nullToAbsent || releaseDate != null) {
      map['release_date'] = Variable<String>(releaseDate);
    }
    if (!nullToAbsent || trailerUrl != null) {
      map['trailer_url'] = Variable<String>(trailerUrl);
    }
    map['ended'] = Variable<bool>(ended);
    map['cast_json'] = Variable<String>(castJson);
    map['fetched_at'] = Variable<int>(fetchedAt);
    return map;
  }

  TitlesCompanion toCompanion(bool nullToAbsent) {
    return TitlesCompanion(
      id: Value(id),
      type: Value(type),
      name: Value(name),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      overview: Value(overview),
      genres: Value(genres),
      runtime: runtime == null && nullToAbsent
          ? const Value.absent()
          : Value(runtime),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      backdropPath: backdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropPath),
      releaseDate: releaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseDate),
      trailerUrl: trailerUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(trailerUrl),
      ended: Value(ended),
      castJson: Value(castJson),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory TitleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TitleRow(
      id: serializer.fromJson<String>(json['id']),
      type: $TitlesTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      name: serializer.fromJson<String>(json['name']),
      year: serializer.fromJson<int?>(json['year']),
      overview: serializer.fromJson<String>(json['overview']),
      genres: serializer.fromJson<String>(json['genres']),
      runtime: serializer.fromJson<int?>(json['runtime']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      backdropPath: serializer.fromJson<String?>(json['backdropPath']),
      releaseDate: serializer.fromJson<String?>(json['releaseDate']),
      trailerUrl: serializer.fromJson<String?>(json['trailerUrl']),
      ended: serializer.fromJson<bool>(json['ended']),
      castJson: serializer.fromJson<String>(json['castJson']),
      fetchedAt: serializer.fromJson<int>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(
        $TitlesTable.$convertertype.toJson(type),
      ),
      'name': serializer.toJson<String>(name),
      'year': serializer.toJson<int?>(year),
      'overview': serializer.toJson<String>(overview),
      'genres': serializer.toJson<String>(genres),
      'runtime': serializer.toJson<int?>(runtime),
      'posterPath': serializer.toJson<String?>(posterPath),
      'backdropPath': serializer.toJson<String?>(backdropPath),
      'releaseDate': serializer.toJson<String?>(releaseDate),
      'trailerUrl': serializer.toJson<String?>(trailerUrl),
      'ended': serializer.toJson<bool>(ended),
      'castJson': serializer.toJson<String>(castJson),
      'fetchedAt': serializer.toJson<int>(fetchedAt),
    };
  }

  TitleRow copyWith({
    String? id,
    MediaType? type,
    String? name,
    Value<int?> year = const Value.absent(),
    String? overview,
    String? genres,
    Value<int?> runtime = const Value.absent(),
    Value<String?> posterPath = const Value.absent(),
    Value<String?> backdropPath = const Value.absent(),
    Value<String?> releaseDate = const Value.absent(),
    Value<String?> trailerUrl = const Value.absent(),
    bool? ended,
    String? castJson,
    int? fetchedAt,
  }) => TitleRow(
    id: id ?? this.id,
    type: type ?? this.type,
    name: name ?? this.name,
    year: year.present ? year.value : this.year,
    overview: overview ?? this.overview,
    genres: genres ?? this.genres,
    runtime: runtime.present ? runtime.value : this.runtime,
    posterPath: posterPath.present ? posterPath.value : this.posterPath,
    backdropPath: backdropPath.present ? backdropPath.value : this.backdropPath,
    releaseDate: releaseDate.present ? releaseDate.value : this.releaseDate,
    trailerUrl: trailerUrl.present ? trailerUrl.value : this.trailerUrl,
    ended: ended ?? this.ended,
    castJson: castJson ?? this.castJson,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  TitleRow copyWithCompanion(TitlesCompanion data) {
    return TitleRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      year: data.year.present ? data.year.value : this.year,
      overview: data.overview.present ? data.overview.value : this.overview,
      genres: data.genres.present ? data.genres.value : this.genres,
      runtime: data.runtime.present ? data.runtime.value : this.runtime,
      posterPath: data.posterPath.present
          ? data.posterPath.value
          : this.posterPath,
      backdropPath: data.backdropPath.present
          ? data.backdropPath.value
          : this.backdropPath,
      releaseDate: data.releaseDate.present
          ? data.releaseDate.value
          : this.releaseDate,
      trailerUrl: data.trailerUrl.present
          ? data.trailerUrl.value
          : this.trailerUrl,
      ended: data.ended.present ? data.ended.value : this.ended,
      castJson: data.castJson.present ? data.castJson.value : this.castJson,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TitleRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('year: $year, ')
          ..write('overview: $overview, ')
          ..write('genres: $genres, ')
          ..write('runtime: $runtime, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('trailerUrl: $trailerUrl, ')
          ..write('ended: $ended, ')
          ..write('castJson: $castJson, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    name,
    year,
    overview,
    genres,
    runtime,
    posterPath,
    backdropPath,
    releaseDate,
    trailerUrl,
    ended,
    castJson,
    fetchedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TitleRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.name == this.name &&
          other.year == this.year &&
          other.overview == this.overview &&
          other.genres == this.genres &&
          other.runtime == this.runtime &&
          other.posterPath == this.posterPath &&
          other.backdropPath == this.backdropPath &&
          other.releaseDate == this.releaseDate &&
          other.trailerUrl == this.trailerUrl &&
          other.ended == this.ended &&
          other.castJson == this.castJson &&
          other.fetchedAt == this.fetchedAt);
}

class TitlesCompanion extends UpdateCompanion<TitleRow> {
  final Value<String> id;
  final Value<MediaType> type;
  final Value<String> name;
  final Value<int?> year;
  final Value<String> overview;
  final Value<String> genres;
  final Value<int?> runtime;
  final Value<String?> posterPath;
  final Value<String?> backdropPath;
  final Value<String?> releaseDate;
  final Value<String?> trailerUrl;
  final Value<bool> ended;
  final Value<String> castJson;
  final Value<int> fetchedAt;
  final Value<int> rowid;
  const TitlesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.year = const Value.absent(),
    this.overview = const Value.absent(),
    this.genres = const Value.absent(),
    this.runtime = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.trailerUrl = const Value.absent(),
    this.ended = const Value.absent(),
    this.castJson = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TitlesCompanion.insert({
    required String id,
    required MediaType type,
    required String name,
    this.year = const Value.absent(),
    this.overview = const Value.absent(),
    this.genres = const Value.absent(),
    this.runtime = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.trailerUrl = const Value.absent(),
    this.ended = const Value.absent(),
    this.castJson = const Value.absent(),
    required int fetchedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       name = Value(name),
       fetchedAt = Value(fetchedAt);
  static Insertable<TitleRow> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? name,
    Expression<int>? year,
    Expression<String>? overview,
    Expression<String>? genres,
    Expression<int>? runtime,
    Expression<String>? posterPath,
    Expression<String>? backdropPath,
    Expression<String>? releaseDate,
    Expression<String>? trailerUrl,
    Expression<bool>? ended,
    Expression<String>? castJson,
    Expression<int>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (year != null) 'year': year,
      if (overview != null) 'overview': overview,
      if (genres != null) 'genres': genres,
      if (runtime != null) 'runtime': runtime,
      if (posterPath != null) 'poster_path': posterPath,
      if (backdropPath != null) 'backdrop_path': backdropPath,
      if (releaseDate != null) 'release_date': releaseDate,
      if (trailerUrl != null) 'trailer_url': trailerUrl,
      if (ended != null) 'ended': ended,
      if (castJson != null) 'cast_json': castJson,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TitlesCompanion copyWith({
    Value<String>? id,
    Value<MediaType>? type,
    Value<String>? name,
    Value<int?>? year,
    Value<String>? overview,
    Value<String>? genres,
    Value<int?>? runtime,
    Value<String?>? posterPath,
    Value<String?>? backdropPath,
    Value<String?>? releaseDate,
    Value<String?>? trailerUrl,
    Value<bool>? ended,
    Value<String>? castJson,
    Value<int>? fetchedAt,
    Value<int>? rowid,
  }) {
    return TitlesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      year: year ?? this.year,
      overview: overview ?? this.overview,
      genres: genres ?? this.genres,
      runtime: runtime ?? this.runtime,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      releaseDate: releaseDate ?? this.releaseDate,
      trailerUrl: trailerUrl ?? this.trailerUrl,
      ended: ended ?? this.ended,
      castJson: castJson ?? this.castJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $TitlesTable.$convertertype.toSql(type.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (genres.present) {
      map['genres'] = Variable<String>(genres.value);
    }
    if (runtime.present) {
      map['runtime'] = Variable<int>(runtime.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (backdropPath.present) {
      map['backdrop_path'] = Variable<String>(backdropPath.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (trailerUrl.present) {
      map['trailer_url'] = Variable<String>(trailerUrl.value);
    }
    if (ended.present) {
      map['ended'] = Variable<bool>(ended.value);
    }
    if (castJson.present) {
      map['cast_json'] = Variable<String>(castJson.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<int>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TitlesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('year: $year, ')
          ..write('overview: $overview, ')
          ..write('genres: $genres, ')
          ..write('runtime: $runtime, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('trailerUrl: $trailerUrl, ')
          ..write('ended: $ended, ')
          ..write('castJson: $castJson, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpisodesTable extends Episodes
    with TableInfo<$EpisodesTable, EpisodeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleIdMeta = const VerificationMeta(
    'titleId',
  );
  @override
  late final GeneratedColumn<String> titleId = GeneratedColumn<String>(
    'title_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seasonMeta = const VerificationMeta('season');
  @override
  late final GeneratedColumn<int> season = GeneratedColumn<int>(
    'season',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordMeta = const VerificationMeta('ord');
  @override
  late final GeneratedColumn<int> ord = GeneratedColumn<int>(
    'ord',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _airDateMeta = const VerificationMeta(
    'airDate',
  );
  @override
  late final GeneratedColumn<String> airDate = GeneratedColumn<String>(
    'air_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _runtimeMeta = const VerificationMeta(
    'runtime',
  );
  @override
  late final GeneratedColumn<int> runtime = GeneratedColumn<int>(
    'runtime',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overviewMeta = const VerificationMeta(
    'overview',
  );
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
    'overview',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _stillPathMeta = const VerificationMeta(
    'stillPath',
  );
  @override
  late final GeneratedColumn<String> stillPath = GeneratedColumn<String>(
    'still_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    titleId,
    season,
    number,
    ord,
    name,
    airDate,
    runtime,
    overview,
    stillPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title_id')) {
      context.handle(
        _titleIdMeta,
        titleId.isAcceptableOrUnknown(data['title_id']!, _titleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_titleIdMeta);
    }
    if (data.containsKey('season')) {
      context.handle(
        _seasonMeta,
        season.isAcceptableOrUnknown(data['season']!, _seasonMeta),
      );
    } else if (isInserting) {
      context.missing(_seasonMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('ord')) {
      context.handle(
        _ordMeta,
        ord.isAcceptableOrUnknown(data['ord']!, _ordMeta),
      );
    } else if (isInserting) {
      context.missing(_ordMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('air_date')) {
      context.handle(
        _airDateMeta,
        airDate.isAcceptableOrUnknown(data['air_date']!, _airDateMeta),
      );
    }
    if (data.containsKey('runtime')) {
      context.handle(
        _runtimeMeta,
        runtime.isAcceptableOrUnknown(data['runtime']!, _runtimeMeta),
      );
    }
    if (data.containsKey('overview')) {
      context.handle(
        _overviewMeta,
        overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta),
      );
    }
    if (data.containsKey('still_path')) {
      context.handle(
        _stillPathMeta,
        stillPath.isAcceptableOrUnknown(data['still_path']!, _stillPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EpisodeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      titleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_id'],
      )!,
      season: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      ord: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ord'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      airDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}air_date'],
      ),
      runtime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}runtime'],
      ),
      overview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overview'],
      )!,
      stillPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}still_path'],
      ),
    );
  }

  @override
  $EpisodesTable createAlias(String alias) {
    return $EpisodesTable(attachedDatabase, alias);
  }
}

class EpisodeRow extends DataClass implements Insertable<EpisodeRow> {
  final String id;
  final String titleId;
  final int season;
  final int number;
  final int ord;
  final String name;
  final String? airDate;
  final int? runtime;
  final String overview;
  final String? stillPath;
  const EpisodeRow({
    required this.id,
    required this.titleId,
    required this.season,
    required this.number,
    required this.ord,
    required this.name,
    this.airDate,
    this.runtime,
    required this.overview,
    this.stillPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title_id'] = Variable<String>(titleId);
    map['season'] = Variable<int>(season);
    map['number'] = Variable<int>(number);
    map['ord'] = Variable<int>(ord);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || airDate != null) {
      map['air_date'] = Variable<String>(airDate);
    }
    if (!nullToAbsent || runtime != null) {
      map['runtime'] = Variable<int>(runtime);
    }
    map['overview'] = Variable<String>(overview);
    if (!nullToAbsent || stillPath != null) {
      map['still_path'] = Variable<String>(stillPath);
    }
    return map;
  }

  EpisodesCompanion toCompanion(bool nullToAbsent) {
    return EpisodesCompanion(
      id: Value(id),
      titleId: Value(titleId),
      season: Value(season),
      number: Value(number),
      ord: Value(ord),
      name: Value(name),
      airDate: airDate == null && nullToAbsent
          ? const Value.absent()
          : Value(airDate),
      runtime: runtime == null && nullToAbsent
          ? const Value.absent()
          : Value(runtime),
      overview: Value(overview),
      stillPath: stillPath == null && nullToAbsent
          ? const Value.absent()
          : Value(stillPath),
    );
  }

  factory EpisodeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeRow(
      id: serializer.fromJson<String>(json['id']),
      titleId: serializer.fromJson<String>(json['titleId']),
      season: serializer.fromJson<int>(json['season']),
      number: serializer.fromJson<int>(json['number']),
      ord: serializer.fromJson<int>(json['ord']),
      name: serializer.fromJson<String>(json['name']),
      airDate: serializer.fromJson<String?>(json['airDate']),
      runtime: serializer.fromJson<int?>(json['runtime']),
      overview: serializer.fromJson<String>(json['overview']),
      stillPath: serializer.fromJson<String?>(json['stillPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'titleId': serializer.toJson<String>(titleId),
      'season': serializer.toJson<int>(season),
      'number': serializer.toJson<int>(number),
      'ord': serializer.toJson<int>(ord),
      'name': serializer.toJson<String>(name),
      'airDate': serializer.toJson<String?>(airDate),
      'runtime': serializer.toJson<int?>(runtime),
      'overview': serializer.toJson<String>(overview),
      'stillPath': serializer.toJson<String?>(stillPath),
    };
  }

  EpisodeRow copyWith({
    String? id,
    String? titleId,
    int? season,
    int? number,
    int? ord,
    String? name,
    Value<String?> airDate = const Value.absent(),
    Value<int?> runtime = const Value.absent(),
    String? overview,
    Value<String?> stillPath = const Value.absent(),
  }) => EpisodeRow(
    id: id ?? this.id,
    titleId: titleId ?? this.titleId,
    season: season ?? this.season,
    number: number ?? this.number,
    ord: ord ?? this.ord,
    name: name ?? this.name,
    airDate: airDate.present ? airDate.value : this.airDate,
    runtime: runtime.present ? runtime.value : this.runtime,
    overview: overview ?? this.overview,
    stillPath: stillPath.present ? stillPath.value : this.stillPath,
  );
  EpisodeRow copyWithCompanion(EpisodesCompanion data) {
    return EpisodeRow(
      id: data.id.present ? data.id.value : this.id,
      titleId: data.titleId.present ? data.titleId.value : this.titleId,
      season: data.season.present ? data.season.value : this.season,
      number: data.number.present ? data.number.value : this.number,
      ord: data.ord.present ? data.ord.value : this.ord,
      name: data.name.present ? data.name.value : this.name,
      airDate: data.airDate.present ? data.airDate.value : this.airDate,
      runtime: data.runtime.present ? data.runtime.value : this.runtime,
      overview: data.overview.present ? data.overview.value : this.overview,
      stillPath: data.stillPath.present ? data.stillPath.value : this.stillPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeRow(')
          ..write('id: $id, ')
          ..write('titleId: $titleId, ')
          ..write('season: $season, ')
          ..write('number: $number, ')
          ..write('ord: $ord, ')
          ..write('name: $name, ')
          ..write('airDate: $airDate, ')
          ..write('runtime: $runtime, ')
          ..write('overview: $overview, ')
          ..write('stillPath: $stillPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    titleId,
    season,
    number,
    ord,
    name,
    airDate,
    runtime,
    overview,
    stillPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeRow &&
          other.id == this.id &&
          other.titleId == this.titleId &&
          other.season == this.season &&
          other.number == this.number &&
          other.ord == this.ord &&
          other.name == this.name &&
          other.airDate == this.airDate &&
          other.runtime == this.runtime &&
          other.overview == this.overview &&
          other.stillPath == this.stillPath);
}

class EpisodesCompanion extends UpdateCompanion<EpisodeRow> {
  final Value<String> id;
  final Value<String> titleId;
  final Value<int> season;
  final Value<int> number;
  final Value<int> ord;
  final Value<String> name;
  final Value<String?> airDate;
  final Value<int?> runtime;
  final Value<String> overview;
  final Value<String?> stillPath;
  final Value<int> rowid;
  const EpisodesCompanion({
    this.id = const Value.absent(),
    this.titleId = const Value.absent(),
    this.season = const Value.absent(),
    this.number = const Value.absent(),
    this.ord = const Value.absent(),
    this.name = const Value.absent(),
    this.airDate = const Value.absent(),
    this.runtime = const Value.absent(),
    this.overview = const Value.absent(),
    this.stillPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodesCompanion.insert({
    required String id,
    required String titleId,
    required int season,
    required int number,
    required int ord,
    required String name,
    this.airDate = const Value.absent(),
    this.runtime = const Value.absent(),
    this.overview = const Value.absent(),
    this.stillPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       titleId = Value(titleId),
       season = Value(season),
       number = Value(number),
       ord = Value(ord),
       name = Value(name);
  static Insertable<EpisodeRow> custom({
    Expression<String>? id,
    Expression<String>? titleId,
    Expression<int>? season,
    Expression<int>? number,
    Expression<int>? ord,
    Expression<String>? name,
    Expression<String>? airDate,
    Expression<int>? runtime,
    Expression<String>? overview,
    Expression<String>? stillPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titleId != null) 'title_id': titleId,
      if (season != null) 'season': season,
      if (number != null) 'number': number,
      if (ord != null) 'ord': ord,
      if (name != null) 'name': name,
      if (airDate != null) 'air_date': airDate,
      if (runtime != null) 'runtime': runtime,
      if (overview != null) 'overview': overview,
      if (stillPath != null) 'still_path': stillPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodesCompanion copyWith({
    Value<String>? id,
    Value<String>? titleId,
    Value<int>? season,
    Value<int>? number,
    Value<int>? ord,
    Value<String>? name,
    Value<String?>? airDate,
    Value<int?>? runtime,
    Value<String>? overview,
    Value<String?>? stillPath,
    Value<int>? rowid,
  }) {
    return EpisodesCompanion(
      id: id ?? this.id,
      titleId: titleId ?? this.titleId,
      season: season ?? this.season,
      number: number ?? this.number,
      ord: ord ?? this.ord,
      name: name ?? this.name,
      airDate: airDate ?? this.airDate,
      runtime: runtime ?? this.runtime,
      overview: overview ?? this.overview,
      stillPath: stillPath ?? this.stillPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (titleId.present) {
      map['title_id'] = Variable<String>(titleId.value);
    }
    if (season.present) {
      map['season'] = Variable<int>(season.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (ord.present) {
      map['ord'] = Variable<int>(ord.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (airDate.present) {
      map['air_date'] = Variable<String>(airDate.value);
    }
    if (runtime.present) {
      map['runtime'] = Variable<int>(runtime.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (stillPath.present) {
      map['still_path'] = Variable<String>(stillPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodesCompanion(')
          ..write('id: $id, ')
          ..write('titleId: $titleId, ')
          ..write('season: $season, ')
          ..write('number: $number, ')
          ..write('ord: $ord, ')
          ..write('name: $name, ')
          ..write('airDate: $airDate, ')
          ..write('runtime: $runtime, ')
          ..write('overview: $overview, ')
          ..write('stillPath: $stillPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LibraryItemsTable extends LibraryItems
    with TableInfo<$LibraryItemsTable, LibraryItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LibraryItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _titleIdMeta = const VerificationMeta(
    'titleId',
  );
  @override
  late final GeneratedColumn<String> titleId = GeneratedColumn<String>(
    'title_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WatchStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<WatchStatus>($LibraryItemsTable.$converterstatus);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewMeta = const VerificationMeta('review');
  @override
  late final GeneratedColumn<String> review = GeneratedColumn<String>(
    'review',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _waitingForDubMeta = const VerificationMeta(
    'waitingForDub',
  );
  @override
  late final GeneratedColumn<String> waitingForDub = GeneratedColumn<String>(
    'waiting_for_dub',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wasOnWatchlistMeta = const VerificationMeta(
    'wasOnWatchlist',
  );
  @override
  late final GeneratedColumn<bool> wasOnWatchlist = GeneratedColumn<bool>(
    'was_on_watchlist',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("was_on_watchlist" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<int> finishedAt = GeneratedColumn<int>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastActivityAtMeta = const VerificationMeta(
    'lastActivityAt',
  );
  @override
  late final GeneratedColumn<int> lastActivityAt = GeneratedColumn<int>(
    'last_activity_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    titleId,
    status,
    rating,
    review,
    notes,
    waitingForDub,
    wasOnWatchlist,
    addedAt,
    finishedAt,
    lastActivityAt,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'library_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<LibraryItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('title_id')) {
      context.handle(
        _titleIdMeta,
        titleId.isAcceptableOrUnknown(data['title_id']!, _titleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_titleIdMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('review')) {
      context.handle(
        _reviewMeta,
        review.isAcceptableOrUnknown(data['review']!, _reviewMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('waiting_for_dub')) {
      context.handle(
        _waitingForDubMeta,
        waitingForDub.isAcceptableOrUnknown(
          data['waiting_for_dub']!,
          _waitingForDubMeta,
        ),
      );
    }
    if (data.containsKey('was_on_watchlist')) {
      context.handle(
        _wasOnWatchlistMeta,
        wasOnWatchlist.isAcceptableOrUnknown(
          data['was_on_watchlist']!,
          _wasOnWatchlistMeta,
        ),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('last_activity_at')) {
      context.handle(
        _lastActivityAtMeta,
        lastActivityAt.isAcceptableOrUnknown(
          data['last_activity_at']!,
          _lastActivityAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastActivityAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {titleId};
  @override
  LibraryItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LibraryItem(
      titleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_id'],
      )!,
      status: $LibraryItemsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      review: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      waitingForDub: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}waiting_for_dub'],
      ),
      wasOnWatchlist: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}was_on_watchlist'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finished_at'],
      ),
      lastActivityAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_activity_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $LibraryItemsTable createAlias(String alias) {
    return $LibraryItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WatchStatus, String, String> $converterstatus =
      const EnumNameConverter<WatchStatus>(WatchStatus.values);
}

class LibraryItem extends DataClass implements Insertable<LibraryItem> {
  final String titleId;
  final WatchStatus status;

  /// Half-star steps, 0.5 to 5.
  final double? rating;
  final String review;
  final String notes;
  final String? waitingForDub;

  /// Whether the title was ever on the watchlist (used by season challenges).
  final bool wasOnWatchlist;
  final int addedAt;
  final int? finishedAt;
  final int lastActivityAt;
  final int updatedAt;
  final bool deleted;
  const LibraryItem({
    required this.titleId,
    required this.status,
    this.rating,
    required this.review,
    required this.notes,
    this.waitingForDub,
    required this.wasOnWatchlist,
    required this.addedAt,
    this.finishedAt,
    required this.lastActivityAt,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['title_id'] = Variable<String>(titleId);
    {
      map['status'] = Variable<String>(
        $LibraryItemsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    map['review'] = Variable<String>(review);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || waitingForDub != null) {
      map['waiting_for_dub'] = Variable<String>(waitingForDub);
    }
    map['was_on_watchlist'] = Variable<bool>(wasOnWatchlist);
    map['added_at'] = Variable<int>(addedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<int>(finishedAt);
    }
    map['last_activity_at'] = Variable<int>(lastActivityAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  LibraryItemsCompanion toCompanion(bool nullToAbsent) {
    return LibraryItemsCompanion(
      titleId: Value(titleId),
      status: Value(status),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      review: Value(review),
      notes: Value(notes),
      waitingForDub: waitingForDub == null && nullToAbsent
          ? const Value.absent()
          : Value(waitingForDub),
      wasOnWatchlist: Value(wasOnWatchlist),
      addedAt: Value(addedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      lastActivityAt: Value(lastActivityAt),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory LibraryItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LibraryItem(
      titleId: serializer.fromJson<String>(json['titleId']),
      status: $LibraryItemsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      rating: serializer.fromJson<double?>(json['rating']),
      review: serializer.fromJson<String>(json['review']),
      notes: serializer.fromJson<String>(json['notes']),
      waitingForDub: serializer.fromJson<String?>(json['waitingForDub']),
      wasOnWatchlist: serializer.fromJson<bool>(json['wasOnWatchlist']),
      addedAt: serializer.fromJson<int>(json['addedAt']),
      finishedAt: serializer.fromJson<int?>(json['finishedAt']),
      lastActivityAt: serializer.fromJson<int>(json['lastActivityAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'titleId': serializer.toJson<String>(titleId),
      'status': serializer.toJson<String>(
        $LibraryItemsTable.$converterstatus.toJson(status),
      ),
      'rating': serializer.toJson<double?>(rating),
      'review': serializer.toJson<String>(review),
      'notes': serializer.toJson<String>(notes),
      'waitingForDub': serializer.toJson<String?>(waitingForDub),
      'wasOnWatchlist': serializer.toJson<bool>(wasOnWatchlist),
      'addedAt': serializer.toJson<int>(addedAt),
      'finishedAt': serializer.toJson<int?>(finishedAt),
      'lastActivityAt': serializer.toJson<int>(lastActivityAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  LibraryItem copyWith({
    String? titleId,
    WatchStatus? status,
    Value<double?> rating = const Value.absent(),
    String? review,
    String? notes,
    Value<String?> waitingForDub = const Value.absent(),
    bool? wasOnWatchlist,
    int? addedAt,
    Value<int?> finishedAt = const Value.absent(),
    int? lastActivityAt,
    int? updatedAt,
    bool? deleted,
  }) => LibraryItem(
    titleId: titleId ?? this.titleId,
    status: status ?? this.status,
    rating: rating.present ? rating.value : this.rating,
    review: review ?? this.review,
    notes: notes ?? this.notes,
    waitingForDub: waitingForDub.present
        ? waitingForDub.value
        : this.waitingForDub,
    wasOnWatchlist: wasOnWatchlist ?? this.wasOnWatchlist,
    addedAt: addedAt ?? this.addedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    lastActivityAt: lastActivityAt ?? this.lastActivityAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  LibraryItem copyWithCompanion(LibraryItemsCompanion data) {
    return LibraryItem(
      titleId: data.titleId.present ? data.titleId.value : this.titleId,
      status: data.status.present ? data.status.value : this.status,
      rating: data.rating.present ? data.rating.value : this.rating,
      review: data.review.present ? data.review.value : this.review,
      notes: data.notes.present ? data.notes.value : this.notes,
      waitingForDub: data.waitingForDub.present
          ? data.waitingForDub.value
          : this.waitingForDub,
      wasOnWatchlist: data.wasOnWatchlist.present
          ? data.wasOnWatchlist.value
          : this.wasOnWatchlist,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      lastActivityAt: data.lastActivityAt.present
          ? data.lastActivityAt.value
          : this.lastActivityAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LibraryItem(')
          ..write('titleId: $titleId, ')
          ..write('status: $status, ')
          ..write('rating: $rating, ')
          ..write('review: $review, ')
          ..write('notes: $notes, ')
          ..write('waitingForDub: $waitingForDub, ')
          ..write('wasOnWatchlist: $wasOnWatchlist, ')
          ..write('addedAt: $addedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('lastActivityAt: $lastActivityAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    titleId,
    status,
    rating,
    review,
    notes,
    waitingForDub,
    wasOnWatchlist,
    addedAt,
    finishedAt,
    lastActivityAt,
    updatedAt,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LibraryItem &&
          other.titleId == this.titleId &&
          other.status == this.status &&
          other.rating == this.rating &&
          other.review == this.review &&
          other.notes == this.notes &&
          other.waitingForDub == this.waitingForDub &&
          other.wasOnWatchlist == this.wasOnWatchlist &&
          other.addedAt == this.addedAt &&
          other.finishedAt == this.finishedAt &&
          other.lastActivityAt == this.lastActivityAt &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class LibraryItemsCompanion extends UpdateCompanion<LibraryItem> {
  final Value<String> titleId;
  final Value<WatchStatus> status;
  final Value<double?> rating;
  final Value<String> review;
  final Value<String> notes;
  final Value<String?> waitingForDub;
  final Value<bool> wasOnWatchlist;
  final Value<int> addedAt;
  final Value<int?> finishedAt;
  final Value<int> lastActivityAt;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> rowid;
  const LibraryItemsCompanion({
    this.titleId = const Value.absent(),
    this.status = const Value.absent(),
    this.rating = const Value.absent(),
    this.review = const Value.absent(),
    this.notes = const Value.absent(),
    this.waitingForDub = const Value.absent(),
    this.wasOnWatchlist = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.lastActivityAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LibraryItemsCompanion.insert({
    required String titleId,
    required WatchStatus status,
    this.rating = const Value.absent(),
    this.review = const Value.absent(),
    this.notes = const Value.absent(),
    this.waitingForDub = const Value.absent(),
    this.wasOnWatchlist = const Value.absent(),
    required int addedAt,
    this.finishedAt = const Value.absent(),
    required int lastActivityAt,
    required int updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : titleId = Value(titleId),
       status = Value(status),
       addedAt = Value(addedAt),
       lastActivityAt = Value(lastActivityAt),
       updatedAt = Value(updatedAt);
  static Insertable<LibraryItem> custom({
    Expression<String>? titleId,
    Expression<String>? status,
    Expression<double>? rating,
    Expression<String>? review,
    Expression<String>? notes,
    Expression<String>? waitingForDub,
    Expression<bool>? wasOnWatchlist,
    Expression<int>? addedAt,
    Expression<int>? finishedAt,
    Expression<int>? lastActivityAt,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (titleId != null) 'title_id': titleId,
      if (status != null) 'status': status,
      if (rating != null) 'rating': rating,
      if (review != null) 'review': review,
      if (notes != null) 'notes': notes,
      if (waitingForDub != null) 'waiting_for_dub': waitingForDub,
      if (wasOnWatchlist != null) 'was_on_watchlist': wasOnWatchlist,
      if (addedAt != null) 'added_at': addedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (lastActivityAt != null) 'last_activity_at': lastActivityAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LibraryItemsCompanion copyWith({
    Value<String>? titleId,
    Value<WatchStatus>? status,
    Value<double?>? rating,
    Value<String>? review,
    Value<String>? notes,
    Value<String?>? waitingForDub,
    Value<bool>? wasOnWatchlist,
    Value<int>? addedAt,
    Value<int?>? finishedAt,
    Value<int>? lastActivityAt,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return LibraryItemsCompanion(
      titleId: titleId ?? this.titleId,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      notes: notes ?? this.notes,
      waitingForDub: waitingForDub ?? this.waitingForDub,
      wasOnWatchlist: wasOnWatchlist ?? this.wasOnWatchlist,
      addedAt: addedAt ?? this.addedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (titleId.present) {
      map['title_id'] = Variable<String>(titleId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $LibraryItemsTable.$converterstatus.toSql(status.value),
      );
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (review.present) {
      map['review'] = Variable<String>(review.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (waitingForDub.present) {
      map['waiting_for_dub'] = Variable<String>(waitingForDub.value);
    }
    if (wasOnWatchlist.present) {
      map['was_on_watchlist'] = Variable<bool>(wasOnWatchlist.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<int>(finishedAt.value);
    }
    if (lastActivityAt.present) {
      map['last_activity_at'] = Variable<int>(lastActivityAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LibraryItemsCompanion(')
          ..write('titleId: $titleId, ')
          ..write('status: $status, ')
          ..write('rating: $rating, ')
          ..write('review: $review, ')
          ..write('notes: $notes, ')
          ..write('waitingForDub: $waitingForDub, ')
          ..write('wasOnWatchlist: $wasOnWatchlist, ')
          ..write('addedAt: $addedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('lastActivityAt: $lastActivityAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpisodeWatchesTable extends EpisodeWatches
    with TableInfo<$EpisodeWatchesTable, EpisodeWatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodeWatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleIdMeta = const VerificationMeta(
    'titleId',
  );
  @override
  late final GeneratedColumn<String> titleId = GeneratedColumn<String>(
    'title_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _watchedAtMeta = const VerificationMeta(
    'watchedAt',
  );
  @override
  late final GeneratedColumn<int> watchedAt = GeneratedColumn<int>(
    'watched_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceMeta = const VerificationMeta(
    'service',
  );
  @override
  late final GeneratedColumn<String> service = GeneratedColumn<String>(
    'service',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playsMeta = const VerificationMeta('plays');
  @override
  late final GeneratedColumn<int> plays = GeneratedColumn<int>(
    'plays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    episodeId,
    titleId,
    watchedAt,
    loggedAt,
    service,
    plays,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode_watches';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodeWatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('title_id')) {
      context.handle(
        _titleIdMeta,
        titleId.isAcceptableOrUnknown(data['title_id']!, _titleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_titleIdMeta);
    }
    if (data.containsKey('watched_at')) {
      context.handle(
        _watchedAtMeta,
        watchedAt.isAcceptableOrUnknown(data['watched_at']!, _watchedAtMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('service')) {
      context.handle(
        _serviceMeta,
        service.isAcceptableOrUnknown(data['service']!, _serviceMeta),
      );
    }
    if (data.containsKey('plays')) {
      context.handle(
        _playsMeta,
        plays.isAcceptableOrUnknown(data['plays']!, _playsMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {episodeId};
  @override
  EpisodeWatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeWatch(
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      titleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_id'],
      )!,
      watchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}watched_at'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      service: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service'],
      ),
      plays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plays'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $EpisodeWatchesTable createAlias(String alias) {
    return $EpisodeWatchesTable(attachedDatabase, alias);
  }
}

class EpisodeWatch extends DataClass implements Insertable<EpisodeWatch> {
  final String episodeId;
  final String titleId;

  /// When it was watched. Null when the user bulk-marked it and never said.
  final int? watchedAt;

  /// When it was logged in the app. Streaks count this.
  final int loggedAt;
  final String? service;
  final int plays;
  final int updatedAt;
  final bool deleted;
  const EpisodeWatch({
    required this.episodeId,
    required this.titleId,
    this.watchedAt,
    required this.loggedAt,
    this.service,
    required this.plays,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['episode_id'] = Variable<String>(episodeId);
    map['title_id'] = Variable<String>(titleId);
    if (!nullToAbsent || watchedAt != null) {
      map['watched_at'] = Variable<int>(watchedAt);
    }
    map['logged_at'] = Variable<int>(loggedAt);
    if (!nullToAbsent || service != null) {
      map['service'] = Variable<String>(service);
    }
    map['plays'] = Variable<int>(plays);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  EpisodeWatchesCompanion toCompanion(bool nullToAbsent) {
    return EpisodeWatchesCompanion(
      episodeId: Value(episodeId),
      titleId: Value(titleId),
      watchedAt: watchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(watchedAt),
      loggedAt: Value(loggedAt),
      service: service == null && nullToAbsent
          ? const Value.absent()
          : Value(service),
      plays: Value(plays),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory EpisodeWatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeWatch(
      episodeId: serializer.fromJson<String>(json['episodeId']),
      titleId: serializer.fromJson<String>(json['titleId']),
      watchedAt: serializer.fromJson<int?>(json['watchedAt']),
      loggedAt: serializer.fromJson<int>(json['loggedAt']),
      service: serializer.fromJson<String?>(json['service']),
      plays: serializer.fromJson<int>(json['plays']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'episodeId': serializer.toJson<String>(episodeId),
      'titleId': serializer.toJson<String>(titleId),
      'watchedAt': serializer.toJson<int?>(watchedAt),
      'loggedAt': serializer.toJson<int>(loggedAt),
      'service': serializer.toJson<String?>(service),
      'plays': serializer.toJson<int>(plays),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  EpisodeWatch copyWith({
    String? episodeId,
    String? titleId,
    Value<int?> watchedAt = const Value.absent(),
    int? loggedAt,
    Value<String?> service = const Value.absent(),
    int? plays,
    int? updatedAt,
    bool? deleted,
  }) => EpisodeWatch(
    episodeId: episodeId ?? this.episodeId,
    titleId: titleId ?? this.titleId,
    watchedAt: watchedAt.present ? watchedAt.value : this.watchedAt,
    loggedAt: loggedAt ?? this.loggedAt,
    service: service.present ? service.value : this.service,
    plays: plays ?? this.plays,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  EpisodeWatch copyWithCompanion(EpisodeWatchesCompanion data) {
    return EpisodeWatch(
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      titleId: data.titleId.present ? data.titleId.value : this.titleId,
      watchedAt: data.watchedAt.present ? data.watchedAt.value : this.watchedAt,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      service: data.service.present ? data.service.value : this.service,
      plays: data.plays.present ? data.plays.value : this.plays,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeWatch(')
          ..write('episodeId: $episodeId, ')
          ..write('titleId: $titleId, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('service: $service, ')
          ..write('plays: $plays, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    episodeId,
    titleId,
    watchedAt,
    loggedAt,
    service,
    plays,
    updatedAt,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeWatch &&
          other.episodeId == this.episodeId &&
          other.titleId == this.titleId &&
          other.watchedAt == this.watchedAt &&
          other.loggedAt == this.loggedAt &&
          other.service == this.service &&
          other.plays == this.plays &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class EpisodeWatchesCompanion extends UpdateCompanion<EpisodeWatch> {
  final Value<String> episodeId;
  final Value<String> titleId;
  final Value<int?> watchedAt;
  final Value<int> loggedAt;
  final Value<String?> service;
  final Value<int> plays;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> rowid;
  const EpisodeWatchesCompanion({
    this.episodeId = const Value.absent(),
    this.titleId = const Value.absent(),
    this.watchedAt = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.service = const Value.absent(),
    this.plays = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodeWatchesCompanion.insert({
    required String episodeId,
    required String titleId,
    this.watchedAt = const Value.absent(),
    required int loggedAt,
    this.service = const Value.absent(),
    this.plays = const Value.absent(),
    required int updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : episodeId = Value(episodeId),
       titleId = Value(titleId),
       loggedAt = Value(loggedAt),
       updatedAt = Value(updatedAt);
  static Insertable<EpisodeWatch> custom({
    Expression<String>? episodeId,
    Expression<String>? titleId,
    Expression<int>? watchedAt,
    Expression<int>? loggedAt,
    Expression<String>? service,
    Expression<int>? plays,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (episodeId != null) 'episode_id': episodeId,
      if (titleId != null) 'title_id': titleId,
      if (watchedAt != null) 'watched_at': watchedAt,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (service != null) 'service': service,
      if (plays != null) 'plays': plays,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodeWatchesCompanion copyWith({
    Value<String>? episodeId,
    Value<String>? titleId,
    Value<int?>? watchedAt,
    Value<int>? loggedAt,
    Value<String?>? service,
    Value<int>? plays,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return EpisodeWatchesCompanion(
      episodeId: episodeId ?? this.episodeId,
      titleId: titleId ?? this.titleId,
      watchedAt: watchedAt ?? this.watchedAt,
      loggedAt: loggedAt ?? this.loggedAt,
      service: service ?? this.service,
      plays: plays ?? this.plays,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (titleId.present) {
      map['title_id'] = Variable<String>(titleId.value);
    }
    if (watchedAt.present) {
      map['watched_at'] = Variable<int>(watchedAt.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (service.present) {
      map['service'] = Variable<String>(service.value);
    }
    if (plays.present) {
      map['plays'] = Variable<int>(plays.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeWatchesCompanion(')
          ..write('episodeId: $episodeId, ')
          ..write('titleId: $titleId, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('service: $service, ')
          ..write('plays: $plays, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovieWatchesTable extends MovieWatches
    with TableInfo<$MovieWatchesTable, MovieWatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieWatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _titleIdMeta = const VerificationMeta(
    'titleId',
  );
  @override
  late final GeneratedColumn<String> titleId = GeneratedColumn<String>(
    'title_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _watchedAtMeta = const VerificationMeta(
    'watchedAt',
  );
  @override
  late final GeneratedColumn<int> watchedAt = GeneratedColumn<int>(
    'watched_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceMeta = const VerificationMeta(
    'service',
  );
  @override
  late final GeneratedColumn<String> service = GeneratedColumn<String>(
    'service',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playsMeta = const VerificationMeta('plays');
  @override
  late final GeneratedColumn<int> plays = GeneratedColumn<int>(
    'plays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    titleId,
    watchedAt,
    loggedAt,
    service,
    plays,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movie_watches';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovieWatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('title_id')) {
      context.handle(
        _titleIdMeta,
        titleId.isAcceptableOrUnknown(data['title_id']!, _titleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_titleIdMeta);
    }
    if (data.containsKey('watched_at')) {
      context.handle(
        _watchedAtMeta,
        watchedAt.isAcceptableOrUnknown(data['watched_at']!, _watchedAtMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('service')) {
      context.handle(
        _serviceMeta,
        service.isAcceptableOrUnknown(data['service']!, _serviceMeta),
      );
    }
    if (data.containsKey('plays')) {
      context.handle(
        _playsMeta,
        plays.isAcceptableOrUnknown(data['plays']!, _playsMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {titleId};
  @override
  MovieWatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieWatch(
      titleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_id'],
      )!,
      watchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}watched_at'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      service: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service'],
      ),
      plays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plays'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $MovieWatchesTable createAlias(String alias) {
    return $MovieWatchesTable(attachedDatabase, alias);
  }
}

class MovieWatch extends DataClass implements Insertable<MovieWatch> {
  final String titleId;
  final int? watchedAt;
  final int loggedAt;
  final String? service;
  final int plays;
  final int updatedAt;
  final bool deleted;
  const MovieWatch({
    required this.titleId,
    this.watchedAt,
    required this.loggedAt,
    this.service,
    required this.plays,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['title_id'] = Variable<String>(titleId);
    if (!nullToAbsent || watchedAt != null) {
      map['watched_at'] = Variable<int>(watchedAt);
    }
    map['logged_at'] = Variable<int>(loggedAt);
    if (!nullToAbsent || service != null) {
      map['service'] = Variable<String>(service);
    }
    map['plays'] = Variable<int>(plays);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  MovieWatchesCompanion toCompanion(bool nullToAbsent) {
    return MovieWatchesCompanion(
      titleId: Value(titleId),
      watchedAt: watchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(watchedAt),
      loggedAt: Value(loggedAt),
      service: service == null && nullToAbsent
          ? const Value.absent()
          : Value(service),
      plays: Value(plays),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory MovieWatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieWatch(
      titleId: serializer.fromJson<String>(json['titleId']),
      watchedAt: serializer.fromJson<int?>(json['watchedAt']),
      loggedAt: serializer.fromJson<int>(json['loggedAt']),
      service: serializer.fromJson<String?>(json['service']),
      plays: serializer.fromJson<int>(json['plays']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'titleId': serializer.toJson<String>(titleId),
      'watchedAt': serializer.toJson<int?>(watchedAt),
      'loggedAt': serializer.toJson<int>(loggedAt),
      'service': serializer.toJson<String?>(service),
      'plays': serializer.toJson<int>(plays),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  MovieWatch copyWith({
    String? titleId,
    Value<int?> watchedAt = const Value.absent(),
    int? loggedAt,
    Value<String?> service = const Value.absent(),
    int? plays,
    int? updatedAt,
    bool? deleted,
  }) => MovieWatch(
    titleId: titleId ?? this.titleId,
    watchedAt: watchedAt.present ? watchedAt.value : this.watchedAt,
    loggedAt: loggedAt ?? this.loggedAt,
    service: service.present ? service.value : this.service,
    plays: plays ?? this.plays,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  MovieWatch copyWithCompanion(MovieWatchesCompanion data) {
    return MovieWatch(
      titleId: data.titleId.present ? data.titleId.value : this.titleId,
      watchedAt: data.watchedAt.present ? data.watchedAt.value : this.watchedAt,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      service: data.service.present ? data.service.value : this.service,
      plays: data.plays.present ? data.plays.value : this.plays,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieWatch(')
          ..write('titleId: $titleId, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('service: $service, ')
          ..write('plays: $plays, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    titleId,
    watchedAt,
    loggedAt,
    service,
    plays,
    updatedAt,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieWatch &&
          other.titleId == this.titleId &&
          other.watchedAt == this.watchedAt &&
          other.loggedAt == this.loggedAt &&
          other.service == this.service &&
          other.plays == this.plays &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class MovieWatchesCompanion extends UpdateCompanion<MovieWatch> {
  final Value<String> titleId;
  final Value<int?> watchedAt;
  final Value<int> loggedAt;
  final Value<String?> service;
  final Value<int> plays;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> rowid;
  const MovieWatchesCompanion({
    this.titleId = const Value.absent(),
    this.watchedAt = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.service = const Value.absent(),
    this.plays = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovieWatchesCompanion.insert({
    required String titleId,
    this.watchedAt = const Value.absent(),
    required int loggedAt,
    this.service = const Value.absent(),
    this.plays = const Value.absent(),
    required int updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : titleId = Value(titleId),
       loggedAt = Value(loggedAt),
       updatedAt = Value(updatedAt);
  static Insertable<MovieWatch> custom({
    Expression<String>? titleId,
    Expression<int>? watchedAt,
    Expression<int>? loggedAt,
    Expression<String>? service,
    Expression<int>? plays,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (titleId != null) 'title_id': titleId,
      if (watchedAt != null) 'watched_at': watchedAt,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (service != null) 'service': service,
      if (plays != null) 'plays': plays,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovieWatchesCompanion copyWith({
    Value<String>? titleId,
    Value<int?>? watchedAt,
    Value<int>? loggedAt,
    Value<String?>? service,
    Value<int>? plays,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return MovieWatchesCompanion(
      titleId: titleId ?? this.titleId,
      watchedAt: watchedAt ?? this.watchedAt,
      loggedAt: loggedAt ?? this.loggedAt,
      service: service ?? this.service,
      plays: plays ?? this.plays,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (titleId.present) {
      map['title_id'] = Variable<String>(titleId.value);
    }
    if (watchedAt.present) {
      map['watched_at'] = Variable<int>(watchedAt.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (service.present) {
      map['service'] = Variable<String>(service.value);
    }
    if (plays.present) {
      map['plays'] = Variable<int>(plays.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieWatchesCompanion(')
          ..write('titleId: $titleId, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('service: $service, ')
          ..write('plays: $plays, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserServicesTable extends UserServices
    with TableInfo<$UserServicesTable, UserService> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserServicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serviceMeta = const VerificationMeta(
    'service',
  );
  @override
  late final GeneratedColumn<String> service = GeneratedColumn<String>(
    'service',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyPriceMeta = const VerificationMeta(
    'monthlyPrice',
  );
  @override
  late final GeneratedColumn<double> monthlyPrice = GeneratedColumn<double>(
    'monthly_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    service,
    monthlyPrice,
    currency,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_services';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserService> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('service')) {
      context.handle(
        _serviceMeta,
        service.isAcceptableOrUnknown(data['service']!, _serviceMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceMeta);
    }
    if (data.containsKey('monthly_price')) {
      context.handle(
        _monthlyPriceMeta,
        monthlyPrice.isAcceptableOrUnknown(
          data['monthly_price']!,
          _monthlyPriceMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {service};
  @override
  UserService map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserService(
      service: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service'],
      )!,
      monthlyPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_price'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $UserServicesTable createAlias(String alias) {
    return $UserServicesTable(attachedDatabase, alias);
  }
}

class UserService extends DataClass implements Insertable<UserService> {
  final String service;
  final double? monthlyPrice;

  /// The symbol the price was entered in. Null when there is no price.
  final String? currency;
  final int updatedAt;
  final bool deleted;
  const UserService({
    required this.service,
    this.monthlyPrice,
    this.currency,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['service'] = Variable<String>(service);
    if (!nullToAbsent || monthlyPrice != null) {
      map['monthly_price'] = Variable<double>(monthlyPrice);
    }
    if (!nullToAbsent || currency != null) {
      map['currency'] = Variable<String>(currency);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  UserServicesCompanion toCompanion(bool nullToAbsent) {
    return UserServicesCompanion(
      service: Value(service),
      monthlyPrice: monthlyPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyPrice),
      currency: currency == null && nullToAbsent
          ? const Value.absent()
          : Value(currency),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory UserService.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserService(
      service: serializer.fromJson<String>(json['service']),
      monthlyPrice: serializer.fromJson<double?>(json['monthlyPrice']),
      currency: serializer.fromJson<String?>(json['currency']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'service': serializer.toJson<String>(service),
      'monthlyPrice': serializer.toJson<double?>(monthlyPrice),
      'currency': serializer.toJson<String?>(currency),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  UserService copyWith({
    String? service,
    Value<double?> monthlyPrice = const Value.absent(),
    Value<String?> currency = const Value.absent(),
    int? updatedAt,
    bool? deleted,
  }) => UserService(
    service: service ?? this.service,
    monthlyPrice: monthlyPrice.present ? monthlyPrice.value : this.monthlyPrice,
    currency: currency.present ? currency.value : this.currency,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  UserService copyWithCompanion(UserServicesCompanion data) {
    return UserService(
      service: data.service.present ? data.service.value : this.service,
      monthlyPrice: data.monthlyPrice.present
          ? data.monthlyPrice.value
          : this.monthlyPrice,
      currency: data.currency.present ? data.currency.value : this.currency,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserService(')
          ..write('service: $service, ')
          ..write('monthlyPrice: $monthlyPrice, ')
          ..write('currency: $currency, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(service, monthlyPrice, currency, updatedAt, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserService &&
          other.service == this.service &&
          other.monthlyPrice == this.monthlyPrice &&
          other.currency == this.currency &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class UserServicesCompanion extends UpdateCompanion<UserService> {
  final Value<String> service;
  final Value<double?> monthlyPrice;
  final Value<String?> currency;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> rowid;
  const UserServicesCompanion({
    this.service = const Value.absent(),
    this.monthlyPrice = const Value.absent(),
    this.currency = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserServicesCompanion.insert({
    required String service,
    this.monthlyPrice = const Value.absent(),
    this.currency = const Value.absent(),
    required int updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : service = Value(service),
       updatedAt = Value(updatedAt);
  static Insertable<UserService> custom({
    Expression<String>? service,
    Expression<double>? monthlyPrice,
    Expression<String>? currency,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (service != null) 'service': service,
      if (monthlyPrice != null) 'monthly_price': monthlyPrice,
      if (currency != null) 'currency': currency,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserServicesCompanion copyWith({
    Value<String>? service,
    Value<double?>? monthlyPrice,
    Value<String?>? currency,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return UserServicesCompanion(
      service: service ?? this.service,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
      currency: currency ?? this.currency,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (service.present) {
      map['service'] = Variable<String>(service.value);
    }
    if (monthlyPrice.present) {
      map['monthly_price'] = Variable<double>(monthlyPrice.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserServicesCompanion(')
          ..write('service: $service, ')
          ..write('monthlyPrice: $monthlyPrice, ')
          ..write('currency: $currency, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EarnedBadgesTable extends EarnedBadges
    with TableInfo<$EarnedBadgesTable, EarnedBadge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EarnedBadgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _badgeIdMeta = const VerificationMeta(
    'badgeId',
  );
  @override
  late final GeneratedColumn<String> badgeId = GeneratedColumn<String>(
    'badge_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _earnedAtMeta = const VerificationMeta(
    'earnedAt',
  );
  @override
  late final GeneratedColumn<int> earnedAt = GeneratedColumn<int>(
    'earned_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [badgeId, earnedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'earned_badges';
  @override
  VerificationContext validateIntegrity(
    Insertable<EarnedBadge> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('badge_id')) {
      context.handle(
        _badgeIdMeta,
        badgeId.isAcceptableOrUnknown(data['badge_id']!, _badgeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_badgeIdMeta);
    }
    if (data.containsKey('earned_at')) {
      context.handle(
        _earnedAtMeta,
        earnedAt.isAcceptableOrUnknown(data['earned_at']!, _earnedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_earnedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {badgeId};
  @override
  EarnedBadge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EarnedBadge(
      badgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}badge_id'],
      )!,
      earnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}earned_at'],
      )!,
    );
  }

  @override
  $EarnedBadgesTable createAlias(String alias) {
    return $EarnedBadgesTable(attachedDatabase, alias);
  }
}

class EarnedBadge extends DataClass implements Insertable<EarnedBadge> {
  final String badgeId;
  final int earnedAt;
  const EarnedBadge({required this.badgeId, required this.earnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['badge_id'] = Variable<String>(badgeId);
    map['earned_at'] = Variable<int>(earnedAt);
    return map;
  }

  EarnedBadgesCompanion toCompanion(bool nullToAbsent) {
    return EarnedBadgesCompanion(
      badgeId: Value(badgeId),
      earnedAt: Value(earnedAt),
    );
  }

  factory EarnedBadge.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EarnedBadge(
      badgeId: serializer.fromJson<String>(json['badgeId']),
      earnedAt: serializer.fromJson<int>(json['earnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'badgeId': serializer.toJson<String>(badgeId),
      'earnedAt': serializer.toJson<int>(earnedAt),
    };
  }

  EarnedBadge copyWith({String? badgeId, int? earnedAt}) => EarnedBadge(
    badgeId: badgeId ?? this.badgeId,
    earnedAt: earnedAt ?? this.earnedAt,
  );
  EarnedBadge copyWithCompanion(EarnedBadgesCompanion data) {
    return EarnedBadge(
      badgeId: data.badgeId.present ? data.badgeId.value : this.badgeId,
      earnedAt: data.earnedAt.present ? data.earnedAt.value : this.earnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EarnedBadge(')
          ..write('badgeId: $badgeId, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(badgeId, earnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EarnedBadge &&
          other.badgeId == this.badgeId &&
          other.earnedAt == this.earnedAt);
}

class EarnedBadgesCompanion extends UpdateCompanion<EarnedBadge> {
  final Value<String> badgeId;
  final Value<int> earnedAt;
  final Value<int> rowid;
  const EarnedBadgesCompanion({
    this.badgeId = const Value.absent(),
    this.earnedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EarnedBadgesCompanion.insert({
    required String badgeId,
    required int earnedAt,
    this.rowid = const Value.absent(),
  }) : badgeId = Value(badgeId),
       earnedAt = Value(earnedAt);
  static Insertable<EarnedBadge> custom({
    Expression<String>? badgeId,
    Expression<int>? earnedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (badgeId != null) 'badge_id': badgeId,
      if (earnedAt != null) 'earned_at': earnedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EarnedBadgesCompanion copyWith({
    Value<String>? badgeId,
    Value<int>? earnedAt,
    Value<int>? rowid,
  }) {
    return EarnedBadgesCompanion(
      badgeId: badgeId ?? this.badgeId,
      earnedAt: earnedAt ?? this.earnedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (badgeId.present) {
      map['badge_id'] = Variable<String>(badgeId.value);
    }
    if (earnedAt.present) {
      map['earned_at'] = Variable<int>(earnedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EarnedBadgesCompanion(')
          ..write('badgeId: $badgeId, ')
          ..write('earnedAt: $earnedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TitlesTable titles = $TitlesTable(this);
  late final $EpisodesTable episodes = $EpisodesTable(this);
  late final $LibraryItemsTable libraryItems = $LibraryItemsTable(this);
  late final $EpisodeWatchesTable episodeWatches = $EpisodeWatchesTable(this);
  late final $MovieWatchesTable movieWatches = $MovieWatchesTable(this);
  late final $UserServicesTable userServices = $UserServicesTable(this);
  late final $EarnedBadgesTable earnedBadges = $EarnedBadgesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final Index episodesTitleOrd = Index(
    'episodes_title_ord',
    'CREATE INDEX episodes_title_ord ON episodes (title_id, ord)',
  );
  late final Index episodesAirDate = Index(
    'episodes_air_date',
    'CREATE INDEX episodes_air_date ON episodes (air_date)',
  );
  late final Index episodeWatchesTitle = Index(
    'episode_watches_title',
    'CREATE INDEX episode_watches_title ON episode_watches (title_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    titles,
    episodes,
    libraryItems,
    episodeWatches,
    movieWatches,
    userServices,
    earnedBadges,
    settings,
    episodesTitleOrd,
    episodesAirDate,
    episodeWatchesTitle,
  ];
}

typedef $$TitlesTableCreateCompanionBuilder = TitlesCompanion Function({
  required String id,
  required MediaType type,
  required String name,
  Value<int?> year,
  Value<String> overview,
  Value<String> genres,
  Value<int?> runtime,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String?> releaseDate,
  Value<String?> trailerUrl,
  Value<bool> ended,
  Value<String> castJson,
  required int fetchedAt,
  Value<int> rowid,
});
typedef $$TitlesTableUpdateCompanionBuilder = TitlesCompanion Function({
  Value<String> id,
  Value<MediaType> type,
  Value<String> name,
  Value<int?> year,
  Value<String> overview,
  Value<String> genres,
  Value<int?> runtime,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String?> releaseDate,
  Value<String?> trailerUrl,
  Value<bool> ended,
  Value<String> castJson,
  Value<int> fetchedAt,
  Value<int> rowid,
});

class $$TitlesTableFilterComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MediaType, MediaType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trailerUrl => $composableBuilder(
    column: $table.trailerUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ended => $composableBuilder(
    column: $table.ended,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get castJson => $composableBuilder(
    column: $table.castJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TitlesTableOrderingComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trailerUrl => $composableBuilder(
    column: $table.trailerUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ended => $composableBuilder(
    column: $table.ended,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get castJson => $composableBuilder(
    column: $table.castJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TitlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MediaType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get genres =>
      $composableBuilder(column: $table.genres, builder: (column) => column);

  GeneratedColumn<int> get runtime =>
      $composableBuilder(column: $table.runtime, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trailerUrl => $composableBuilder(
    column: $table.trailerUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get ended =>
      $composableBuilder(column: $table.ended, builder: (column) => column);

  GeneratedColumn<String> get castJson =>
      $composableBuilder(column: $table.castJson, builder: (column) => column);

  GeneratedColumn<int> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$TitlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TitlesTable,
          TitleRow,
          $$TitlesTableFilterComposer,
          $$TitlesTableOrderingComposer,
          $$TitlesTableAnnotationComposer,
          $$TitlesTableCreateCompanionBuilder,
          $$TitlesTableUpdateCompanionBuilder,
          (TitleRow, BaseReferences<_$AppDatabase, $TitlesTable, TitleRow>),
          TitleRow,
          PrefetchHooks Function()
        > {
  $$TitlesTableTableManager(_$AppDatabase db, $TitlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TitlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TitlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TitlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<MediaType> type = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String> overview = const Value.absent(),
                Value<String> genres = const Value.absent(),
                Value<int?> runtime = const Value.absent(),
                Value<String?> posterPath = const Value.absent(),
                Value<String?> backdropPath = const Value.absent(),
                Value<String?> releaseDate = const Value.absent(),
                Value<String?> trailerUrl = const Value.absent(),
                Value<bool> ended = const Value.absent(),
                Value<String> castJson = const Value.absent(),
                Value<int> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TitlesCompanion(
                id: id,
                type: type,
                name: name,
                year: year,
                overview: overview,
                genres: genres,
                runtime: runtime,
                posterPath: posterPath,
                backdropPath: backdropPath,
                releaseDate: releaseDate,
                trailerUrl: trailerUrl,
                ended: ended,
                castJson: castJson,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required MediaType type,
                required String name,
                Value<int?> year = const Value.absent(),
                Value<String> overview = const Value.absent(),
                Value<String> genres = const Value.absent(),
                Value<int?> runtime = const Value.absent(),
                Value<String?> posterPath = const Value.absent(),
                Value<String?> backdropPath = const Value.absent(),
                Value<String?> releaseDate = const Value.absent(),
                Value<String?> trailerUrl = const Value.absent(),
                Value<bool> ended = const Value.absent(),
                Value<String> castJson = const Value.absent(),
                required int fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => TitlesCompanion.insert(
                id: id,
                type: type,
                name: name,
                year: year,
                overview: overview,
                genres: genres,
                runtime: runtime,
                posterPath: posterPath,
                backdropPath: backdropPath,
                releaseDate: releaseDate,
                trailerUrl: trailerUrl,
                ended: ended,
                castJson: castJson,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TitlesTable, TitleRow>(table),
                  BaseReferences<_$AppDatabase, $TitlesTable, TitleRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TitlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TitlesTable,
      TitleRow,
      $$TitlesTableFilterComposer,
      $$TitlesTableOrderingComposer,
      $$TitlesTableAnnotationComposer,
      $$TitlesTableCreateCompanionBuilder,
      $$TitlesTableUpdateCompanionBuilder,
      (TitleRow, BaseReferences<_$AppDatabase, $TitlesTable, TitleRow>),
      TitleRow,
      PrefetchHooks Function()
    >;
typedef $$EpisodesTableCreateCompanionBuilder = EpisodesCompanion Function({
  required String id,
  required String titleId,
  required int season,
  required int number,
  required int ord,
  required String name,
  Value<String?> airDate,
  Value<int?> runtime,
  Value<String> overview,
  Value<String?> stillPath,
  Value<int> rowid,
});
typedef $$EpisodesTableUpdateCompanionBuilder = EpisodesCompanion Function({
  Value<String> id,
  Value<String> titleId,
  Value<int> season,
  Value<int> number,
  Value<int> ord,
  Value<String> name,
  Value<String?> airDate,
  Value<int?> runtime,
  Value<String> overview,
  Value<String?> stillPath,
  Value<int> rowid,
});

class $$EpisodesTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodesTable> {
  $$EpisodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ord => $composableBuilder(
    column: $table.ord,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get airDate => $composableBuilder(
    column: $table.airDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stillPath => $composableBuilder(
    column: $table.stillPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EpisodesTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodesTable> {
  $$EpisodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ord => $composableBuilder(
    column: $table.ord,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get airDate => $composableBuilder(
    column: $table.airDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stillPath => $composableBuilder(
    column: $table.stillPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EpisodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodesTable> {
  $$EpisodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleId =>
      $composableBuilder(column: $table.titleId, builder: (column) => column);

  GeneratedColumn<int> get season =>
      $composableBuilder(column: $table.season, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<int> get ord =>
      $composableBuilder(column: $table.ord, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get airDate =>
      $composableBuilder(column: $table.airDate, builder: (column) => column);

  GeneratedColumn<int> get runtime =>
      $composableBuilder(column: $table.runtime, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get stillPath =>
      $composableBuilder(column: $table.stillPath, builder: (column) => column);
}

class $$EpisodesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodesTable,
          EpisodeRow,
          $$EpisodesTableFilterComposer,
          $$EpisodesTableOrderingComposer,
          $$EpisodesTableAnnotationComposer,
          $$EpisodesTableCreateCompanionBuilder,
          $$EpisodesTableUpdateCompanionBuilder,
          (
            EpisodeRow,
            BaseReferences<_$AppDatabase, $EpisodesTable, EpisodeRow>,
          ),
          EpisodeRow,
          PrefetchHooks Function()
        > {
  $$EpisodesTableTableManager(_$AppDatabase db, $EpisodesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpisodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EpisodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> titleId = const Value.absent(),
                Value<int> season = const Value.absent(),
                Value<int> number = const Value.absent(),
                Value<int> ord = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> airDate = const Value.absent(),
                Value<int?> runtime = const Value.absent(),
                Value<String> overview = const Value.absent(),
                Value<String?> stillPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodesCompanion(
                id: id,
                titleId: titleId,
                season: season,
                number: number,
                ord: ord,
                name: name,
                airDate: airDate,
                runtime: runtime,
                overview: overview,
                stillPath: stillPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String titleId,
                required int season,
                required int number,
                required int ord,
                required String name,
                Value<String?> airDate = const Value.absent(),
                Value<int?> runtime = const Value.absent(),
                Value<String> overview = const Value.absent(),
                Value<String?> stillPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodesCompanion.insert(
                id: id,
                titleId: titleId,
                season: season,
                number: number,
                ord: ord,
                name: name,
                airDate: airDate,
                runtime: runtime,
                overview: overview,
                stillPath: stillPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EpisodesTable, EpisodeRow>(table),
                  BaseReferences<_$AppDatabase, $EpisodesTable, EpisodeRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EpisodesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodesTable,
      EpisodeRow,
      $$EpisodesTableFilterComposer,
      $$EpisodesTableOrderingComposer,
      $$EpisodesTableAnnotationComposer,
      $$EpisodesTableCreateCompanionBuilder,
      $$EpisodesTableUpdateCompanionBuilder,
      (EpisodeRow, BaseReferences<_$AppDatabase, $EpisodesTable, EpisodeRow>),
      EpisodeRow,
      PrefetchHooks Function()
    >;
typedef $$LibraryItemsTableCreateCompanionBuilder =
    LibraryItemsCompanion Function({
      required String titleId,
      required WatchStatus status,
      Value<double?> rating,
      Value<String> review,
      Value<String> notes,
      Value<String?> waitingForDub,
      Value<bool> wasOnWatchlist,
      required int addedAt,
      Value<int?> finishedAt,
      required int lastActivityAt,
      required int updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$LibraryItemsTableUpdateCompanionBuilder =
    LibraryItemsCompanion Function({
      Value<String> titleId,
      Value<WatchStatus> status,
      Value<double?> rating,
      Value<String> review,
      Value<String> notes,
      Value<String?> waitingForDub,
      Value<bool> wasOnWatchlist,
      Value<int> addedAt,
      Value<int?> finishedAt,
      Value<int> lastActivityAt,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });

class $$LibraryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $LibraryItemsTable> {
  $$LibraryItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WatchStatus, WatchStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get review => $composableBuilder(
    column: $table.review,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waitingForDub => $composableBuilder(
    column: $table.waitingForDub,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wasOnWatchlist => $composableBuilder(
    column: $table.wasOnWatchlist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LibraryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $LibraryItemsTable> {
  $$LibraryItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get review => $composableBuilder(
    column: $table.review,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waitingForDub => $composableBuilder(
    column: $table.waitingForDub,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wasOnWatchlist => $composableBuilder(
    column: $table.wasOnWatchlist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LibraryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LibraryItemsTable> {
  $$LibraryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get titleId =>
      $composableBuilder(column: $table.titleId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WatchStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get review =>
      $composableBuilder(column: $table.review, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get waitingForDub => $composableBuilder(
    column: $table.waitingForDub,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get wasOnWatchlist => $composableBuilder(
    column: $table.wasOnWatchlist,
    builder: (column) => column,
  );

  GeneratedColumn<int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$LibraryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LibraryItemsTable,
          LibraryItem,
          $$LibraryItemsTableFilterComposer,
          $$LibraryItemsTableOrderingComposer,
          $$LibraryItemsTableAnnotationComposer,
          $$LibraryItemsTableCreateCompanionBuilder,
          $$LibraryItemsTableUpdateCompanionBuilder,
          (
            LibraryItem,
            BaseReferences<_$AppDatabase, $LibraryItemsTable, LibraryItem>,
          ),
          LibraryItem,
          PrefetchHooks Function()
        > {
  $$LibraryItemsTableTableManager(_$AppDatabase db, $LibraryItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LibraryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LibraryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LibraryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> titleId = const Value.absent(),
                Value<WatchStatus> status = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String> review = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> waitingForDub = const Value.absent(),
                Value<bool> wasOnWatchlist = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<int?> finishedAt = const Value.absent(),
                Value<int> lastActivityAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LibraryItemsCompanion(
                titleId: titleId,
                status: status,
                rating: rating,
                review: review,
                notes: notes,
                waitingForDub: waitingForDub,
                wasOnWatchlist: wasOnWatchlist,
                addedAt: addedAt,
                finishedAt: finishedAt,
                lastActivityAt: lastActivityAt,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String titleId,
                required WatchStatus status,
                Value<double?> rating = const Value.absent(),
                Value<String> review = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> waitingForDub = const Value.absent(),
                Value<bool> wasOnWatchlist = const Value.absent(),
                required int addedAt,
                Value<int?> finishedAt = const Value.absent(),
                required int lastActivityAt,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LibraryItemsCompanion.insert(
                titleId: titleId,
                status: status,
                rating: rating,
                review: review,
                notes: notes,
                waitingForDub: waitingForDub,
                wasOnWatchlist: wasOnWatchlist,
                addedAt: addedAt,
                finishedAt: finishedAt,
                lastActivityAt: lastActivityAt,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LibraryItemsTable, LibraryItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LibraryItemsTable,
                    LibraryItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LibraryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LibraryItemsTable,
      LibraryItem,
      $$LibraryItemsTableFilterComposer,
      $$LibraryItemsTableOrderingComposer,
      $$LibraryItemsTableAnnotationComposer,
      $$LibraryItemsTableCreateCompanionBuilder,
      $$LibraryItemsTableUpdateCompanionBuilder,
      (
        LibraryItem,
        BaseReferences<_$AppDatabase, $LibraryItemsTable, LibraryItem>,
      ),
      LibraryItem,
      PrefetchHooks Function()
    >;
typedef $$EpisodeWatchesTableCreateCompanionBuilder =
    EpisodeWatchesCompanion Function({
      required String episodeId,
      required String titleId,
      Value<int?> watchedAt,
      required int loggedAt,
      Value<String?> service,
      Value<int> plays,
      required int updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$EpisodeWatchesTableUpdateCompanionBuilder =
    EpisodeWatchesCompanion Function({
      Value<String> episodeId,
      Value<String> titleId,
      Value<int?> watchedAt,
      Value<int> loggedAt,
      Value<String?> service,
      Value<int> plays,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });

class $$EpisodeWatchesTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodeWatchesTable> {
  $$EpisodeWatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plays => $composableBuilder(
    column: $table.plays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EpisodeWatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodeWatchesTable> {
  $$EpisodeWatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plays => $composableBuilder(
    column: $table.plays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EpisodeWatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodeWatchesTable> {
  $$EpisodeWatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumn<String> get titleId =>
      $composableBuilder(column: $table.titleId, builder: (column) => column);

  GeneratedColumn<int> get watchedAt =>
      $composableBuilder(column: $table.watchedAt, builder: (column) => column);

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get service =>
      $composableBuilder(column: $table.service, builder: (column) => column);

  GeneratedColumn<int> get plays =>
      $composableBuilder(column: $table.plays, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$EpisodeWatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodeWatchesTable,
          EpisodeWatch,
          $$EpisodeWatchesTableFilterComposer,
          $$EpisodeWatchesTableOrderingComposer,
          $$EpisodeWatchesTableAnnotationComposer,
          $$EpisodeWatchesTableCreateCompanionBuilder,
          $$EpisodeWatchesTableUpdateCompanionBuilder,
          (
            EpisodeWatch,
            BaseReferences<_$AppDatabase, $EpisodeWatchesTable, EpisodeWatch>,
          ),
          EpisodeWatch,
          PrefetchHooks Function()
        > {
  $$EpisodeWatchesTableTableManager(
    _$AppDatabase db,
    $EpisodeWatchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodeWatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpisodeWatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EpisodeWatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> episodeId = const Value.absent(),
                Value<String> titleId = const Value.absent(),
                Value<int?> watchedAt = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String?> service = const Value.absent(),
                Value<int> plays = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodeWatchesCompanion(
                episodeId: episodeId,
                titleId: titleId,
                watchedAt: watchedAt,
                loggedAt: loggedAt,
                service: service,
                plays: plays,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String episodeId,
                required String titleId,
                Value<int?> watchedAt = const Value.absent(),
                required int loggedAt,
                Value<String?> service = const Value.absent(),
                Value<int> plays = const Value.absent(),
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodeWatchesCompanion.insert(
                episodeId: episodeId,
                titleId: titleId,
                watchedAt: watchedAt,
                loggedAt: loggedAt,
                service: service,
                plays: plays,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EpisodeWatchesTable, EpisodeWatch>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EpisodeWatchesTable,
                    EpisodeWatch
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EpisodeWatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodeWatchesTable,
      EpisodeWatch,
      $$EpisodeWatchesTableFilterComposer,
      $$EpisodeWatchesTableOrderingComposer,
      $$EpisodeWatchesTableAnnotationComposer,
      $$EpisodeWatchesTableCreateCompanionBuilder,
      $$EpisodeWatchesTableUpdateCompanionBuilder,
      (
        EpisodeWatch,
        BaseReferences<_$AppDatabase, $EpisodeWatchesTable, EpisodeWatch>,
      ),
      EpisodeWatch,
      PrefetchHooks Function()
    >;
typedef $$MovieWatchesTableCreateCompanionBuilder =
    MovieWatchesCompanion Function({
      required String titleId,
      Value<int?> watchedAt,
      required int loggedAt,
      Value<String?> service,
      Value<int> plays,
      required int updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$MovieWatchesTableUpdateCompanionBuilder =
    MovieWatchesCompanion Function({
      Value<String> titleId,
      Value<int?> watchedAt,
      Value<int> loggedAt,
      Value<String?> service,
      Value<int> plays,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });

class $$MovieWatchesTableFilterComposer
    extends Composer<_$AppDatabase, $MovieWatchesTable> {
  $$MovieWatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plays => $composableBuilder(
    column: $table.plays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovieWatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieWatchesTable> {
  $$MovieWatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get titleId => $composableBuilder(
    column: $table.titleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plays => $composableBuilder(
    column: $table.plays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovieWatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieWatchesTable> {
  $$MovieWatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get titleId =>
      $composableBuilder(column: $table.titleId, builder: (column) => column);

  GeneratedColumn<int> get watchedAt =>
      $composableBuilder(column: $table.watchedAt, builder: (column) => column);

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get service =>
      $composableBuilder(column: $table.service, builder: (column) => column);

  GeneratedColumn<int> get plays =>
      $composableBuilder(column: $table.plays, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$MovieWatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovieWatchesTable,
          MovieWatch,
          $$MovieWatchesTableFilterComposer,
          $$MovieWatchesTableOrderingComposer,
          $$MovieWatchesTableAnnotationComposer,
          $$MovieWatchesTableCreateCompanionBuilder,
          $$MovieWatchesTableUpdateCompanionBuilder,
          (
            MovieWatch,
            BaseReferences<_$AppDatabase, $MovieWatchesTable, MovieWatch>,
          ),
          MovieWatch,
          PrefetchHooks Function()
        > {
  $$MovieWatchesTableTableManager(_$AppDatabase db, $MovieWatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieWatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieWatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieWatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> titleId = const Value.absent(),
                Value<int?> watchedAt = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String?> service = const Value.absent(),
                Value<int> plays = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovieWatchesCompanion(
                titleId: titleId,
                watchedAt: watchedAt,
                loggedAt: loggedAt,
                service: service,
                plays: plays,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String titleId,
                Value<int?> watchedAt = const Value.absent(),
                required int loggedAt,
                Value<String?> service = const Value.absent(),
                Value<int> plays = const Value.absent(),
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovieWatchesCompanion.insert(
                titleId: titleId,
                watchedAt: watchedAt,
                loggedAt: loggedAt,
                service: service,
                plays: plays,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MovieWatchesTable, MovieWatch>(table),
                  BaseReferences<_$AppDatabase, $MovieWatchesTable, MovieWatch>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MovieWatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovieWatchesTable,
      MovieWatch,
      $$MovieWatchesTableFilterComposer,
      $$MovieWatchesTableOrderingComposer,
      $$MovieWatchesTableAnnotationComposer,
      $$MovieWatchesTableCreateCompanionBuilder,
      $$MovieWatchesTableUpdateCompanionBuilder,
      (
        MovieWatch,
        BaseReferences<_$AppDatabase, $MovieWatchesTable, MovieWatch>,
      ),
      MovieWatch,
      PrefetchHooks Function()
    >;
typedef $$UserServicesTableCreateCompanionBuilder =
    UserServicesCompanion Function({
      required String service,
      Value<double?> monthlyPrice,
      Value<String?> currency,
      required int updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$UserServicesTableUpdateCompanionBuilder =
    UserServicesCompanion Function({
      Value<String> service,
      Value<double?> monthlyPrice,
      Value<String?> currency,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<int> rowid,
    });

class $$UserServicesTableFilterComposer
    extends Composer<_$AppDatabase, $UserServicesTable> {
  $$UserServicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyPrice => $composableBuilder(
    column: $table.monthlyPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserServicesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserServicesTable> {
  $$UserServicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyPrice => $composableBuilder(
    column: $table.monthlyPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserServicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserServicesTable> {
  $$UserServicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get service =>
      $composableBuilder(column: $table.service, builder: (column) => column);

  GeneratedColumn<double> get monthlyPrice => $composableBuilder(
    column: $table.monthlyPrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$UserServicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserServicesTable,
          UserService,
          $$UserServicesTableFilterComposer,
          $$UserServicesTableOrderingComposer,
          $$UserServicesTableAnnotationComposer,
          $$UserServicesTableCreateCompanionBuilder,
          $$UserServicesTableUpdateCompanionBuilder,
          (
            UserService,
            BaseReferences<_$AppDatabase, $UserServicesTable, UserService>,
          ),
          UserService,
          PrefetchHooks Function()
        > {
  $$UserServicesTableTableManager(_$AppDatabase db, $UserServicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserServicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserServicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserServicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> service = const Value.absent(),
                Value<double?> monthlyPrice = const Value.absent(),
                Value<String?> currency = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserServicesCompanion(
                service: service,
                monthlyPrice: monthlyPrice,
                currency: currency,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String service,
                Value<double?> monthlyPrice = const Value.absent(),
                Value<String?> currency = const Value.absent(),
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserServicesCompanion.insert(
                service: service,
                monthlyPrice: monthlyPrice,
                currency: currency,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserServicesTable, UserService>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserServicesTable,
                    UserService
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserServicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserServicesTable,
      UserService,
      $$UserServicesTableFilterComposer,
      $$UserServicesTableOrderingComposer,
      $$UserServicesTableAnnotationComposer,
      $$UserServicesTableCreateCompanionBuilder,
      $$UserServicesTableUpdateCompanionBuilder,
      (
        UserService,
        BaseReferences<_$AppDatabase, $UserServicesTable, UserService>,
      ),
      UserService,
      PrefetchHooks Function()
    >;
typedef $$EarnedBadgesTableCreateCompanionBuilder =
    EarnedBadgesCompanion Function({
      required String badgeId,
      required int earnedAt,
      Value<int> rowid,
    });
typedef $$EarnedBadgesTableUpdateCompanionBuilder =
    EarnedBadgesCompanion Function({
      Value<String> badgeId,
      Value<int> earnedAt,
      Value<int> rowid,
    });

class $$EarnedBadgesTableFilterComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTable> {
  $$EarnedBadgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get badgeId => $composableBuilder(
    column: $table.badgeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EarnedBadgesTableOrderingComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTable> {
  $$EarnedBadgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get badgeId => $composableBuilder(
    column: $table.badgeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EarnedBadgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTable> {
  $$EarnedBadgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get badgeId =>
      $composableBuilder(column: $table.badgeId, builder: (column) => column);

  GeneratedColumn<int> get earnedAt =>
      $composableBuilder(column: $table.earnedAt, builder: (column) => column);
}

class $$EarnedBadgesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EarnedBadgesTable,
          EarnedBadge,
          $$EarnedBadgesTableFilterComposer,
          $$EarnedBadgesTableOrderingComposer,
          $$EarnedBadgesTableAnnotationComposer,
          $$EarnedBadgesTableCreateCompanionBuilder,
          $$EarnedBadgesTableUpdateCompanionBuilder,
          (
            EarnedBadge,
            BaseReferences<_$AppDatabase, $EarnedBadgesTable, EarnedBadge>,
          ),
          EarnedBadge,
          PrefetchHooks Function()
        > {
  $$EarnedBadgesTableTableManager(_$AppDatabase db, $EarnedBadgesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EarnedBadgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EarnedBadgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EarnedBadgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> badgeId = const Value.absent(),
                Value<int> earnedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EarnedBadgesCompanion(
                badgeId: badgeId,
                earnedAt: earnedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String badgeId,
                required int earnedAt,
                Value<int> rowid = const Value.absent(),
              }) => EarnedBadgesCompanion.insert(
                badgeId: badgeId,
                earnedAt: earnedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EarnedBadgesTable, EarnedBadge>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EarnedBadgesTable,
                    EarnedBadge
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EarnedBadgesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EarnedBadgesTable,
      EarnedBadge,
      $$EarnedBadgesTableFilterComposer,
      $$EarnedBadgesTableOrderingComposer,
      $$EarnedBadgesTableAnnotationComposer,
      $$EarnedBadgesTableCreateCompanionBuilder,
      $$EarnedBadgesTableUpdateCompanionBuilder,
      (
        EarnedBadge,
        BaseReferences<_$AppDatabase, $EarnedBadgesTable, EarnedBadge>,
      ),
      EarnedBadge,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TitlesTableTableManager get titles =>
      $$TitlesTableTableManager(_db, _db.titles);
  $$EpisodesTableTableManager get episodes =>
      $$EpisodesTableTableManager(_db, _db.episodes);
  $$LibraryItemsTableTableManager get libraryItems =>
      $$LibraryItemsTableTableManager(_db, _db.libraryItems);
  $$EpisodeWatchesTableTableManager get episodeWatches =>
      $$EpisodeWatchesTableTableManager(_db, _db.episodeWatches);
  $$MovieWatchesTableTableManager get movieWatches =>
      $$MovieWatchesTableTableManager(_db, _db.movieWatches);
  $$UserServicesTableTableManager get userServices =>
      $$UserServicesTableTableManager(_db, _db.userServices);
  $$EarnedBadgesTableTableManager get earnedBadges =>
      $$EarnedBadgesTableTableManager(_db, _db.earnedBadges);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
