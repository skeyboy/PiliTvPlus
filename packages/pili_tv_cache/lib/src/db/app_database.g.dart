// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VideoCardsTable extends tables.VideoCards
    with TableInfo<$VideoCardsTable, VideoCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _bvidMeta = const VerificationMeta('bvid');
  @override
  late final GeneratedColumn<String> bvid = GeneratedColumn<String>(
    'bvid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coverUrlMeta = const VerificationMeta(
    'coverUrl',
  );
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
    'cover_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _badgeMeta = const VerificationMeta('badge');
  @override
  late final GeneratedColumn<String> badge = GeneratedColumn<String>(
    'badge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _viewCountMeta = const VerificationMeta(
    'viewCount',
  );
  @override
  late final GeneratedColumn<int> viewCount = GeneratedColumn<int>(
    'view_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _danmakuCountMeta = const VerificationMeta(
    'danmakuCount',
  );
  @override
  late final GeneratedColumn<int> danmakuCount = GeneratedColumn<int>(
    'danmaku_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  List<GeneratedColumn> get $columns => [
    bvid,
    title,
    coverUrl,
    author,
    badge,
    durationSeconds,
    viewCount,
    danmakuCount,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('bvid')) {
      context.handle(
        _bvidMeta,
        bvid.isAcceptableOrUnknown(data['bvid']!, _bvidMeta),
      );
    } else if (isInserting) {
      context.missing(_bvidMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('cover_url')) {
      context.handle(
        _coverUrlMeta,
        coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_coverUrlMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('badge')) {
      context.handle(
        _badgeMeta,
        badge.isAcceptableOrUnknown(data['badge']!, _badgeMeta),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('view_count')) {
      context.handle(
        _viewCountMeta,
        viewCount.isAcceptableOrUnknown(data['view_count']!, _viewCountMeta),
      );
    }
    if (data.containsKey('danmaku_count')) {
      context.handle(
        _danmakuCountMeta,
        danmakuCount.isAcceptableOrUnknown(
          data['danmaku_count']!,
          _danmakuCountMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {bvid};
  @override
  VideoCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoCard(
      bvid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bvid'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      coverUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_url'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      badge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}badge'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      viewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}view_count'],
      )!,
      danmakuCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}danmaku_count'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VideoCardsTable createAlias(String alias) {
    return $VideoCardsTable(attachedDatabase, alias);
  }
}

class VideoCard extends DataClass implements Insertable<VideoCard> {
  final String bvid;
  final String title;
  final String coverUrl;
  final String author;
  final String badge;
  final int durationSeconds;
  final int viewCount;
  final int danmakuCount;

  /// epoch milliseconds of the last time this row was refreshed.
  final int updatedAt;
  const VideoCard({
    required this.bvid,
    required this.title,
    required this.coverUrl,
    required this.author,
    required this.badge,
    required this.durationSeconds,
    required this.viewCount,
    required this.danmakuCount,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['bvid'] = Variable<String>(bvid);
    map['title'] = Variable<String>(title);
    map['cover_url'] = Variable<String>(coverUrl);
    map['author'] = Variable<String>(author);
    map['badge'] = Variable<String>(badge);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['view_count'] = Variable<int>(viewCount);
    map['danmaku_count'] = Variable<int>(danmakuCount);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  VideoCardsCompanion toCompanion(bool nullToAbsent) {
    return VideoCardsCompanion(
      bvid: Value(bvid),
      title: Value(title),
      coverUrl: Value(coverUrl),
      author: Value(author),
      badge: Value(badge),
      durationSeconds: Value(durationSeconds),
      viewCount: Value(viewCount),
      danmakuCount: Value(danmakuCount),
      updatedAt: Value(updatedAt),
    );
  }

  factory VideoCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoCard(
      bvid: serializer.fromJson<String>(json['bvid']),
      title: serializer.fromJson<String>(json['title']),
      coverUrl: serializer.fromJson<String>(json['coverUrl']),
      author: serializer.fromJson<String>(json['author']),
      badge: serializer.fromJson<String>(json['badge']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      viewCount: serializer.fromJson<int>(json['viewCount']),
      danmakuCount: serializer.fromJson<int>(json['danmakuCount']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'bvid': serializer.toJson<String>(bvid),
      'title': serializer.toJson<String>(title),
      'coverUrl': serializer.toJson<String>(coverUrl),
      'author': serializer.toJson<String>(author),
      'badge': serializer.toJson<String>(badge),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'viewCount': serializer.toJson<int>(viewCount),
      'danmakuCount': serializer.toJson<int>(danmakuCount),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  VideoCard copyWith({
    String? bvid,
    String? title,
    String? coverUrl,
    String? author,
    String? badge,
    int? durationSeconds,
    int? viewCount,
    int? danmakuCount,
    int? updatedAt,
  }) => VideoCard(
    bvid: bvid ?? this.bvid,
    title: title ?? this.title,
    coverUrl: coverUrl ?? this.coverUrl,
    author: author ?? this.author,
    badge: badge ?? this.badge,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    viewCount: viewCount ?? this.viewCount,
    danmakuCount: danmakuCount ?? this.danmakuCount,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VideoCard copyWithCompanion(VideoCardsCompanion data) {
    return VideoCard(
      bvid: data.bvid.present ? data.bvid.value : this.bvid,
      title: data.title.present ? data.title.value : this.title,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
      author: data.author.present ? data.author.value : this.author,
      badge: data.badge.present ? data.badge.value : this.badge,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      viewCount: data.viewCount.present ? data.viewCount.value : this.viewCount,
      danmakuCount: data.danmakuCount.present
          ? data.danmakuCount.value
          : this.danmakuCount,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoCard(')
          ..write('bvid: $bvid, ')
          ..write('title: $title, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('author: $author, ')
          ..write('badge: $badge, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('viewCount: $viewCount, ')
          ..write('danmakuCount: $danmakuCount, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    bvid,
    title,
    coverUrl,
    author,
    badge,
    durationSeconds,
    viewCount,
    danmakuCount,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoCard &&
          other.bvid == this.bvid &&
          other.title == this.title &&
          other.coverUrl == this.coverUrl &&
          other.author == this.author &&
          other.badge == this.badge &&
          other.durationSeconds == this.durationSeconds &&
          other.viewCount == this.viewCount &&
          other.danmakuCount == this.danmakuCount &&
          other.updatedAt == this.updatedAt);
}

class VideoCardsCompanion extends UpdateCompanion<VideoCard> {
  final Value<String> bvid;
  final Value<String> title;
  final Value<String> coverUrl;
  final Value<String> author;
  final Value<String> badge;
  final Value<int> durationSeconds;
  final Value<int> viewCount;
  final Value<int> danmakuCount;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const VideoCardsCompanion({
    this.bvid = const Value.absent(),
    this.title = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.author = const Value.absent(),
    this.badge = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.viewCount = const Value.absent(),
    this.danmakuCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoCardsCompanion.insert({
    required String bvid,
    required String title,
    required String coverUrl,
    required String author,
    this.badge = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.viewCount = const Value.absent(),
    this.danmakuCount = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : bvid = Value(bvid),
       title = Value(title),
       coverUrl = Value(coverUrl),
       author = Value(author),
       updatedAt = Value(updatedAt);
  static Insertable<VideoCard> custom({
    Expression<String>? bvid,
    Expression<String>? title,
    Expression<String>? coverUrl,
    Expression<String>? author,
    Expression<String>? badge,
    Expression<int>? durationSeconds,
    Expression<int>? viewCount,
    Expression<int>? danmakuCount,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (bvid != null) 'bvid': bvid,
      if (title != null) 'title': title,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (author != null) 'author': author,
      if (badge != null) 'badge': badge,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (viewCount != null) 'view_count': viewCount,
      if (danmakuCount != null) 'danmaku_count': danmakuCount,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoCardsCompanion copyWith({
    Value<String>? bvid,
    Value<String>? title,
    Value<String>? coverUrl,
    Value<String>? author,
    Value<String>? badge,
    Value<int>? durationSeconds,
    Value<int>? viewCount,
    Value<int>? danmakuCount,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return VideoCardsCompanion(
      bvid: bvid ?? this.bvid,
      title: title ?? this.title,
      coverUrl: coverUrl ?? this.coverUrl,
      author: author ?? this.author,
      badge: badge ?? this.badge,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      viewCount: viewCount ?? this.viewCount,
      danmakuCount: danmakuCount ?? this.danmakuCount,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (bvid.present) {
      map['bvid'] = Variable<String>(bvid.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (badge.present) {
      map['badge'] = Variable<String>(badge.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (viewCount.present) {
      map['view_count'] = Variable<int>(viewCount.value);
    }
    if (danmakuCount.present) {
      map['danmaku_count'] = Variable<int>(danmakuCount.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoCardsCompanion(')
          ..write('bvid: $bvid, ')
          ..write('title: $title, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('author: $author, ')
          ..write('badge: $badge, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('viewCount: $viewCount, ')
          ..write('danmakuCount: $danmakuCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FeedItemsTable extends tables.FeedItems
    with TableInfo<$FeedItemsTable, FeedItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _feedKeyMeta = const VerificationMeta(
    'feedKey',
  );
  @override
  late final GeneratedColumn<String> feedKey = GeneratedColumn<String>(
    'feed_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bvidMeta = const VerificationMeta('bvid');
  @override
  late final GeneratedColumn<String> bvid = GeneratedColumn<String>(
    'bvid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES video_cards (bvid) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [feedKey, page, position, bvid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feed_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('feed_key')) {
      context.handle(
        _feedKeyMeta,
        feedKey.isAcceptableOrUnknown(data['feed_key']!, _feedKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_feedKeyMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('bvid')) {
      context.handle(
        _bvidMeta,
        bvid.isAcceptableOrUnknown(data['bvid']!, _bvidMeta),
      );
    } else if (isInserting) {
      context.missing(_bvidMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {feedKey, page, position};
  @override
  FeedItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedItem(
      feedKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feed_key'],
      )!,
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      bvid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bvid'],
      )!,
    );
  }

  @override
  $FeedItemsTable createAlias(String alias) {
    return $FeedItemsTable(attachedDatabase, alias);
  }
}

class FeedItem extends DataClass implements Insertable<FeedItem> {
  final String feedKey;
  final int page;
  final int position;
  final String bvid;
  const FeedItem({
    required this.feedKey,
    required this.page,
    required this.position,
    required this.bvid,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['feed_key'] = Variable<String>(feedKey);
    map['page'] = Variable<int>(page);
    map['position'] = Variable<int>(position);
    map['bvid'] = Variable<String>(bvid);
    return map;
  }

  FeedItemsCompanion toCompanion(bool nullToAbsent) {
    return FeedItemsCompanion(
      feedKey: Value(feedKey),
      page: Value(page),
      position: Value(position),
      bvid: Value(bvid),
    );
  }

  factory FeedItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedItem(
      feedKey: serializer.fromJson<String>(json['feedKey']),
      page: serializer.fromJson<int>(json['page']),
      position: serializer.fromJson<int>(json['position']),
      bvid: serializer.fromJson<String>(json['bvid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'feedKey': serializer.toJson<String>(feedKey),
      'page': serializer.toJson<int>(page),
      'position': serializer.toJson<int>(position),
      'bvid': serializer.toJson<String>(bvid),
    };
  }

  FeedItem copyWith({
    String? feedKey,
    int? page,
    int? position,
    String? bvid,
  }) => FeedItem(
    feedKey: feedKey ?? this.feedKey,
    page: page ?? this.page,
    position: position ?? this.position,
    bvid: bvid ?? this.bvid,
  );
  FeedItem copyWithCompanion(FeedItemsCompanion data) {
    return FeedItem(
      feedKey: data.feedKey.present ? data.feedKey.value : this.feedKey,
      page: data.page.present ? data.page.value : this.page,
      position: data.position.present ? data.position.value : this.position,
      bvid: data.bvid.present ? data.bvid.value : this.bvid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedItem(')
          ..write('feedKey: $feedKey, ')
          ..write('page: $page, ')
          ..write('position: $position, ')
          ..write('bvid: $bvid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(feedKey, page, position, bvid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedItem &&
          other.feedKey == this.feedKey &&
          other.page == this.page &&
          other.position == this.position &&
          other.bvid == this.bvid);
}

class FeedItemsCompanion extends UpdateCompanion<FeedItem> {
  final Value<String> feedKey;
  final Value<int> page;
  final Value<int> position;
  final Value<String> bvid;
  final Value<int> rowid;
  const FeedItemsCompanion({
    this.feedKey = const Value.absent(),
    this.page = const Value.absent(),
    this.position = const Value.absent(),
    this.bvid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FeedItemsCompanion.insert({
    required String feedKey,
    required int page,
    required int position,
    required String bvid,
    this.rowid = const Value.absent(),
  }) : feedKey = Value(feedKey),
       page = Value(page),
       position = Value(position),
       bvid = Value(bvid);
  static Insertable<FeedItem> custom({
    Expression<String>? feedKey,
    Expression<int>? page,
    Expression<int>? position,
    Expression<String>? bvid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (feedKey != null) 'feed_key': feedKey,
      if (page != null) 'page': page,
      if (position != null) 'position': position,
      if (bvid != null) 'bvid': bvid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FeedItemsCompanion copyWith({
    Value<String>? feedKey,
    Value<int>? page,
    Value<int>? position,
    Value<String>? bvid,
    Value<int>? rowid,
  }) {
    return FeedItemsCompanion(
      feedKey: feedKey ?? this.feedKey,
      page: page ?? this.page,
      position: position ?? this.position,
      bvid: bvid ?? this.bvid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (feedKey.present) {
      map['feed_key'] = Variable<String>(feedKey.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (bvid.present) {
      map['bvid'] = Variable<String>(bvid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedItemsCompanion(')
          ..write('feedKey: $feedKey, ')
          ..write('page: $page, ')
          ..write('position: $position, ')
          ..write('bvid: $bvid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FeedMetaTable extends tables.FeedMeta
    with TableInfo<$FeedMetaTable, FeedMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _feedKeyMeta = const VerificationMeta(
    'feedKey',
  );
  @override
  late final GeneratedColumn<String> feedKey = GeneratedColumn<String>(
    'feed_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasMoreMeta = const VerificationMeta(
    'hasMore',
  );
  @override
  late final GeneratedColumn<bool> hasMore = GeneratedColumn<bool>(
    'has_more',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_more" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
  @override
  List<GeneratedColumn> get $columns => [feedKey, page, hasMore, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feed_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('feed_key')) {
      context.handle(
        _feedKeyMeta,
        feedKey.isAcceptableOrUnknown(data['feed_key']!, _feedKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_feedKeyMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('has_more')) {
      context.handle(
        _hasMoreMeta,
        hasMore.isAcceptableOrUnknown(data['has_more']!, _hasMoreMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {feedKey, page};
  @override
  FeedMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedMetaData(
      feedKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feed_key'],
      )!,
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      hasMore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_more'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FeedMetaTable createAlias(String alias) {
    return $FeedMetaTable(attachedDatabase, alias);
  }
}

class FeedMetaData extends DataClass implements Insertable<FeedMetaData> {
  final String feedKey;
  final int page;
  final bool hasMore;
  final int updatedAt;
  const FeedMetaData({
    required this.feedKey,
    required this.page,
    required this.hasMore,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['feed_key'] = Variable<String>(feedKey);
    map['page'] = Variable<int>(page);
    map['has_more'] = Variable<bool>(hasMore);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FeedMetaCompanion toCompanion(bool nullToAbsent) {
    return FeedMetaCompanion(
      feedKey: Value(feedKey),
      page: Value(page),
      hasMore: Value(hasMore),
      updatedAt: Value(updatedAt),
    );
  }

  factory FeedMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedMetaData(
      feedKey: serializer.fromJson<String>(json['feedKey']),
      page: serializer.fromJson<int>(json['page']),
      hasMore: serializer.fromJson<bool>(json['hasMore']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'feedKey': serializer.toJson<String>(feedKey),
      'page': serializer.toJson<int>(page),
      'hasMore': serializer.toJson<bool>(hasMore),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  FeedMetaData copyWith({
    String? feedKey,
    int? page,
    bool? hasMore,
    int? updatedAt,
  }) => FeedMetaData(
    feedKey: feedKey ?? this.feedKey,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FeedMetaData copyWithCompanion(FeedMetaCompanion data) {
    return FeedMetaData(
      feedKey: data.feedKey.present ? data.feedKey.value : this.feedKey,
      page: data.page.present ? data.page.value : this.page,
      hasMore: data.hasMore.present ? data.hasMore.value : this.hasMore,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedMetaData(')
          ..write('feedKey: $feedKey, ')
          ..write('page: $page, ')
          ..write('hasMore: $hasMore, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(feedKey, page, hasMore, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedMetaData &&
          other.feedKey == this.feedKey &&
          other.page == this.page &&
          other.hasMore == this.hasMore &&
          other.updatedAt == this.updatedAt);
}

class FeedMetaCompanion extends UpdateCompanion<FeedMetaData> {
  final Value<String> feedKey;
  final Value<int> page;
  final Value<bool> hasMore;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FeedMetaCompanion({
    this.feedKey = const Value.absent(),
    this.page = const Value.absent(),
    this.hasMore = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FeedMetaCompanion.insert({
    required String feedKey,
    required int page,
    this.hasMore = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : feedKey = Value(feedKey),
       page = Value(page),
       updatedAt = Value(updatedAt);
  static Insertable<FeedMetaData> custom({
    Expression<String>? feedKey,
    Expression<int>? page,
    Expression<bool>? hasMore,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (feedKey != null) 'feed_key': feedKey,
      if (page != null) 'page': page,
      if (hasMore != null) 'has_more': hasMore,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FeedMetaCompanion copyWith({
    Value<String>? feedKey,
    Value<int>? page,
    Value<bool>? hasMore,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FeedMetaCompanion(
      feedKey: feedKey ?? this.feedKey,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (feedKey.present) {
      map['feed_key'] = Variable<String>(feedKey.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (hasMore.present) {
      map['has_more'] = Variable<bool>(hasMore.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedMetaCompanion(')
          ..write('feedKey: $feedKey, ')
          ..write('page: $page, ')
          ..write('hasMore: $hasMore, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VideoDetailsTable extends tables.VideoDetails
    with TableInfo<$VideoDetailsTable, VideoDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _bvidMeta = const VerificationMeta('bvid');
  @override
  late final GeneratedColumn<String> bvid = GeneratedColumn<String>(
    'bvid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  @override
  List<GeneratedColumn> get $columns => [bvid, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('bvid')) {
      context.handle(
        _bvidMeta,
        bvid.isAcceptableOrUnknown(data['bvid']!, _bvidMeta),
      );
    } else if (isInserting) {
      context.missing(_bvidMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {bvid};
  @override
  VideoDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoDetail(
      bvid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bvid'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VideoDetailsTable createAlias(String alias) {
    return $VideoDetailsTable(attachedDatabase, alias);
  }
}

class VideoDetail extends DataClass implements Insertable<VideoDetail> {
  final String bvid;
  final String payload;
  final int updatedAt;
  const VideoDetail({
    required this.bvid,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['bvid'] = Variable<String>(bvid);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  VideoDetailsCompanion toCompanion(bool nullToAbsent) {
    return VideoDetailsCompanion(
      bvid: Value(bvid),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory VideoDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoDetail(
      bvid: serializer.fromJson<String>(json['bvid']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'bvid': serializer.toJson<String>(bvid),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  VideoDetail copyWith({String? bvid, String? payload, int? updatedAt}) =>
      VideoDetail(
        bvid: bvid ?? this.bvid,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  VideoDetail copyWithCompanion(VideoDetailsCompanion data) {
    return VideoDetail(
      bvid: data.bvid.present ? data.bvid.value : this.bvid,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoDetail(')
          ..write('bvid: $bvid, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(bvid, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoDetail &&
          other.bvid == this.bvid &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class VideoDetailsCompanion extends UpdateCompanion<VideoDetail> {
  final Value<String> bvid;
  final Value<String> payload;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const VideoDetailsCompanion({
    this.bvid = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoDetailsCompanion.insert({
    required String bvid,
    required String payload,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : bvid = Value(bvid),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<VideoDetail> custom({
    Expression<String>? bvid,
    Expression<String>? payload,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (bvid != null) 'bvid': bvid,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoDetailsCompanion copyWith({
    Value<String>? bvid,
    Value<String>? payload,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return VideoDetailsCompanion(
      bvid: bvid ?? this.bvid,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (bvid.present) {
      map['bvid'] = Variable<String>(bvid.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoDetailsCompanion(')
          ..write('bvid: $bvid, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CommentPagesTable extends tables.CommentPages
    with TableInfo<$CommentPagesTable, CommentPage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CommentPagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _aidMeta = const VerificationMeta('aid');
  @override
  late final GeneratedColumn<int> aid = GeneratedColumn<int>(
    'aid',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextMeta = const VerificationMeta('next');
  @override
  late final GeneratedColumn<int> next = GeneratedColumn<int>(
    'next',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  @override
  List<GeneratedColumn> get $columns => [aid, next, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'comment_pages';
  @override
  VerificationContext validateIntegrity(
    Insertable<CommentPage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('aid')) {
      context.handle(
        _aidMeta,
        aid.isAcceptableOrUnknown(data['aid']!, _aidMeta),
      );
    } else if (isInserting) {
      context.missing(_aidMeta);
    }
    if (data.containsKey('next')) {
      context.handle(
        _nextMeta,
        next.isAcceptableOrUnknown(data['next']!, _nextMeta),
      );
    } else if (isInserting) {
      context.missing(_nextMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {aid, next};
  @override
  CommentPage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CommentPage(
      aid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}aid'],
      )!,
      next: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CommentPagesTable createAlias(String alias) {
    return $CommentPagesTable(attachedDatabase, alias);
  }
}

class CommentPage extends DataClass implements Insertable<CommentPage> {
  final int aid;
  final int next;
  final String payload;
  final int updatedAt;
  const CommentPage({
    required this.aid,
    required this.next,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['aid'] = Variable<int>(aid);
    map['next'] = Variable<int>(next);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  CommentPagesCompanion toCompanion(bool nullToAbsent) {
    return CommentPagesCompanion(
      aid: Value(aid),
      next: Value(next),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory CommentPage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CommentPage(
      aid: serializer.fromJson<int>(json['aid']),
      next: serializer.fromJson<int>(json['next']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'aid': serializer.toJson<int>(aid),
      'next': serializer.toJson<int>(next),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  CommentPage copyWith({
    int? aid,
    int? next,
    String? payload,
    int? updatedAt,
  }) => CommentPage(
    aid: aid ?? this.aid,
    next: next ?? this.next,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CommentPage copyWithCompanion(CommentPagesCompanion data) {
    return CommentPage(
      aid: data.aid.present ? data.aid.value : this.aid,
      next: data.next.present ? data.next.value : this.next,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CommentPage(')
          ..write('aid: $aid, ')
          ..write('next: $next, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(aid, next, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CommentPage &&
          other.aid == this.aid &&
          other.next == this.next &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class CommentPagesCompanion extends UpdateCompanion<CommentPage> {
  final Value<int> aid;
  final Value<int> next;
  final Value<String> payload;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const CommentPagesCompanion({
    this.aid = const Value.absent(),
    this.next = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CommentPagesCompanion.insert({
    required int aid,
    required int next,
    required String payload,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : aid = Value(aid),
       next = Value(next),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<CommentPage> custom({
    Expression<int>? aid,
    Expression<int>? next,
    Expression<String>? payload,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (aid != null) 'aid': aid,
      if (next != null) 'next': next,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CommentPagesCompanion copyWith({
    Value<int>? aid,
    Value<int>? next,
    Value<String>? payload,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return CommentPagesCompanion(
      aid: aid ?? this.aid,
      next: next ?? this.next,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (aid.present) {
      map['aid'] = Variable<int>(aid.value);
    }
    if (next.present) {
      map['next'] = Variable<int>(next.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CommentPagesCompanion(')
          ..write('aid: $aid, ')
          ..write('next: $next, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JsonEntriesTable extends tables.JsonEntries
    with TableInfo<$JsonEntriesTable, JsonEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JsonEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  @override
  List<GeneratedColumn> get $columns => [key, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'json_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JsonEntry> instance, {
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
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  JsonEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JsonEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $JsonEntriesTable createAlias(String alias) {
    return $JsonEntriesTable(attachedDatabase, alias);
  }
}

class JsonEntry extends DataClass implements Insertable<JsonEntry> {
  final String key;
  final String payload;
  final int updatedAt;
  const JsonEntry({
    required this.key,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  JsonEntriesCompanion toCompanion(bool nullToAbsent) {
    return JsonEntriesCompanion(
      key: Value(key),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory JsonEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JsonEntry(
      key: serializer.fromJson<String>(json['key']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  JsonEntry copyWith({String? key, String? payload, int? updatedAt}) =>
      JsonEntry(
        key: key ?? this.key,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  JsonEntry copyWithCompanion(JsonEntriesCompanion data) {
    return JsonEntry(
      key: data.key.present ? data.key.value : this.key,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JsonEntry(')
          ..write('key: $key, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JsonEntry &&
          other.key == this.key &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class JsonEntriesCompanion extends UpdateCompanion<JsonEntry> {
  final Value<String> key;
  final Value<String> payload;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const JsonEntriesCompanion({
    this.key = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JsonEntriesCompanion.insert({
    required String key,
    required String payload,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<JsonEntry> custom({
    Expression<String>? key,
    Expression<String>? payload,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JsonEntriesCompanion copyWith({
    Value<String>? key,
    Value<String>? payload,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return JsonEntriesCompanion(
      key: key ?? this.key,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JsonEntriesCompanion(')
          ..write('key: $key, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VideoCardsTable videoCards = $VideoCardsTable(this);
  late final $FeedItemsTable feedItems = $FeedItemsTable(this);
  late final $FeedMetaTable feedMeta = $FeedMetaTable(this);
  late final $VideoDetailsTable videoDetails = $VideoDetailsTable(this);
  late final $CommentPagesTable commentPages = $CommentPagesTable(this);
  late final $JsonEntriesTable jsonEntries = $JsonEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    videoCards,
    feedItems,
    feedMeta,
    videoDetails,
    commentPages,
    jsonEntries,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'video_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('feed_items', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$VideoCardsTableCreateCompanionBuilder =
    VideoCardsCompanion Function({
      required String bvid,
      required String title,
      required String coverUrl,
      required String author,
      Value<String> badge,
      Value<int> durationSeconds,
      Value<int> viewCount,
      Value<int> danmakuCount,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$VideoCardsTableUpdateCompanionBuilder =
    VideoCardsCompanion Function({
      Value<String> bvid,
      Value<String> title,
      Value<String> coverUrl,
      Value<String> author,
      Value<String> badge,
      Value<int> durationSeconds,
      Value<int> viewCount,
      Value<int> danmakuCount,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$VideoCardsTableReferences
    extends BaseReferences<_$AppDatabase, $VideoCardsTable, VideoCard> {
  $$VideoCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FeedItemsTable, List<FeedItem>>
  _feedItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedItems,
    aliasName: 'video_cards__bvid__feed_items__bvid',
  );

  $$FeedItemsTableProcessedTableManager get feedItemsRefs {
    final manager = $$FeedItemsTableTableManager(
      $_db,
      $_db.feedItems,
    ).filter((f) => f.bvid.bvid.sqlEquals($_itemColumn<String>('bvid')!));

    final cache = $_typedResult.readTableOrNull(_feedItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VideoCardsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoCardsTable> {
  $$VideoCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get bvid => $composableBuilder(
    column: $table.bvid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get badge => $composableBuilder(
    column: $table.badge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get viewCount => $composableBuilder(
    column: $table.viewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get danmakuCount => $composableBuilder(
    column: $table.danmakuCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> feedItemsRefs(
    Expression<bool> Function($$FeedItemsTableFilterComposer f) f,
  ) {
    final $$FeedItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bvid,
      referencedTable: $db.feedItems,
      getReferencedColumn: (t) => t.bvid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedItemsTableFilterComposer(
            $db: $db,
            $table: $db.feedItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideoCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoCardsTable> {
  $$VideoCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get bvid => $composableBuilder(
    column: $table.bvid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get badge => $composableBuilder(
    column: $table.badge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get viewCount => $composableBuilder(
    column: $table.viewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get danmakuCount => $composableBuilder(
    column: $table.danmakuCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VideoCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoCardsTable> {
  $$VideoCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get bvid =>
      $composableBuilder(column: $table.bvid, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get badge =>
      $composableBuilder(column: $table.badge, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get viewCount =>
      $composableBuilder(column: $table.viewCount, builder: (column) => column);

  GeneratedColumn<int> get danmakuCount => $composableBuilder(
    column: $table.danmakuCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> feedItemsRefs<T extends Object>(
    Expression<T> Function($$FeedItemsTableAnnotationComposer a) f,
  ) {
    final $$FeedItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bvid,
      referencedTable: $db.feedItems,
      getReferencedColumn: (t) => t.bvid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideoCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoCardsTable,
          VideoCard,
          $$VideoCardsTableFilterComposer,
          $$VideoCardsTableOrderingComposer,
          $$VideoCardsTableAnnotationComposer,
          $$VideoCardsTableCreateCompanionBuilder,
          $$VideoCardsTableUpdateCompanionBuilder,
          (VideoCard, $$VideoCardsTableReferences),
          VideoCard,
          PrefetchHooks Function({bool feedItemsRefs})
        > {
  $$VideoCardsTableTableManager(_$AppDatabase db, $VideoCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> bvid = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> coverUrl = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<String> badge = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> viewCount = const Value.absent(),
                Value<int> danmakuCount = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoCardsCompanion(
                bvid: bvid,
                title: title,
                coverUrl: coverUrl,
                author: author,
                badge: badge,
                durationSeconds: durationSeconds,
                viewCount: viewCount,
                danmakuCount: danmakuCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String bvid,
                required String title,
                required String coverUrl,
                required String author,
                Value<String> badge = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> viewCount = const Value.absent(),
                Value<int> danmakuCount = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VideoCardsCompanion.insert(
                bvid: bvid,
                title: title,
                coverUrl: coverUrl,
                author: author,
                badge: badge,
                durationSeconds: durationSeconds,
                viewCount: viewCount,
                danmakuCount: danmakuCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoCardsTable, VideoCard>(table),
                  $$VideoCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({feedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (feedItemsRefs) db.feedItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (feedItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      VideoCard,
                      $VideoCardsTable,
                      FeedItem,
                      $FeedItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$VideoCardsTableReferences
                          ._feedItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$VideoCardsTableReferences(
                            db,
                            table,
                            p0,
                          ).feedItemsRefs,
                      currentColumn: 'bvid',
                      referencedColumn: 'bvid',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VideoCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoCardsTable,
      VideoCard,
      $$VideoCardsTableFilterComposer,
      $$VideoCardsTableOrderingComposer,
      $$VideoCardsTableAnnotationComposer,
      $$VideoCardsTableCreateCompanionBuilder,
      $$VideoCardsTableUpdateCompanionBuilder,
      (VideoCard, $$VideoCardsTableReferences),
      VideoCard,
      PrefetchHooks Function({bool feedItemsRefs})
    >;
typedef $$FeedItemsTableCreateCompanionBuilder =
    FeedItemsCompanion Function({
      required String feedKey,
      required int page,
      required int position,
      required String bvid,
      Value<int> rowid,
    });
typedef $$FeedItemsTableUpdateCompanionBuilder =
    FeedItemsCompanion Function({
      Value<String> feedKey,
      Value<int> page,
      Value<int> position,
      Value<String> bvid,
      Value<int> rowid,
    });

final class $$FeedItemsTableReferences
    extends BaseReferences<_$AppDatabase, $FeedItemsTable, FeedItem> {
  $$FeedItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VideoCardsTable _bvidTable(_$AppDatabase db) =>
      db.videoCards.createAlias('feed_items__bvid__video_cards__bvid');

  $$VideoCardsTableProcessedTableManager get bvid {
    final $_column = $_itemColumn<String>('bvid')!;

    final manager = $$VideoCardsTableTableManager(
      $_db,
      $_db.videoCards,
    ).filter((f) => f.bvid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bvidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedItemsTable> {
  $$FeedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get feedKey => $composableBuilder(
    column: $table.feedKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$VideoCardsTableFilterComposer get bvid {
    final $$VideoCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bvid,
      referencedTable: $db.videoCards,
      getReferencedColumn: (t) => t.bvid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoCardsTableFilterComposer(
            $db: $db,
            $table: $db.videoCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedItemsTable> {
  $$FeedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get feedKey => $composableBuilder(
    column: $table.feedKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideoCardsTableOrderingComposer get bvid {
    final $$VideoCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bvid,
      referencedTable: $db.videoCards,
      getReferencedColumn: (t) => t.bvid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoCardsTableOrderingComposer(
            $db: $db,
            $table: $db.videoCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedItemsTable> {
  $$FeedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get feedKey =>
      $composableBuilder(column: $table.feedKey, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$VideoCardsTableAnnotationComposer get bvid {
    final $$VideoCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bvid,
      referencedTable: $db.videoCards,
      getReferencedColumn: (t) => t.bvid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedItemsTable,
          FeedItem,
          $$FeedItemsTableFilterComposer,
          $$FeedItemsTableOrderingComposer,
          $$FeedItemsTableAnnotationComposer,
          $$FeedItemsTableCreateCompanionBuilder,
          $$FeedItemsTableUpdateCompanionBuilder,
          (FeedItem, $$FeedItemsTableReferences),
          FeedItem,
          PrefetchHooks Function({bool bvid})
        > {
  $$FeedItemsTableTableManager(_$AppDatabase db, $FeedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> feedKey = const Value.absent(),
                Value<int> page = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> bvid = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeedItemsCompanion(
                feedKey: feedKey,
                page: page,
                position: position,
                bvid: bvid,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String feedKey,
                required int page,
                required int position,
                required String bvid,
                Value<int> rowid = const Value.absent(),
              }) => FeedItemsCompanion.insert(
                feedKey: feedKey,
                page: page,
                position: position,
                bvid: bvid,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedItemsTable, FeedItem>(table),
                  $$FeedItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bvid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (bvid) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bvid,
                                referencedTable: $$FeedItemsTableReferences
                                    ._bvidTable(db),
                                referencedColumn: $$FeedItemsTableReferences
                                    ._bvidTable(db)
                                    .bvid,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FeedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedItemsTable,
      FeedItem,
      $$FeedItemsTableFilterComposer,
      $$FeedItemsTableOrderingComposer,
      $$FeedItemsTableAnnotationComposer,
      $$FeedItemsTableCreateCompanionBuilder,
      $$FeedItemsTableUpdateCompanionBuilder,
      (FeedItem, $$FeedItemsTableReferences),
      FeedItem,
      PrefetchHooks Function({bool bvid})
    >;
typedef $$FeedMetaTableCreateCompanionBuilder =
    FeedMetaCompanion Function({
      required String feedKey,
      required int page,
      Value<bool> hasMore,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$FeedMetaTableUpdateCompanionBuilder =
    FeedMetaCompanion Function({
      Value<String> feedKey,
      Value<int> page,
      Value<bool> hasMore,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$FeedMetaTableFilterComposer
    extends Composer<_$AppDatabase, $FeedMetaTable> {
  $$FeedMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get feedKey => $composableBuilder(
    column: $table.feedKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeedMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedMetaTable> {
  $$FeedMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get feedKey => $composableBuilder(
    column: $table.feedKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeedMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedMetaTable> {
  $$FeedMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get feedKey =>
      $composableBuilder(column: $table.feedKey, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<bool> get hasMore =>
      $composableBuilder(column: $table.hasMore, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FeedMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedMetaTable,
          FeedMetaData,
          $$FeedMetaTableFilterComposer,
          $$FeedMetaTableOrderingComposer,
          $$FeedMetaTableAnnotationComposer,
          $$FeedMetaTableCreateCompanionBuilder,
          $$FeedMetaTableUpdateCompanionBuilder,
          (
            FeedMetaData,
            BaseReferences<_$AppDatabase, $FeedMetaTable, FeedMetaData>,
          ),
          FeedMetaData,
          PrefetchHooks Function()
        > {
  $$FeedMetaTableTableManager(_$AppDatabase db, $FeedMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> feedKey = const Value.absent(),
                Value<int> page = const Value.absent(),
                Value<bool> hasMore = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeedMetaCompanion(
                feedKey: feedKey,
                page: page,
                hasMore: hasMore,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String feedKey,
                required int page,
                Value<bool> hasMore = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FeedMetaCompanion.insert(
                feedKey: feedKey,
                page: page,
                hasMore: hasMore,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedMetaTable, FeedMetaData>(table),
                  BaseReferences<_$AppDatabase, $FeedMetaTable, FeedMetaData>(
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

typedef $$FeedMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedMetaTable,
      FeedMetaData,
      $$FeedMetaTableFilterComposer,
      $$FeedMetaTableOrderingComposer,
      $$FeedMetaTableAnnotationComposer,
      $$FeedMetaTableCreateCompanionBuilder,
      $$FeedMetaTableUpdateCompanionBuilder,
      (
        FeedMetaData,
        BaseReferences<_$AppDatabase, $FeedMetaTable, FeedMetaData>,
      ),
      FeedMetaData,
      PrefetchHooks Function()
    >;
typedef $$VideoDetailsTableCreateCompanionBuilder =
    VideoDetailsCompanion Function({
      required String bvid,
      required String payload,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$VideoDetailsTableUpdateCompanionBuilder =
    VideoDetailsCompanion Function({
      Value<String> bvid,
      Value<String> payload,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$VideoDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoDetailsTable> {
  $$VideoDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get bvid => $composableBuilder(
    column: $table.bvid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VideoDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoDetailsTable> {
  $$VideoDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get bvid => $composableBuilder(
    column: $table.bvid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VideoDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoDetailsTable> {
  $$VideoDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get bvid =>
      $composableBuilder(column: $table.bvid, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VideoDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoDetailsTable,
          VideoDetail,
          $$VideoDetailsTableFilterComposer,
          $$VideoDetailsTableOrderingComposer,
          $$VideoDetailsTableAnnotationComposer,
          $$VideoDetailsTableCreateCompanionBuilder,
          $$VideoDetailsTableUpdateCompanionBuilder,
          (
            VideoDetail,
            BaseReferences<_$AppDatabase, $VideoDetailsTable, VideoDetail>,
          ),
          VideoDetail,
          PrefetchHooks Function()
        > {
  $$VideoDetailsTableTableManager(_$AppDatabase db, $VideoDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> bvid = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoDetailsCompanion(
                bvid: bvid,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String bvid,
                required String payload,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VideoDetailsCompanion.insert(
                bvid: bvid,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoDetailsTable, VideoDetail>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VideoDetailsTable,
                    VideoDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VideoDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoDetailsTable,
      VideoDetail,
      $$VideoDetailsTableFilterComposer,
      $$VideoDetailsTableOrderingComposer,
      $$VideoDetailsTableAnnotationComposer,
      $$VideoDetailsTableCreateCompanionBuilder,
      $$VideoDetailsTableUpdateCompanionBuilder,
      (
        VideoDetail,
        BaseReferences<_$AppDatabase, $VideoDetailsTable, VideoDetail>,
      ),
      VideoDetail,
      PrefetchHooks Function()
    >;
typedef $$CommentPagesTableCreateCompanionBuilder =
    CommentPagesCompanion Function({
      required int aid,
      required int next,
      required String payload,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$CommentPagesTableUpdateCompanionBuilder =
    CommentPagesCompanion Function({
      Value<int> aid,
      Value<int> next,
      Value<String> payload,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$CommentPagesTableFilterComposer
    extends Composer<_$AppDatabase, $CommentPagesTable> {
  $$CommentPagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get aid => $composableBuilder(
    column: $table.aid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get next => $composableBuilder(
    column: $table.next,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CommentPagesTableOrderingComposer
    extends Composer<_$AppDatabase, $CommentPagesTable> {
  $$CommentPagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get aid => $composableBuilder(
    column: $table.aid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get next => $composableBuilder(
    column: $table.next,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CommentPagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CommentPagesTable> {
  $$CommentPagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get aid =>
      $composableBuilder(column: $table.aid, builder: (column) => column);

  GeneratedColumn<int> get next =>
      $composableBuilder(column: $table.next, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CommentPagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CommentPagesTable,
          CommentPage,
          $$CommentPagesTableFilterComposer,
          $$CommentPagesTableOrderingComposer,
          $$CommentPagesTableAnnotationComposer,
          $$CommentPagesTableCreateCompanionBuilder,
          $$CommentPagesTableUpdateCompanionBuilder,
          (
            CommentPage,
            BaseReferences<_$AppDatabase, $CommentPagesTable, CommentPage>,
          ),
          CommentPage,
          PrefetchHooks Function()
        > {
  $$CommentPagesTableTableManager(_$AppDatabase db, $CommentPagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CommentPagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CommentPagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CommentPagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> aid = const Value.absent(),
                Value<int> next = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommentPagesCompanion(
                aid: aid,
                next: next,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int aid,
                required int next,
                required String payload,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CommentPagesCompanion.insert(
                aid: aid,
                next: next,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CommentPagesTable, CommentPage>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CommentPagesTable,
                    CommentPage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CommentPagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CommentPagesTable,
      CommentPage,
      $$CommentPagesTableFilterComposer,
      $$CommentPagesTableOrderingComposer,
      $$CommentPagesTableAnnotationComposer,
      $$CommentPagesTableCreateCompanionBuilder,
      $$CommentPagesTableUpdateCompanionBuilder,
      (
        CommentPage,
        BaseReferences<_$AppDatabase, $CommentPagesTable, CommentPage>,
      ),
      CommentPage,
      PrefetchHooks Function()
    >;
typedef $$JsonEntriesTableCreateCompanionBuilder =
    JsonEntriesCompanion Function({
      required String key,
      required String payload,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$JsonEntriesTableUpdateCompanionBuilder =
    JsonEntriesCompanion Function({
      Value<String> key,
      Value<String> payload,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$JsonEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JsonEntriesTable> {
  $$JsonEntriesTableFilterComposer({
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

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JsonEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JsonEntriesTable> {
  $$JsonEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JsonEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JsonEntriesTable> {
  $$JsonEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$JsonEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JsonEntriesTable,
          JsonEntry,
          $$JsonEntriesTableFilterComposer,
          $$JsonEntriesTableOrderingComposer,
          $$JsonEntriesTableAnnotationComposer,
          $$JsonEntriesTableCreateCompanionBuilder,
          $$JsonEntriesTableUpdateCompanionBuilder,
          (
            JsonEntry,
            BaseReferences<_$AppDatabase, $JsonEntriesTable, JsonEntry>,
          ),
          JsonEntry,
          PrefetchHooks Function()
        > {
  $$JsonEntriesTableTableManager(_$AppDatabase db, $JsonEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JsonEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JsonEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JsonEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JsonEntriesCompanion(
                key: key,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String payload,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => JsonEntriesCompanion.insert(
                key: key,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JsonEntriesTable, JsonEntry>(table),
                  BaseReferences<_$AppDatabase, $JsonEntriesTable, JsonEntry>(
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

typedef $$JsonEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JsonEntriesTable,
      JsonEntry,
      $$JsonEntriesTableFilterComposer,
      $$JsonEntriesTableOrderingComposer,
      $$JsonEntriesTableAnnotationComposer,
      $$JsonEntriesTableCreateCompanionBuilder,
      $$JsonEntriesTableUpdateCompanionBuilder,
      (JsonEntry, BaseReferences<_$AppDatabase, $JsonEntriesTable, JsonEntry>),
      JsonEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VideoCardsTableTableManager get videoCards =>
      $$VideoCardsTableTableManager(_db, _db.videoCards);
  $$FeedItemsTableTableManager get feedItems =>
      $$FeedItemsTableTableManager(_db, _db.feedItems);
  $$FeedMetaTableTableManager get feedMeta =>
      $$FeedMetaTableTableManager(_db, _db.feedMeta);
  $$VideoDetailsTableTableManager get videoDetails =>
      $$VideoDetailsTableTableManager(_db, _db.videoDetails);
  $$CommentPagesTableTableManager get commentPages =>
      $$CommentPagesTableTableManager(_db, _db.commentPages);
  $$JsonEntriesTableTableManager get jsonEntries =>
      $$JsonEntriesTableTableManager(_db, _db.jsonEntries);
}
