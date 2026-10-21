// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WatchlistEntriesTable extends WatchlistEntries
    with TableInfo<$WatchlistEntriesTable, WatchlistEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotStageMeta = const VerificationMeta(
    'snapshotStage',
  );
  @override
  late final GeneratedColumn<String> snapshotStage = GeneratedColumn<String>(
    'snapshot_stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotAuctionDateMeta =
      const VerificationMeta('snapshotAuctionDate');
  @override
  late final GeneratedColumn<DateTime> snapshotAuctionDate =
      GeneratedColumn<DateTime>(
        'snapshot_auction_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _snapshotPriceMeta = const VerificationMeta(
    'snapshotPrice',
  );
  @override
  late final GeneratedColumn<int> snapshotPrice = GeneratedColumn<int>(
    'snapshot_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> tags =
      GeneratedColumn<String>(
        'tags',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($WatchlistEntriesTable.$convertertags);
  @override
  List<GeneratedColumn> get $columns => [
    propertyId,
    savedAt,
    snapshotStage,
    snapshotAuctionDate,
    snapshotPrice,
    tags,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlist_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WatchlistEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    if (data.containsKey('snapshot_stage')) {
      context.handle(
        _snapshotStageMeta,
        snapshotStage.isAcceptableOrUnknown(
          data['snapshot_stage']!,
          _snapshotStageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_snapshotStageMeta);
    }
    if (data.containsKey('snapshot_auction_date')) {
      context.handle(
        _snapshotAuctionDateMeta,
        snapshotAuctionDate.isAcceptableOrUnknown(
          data['snapshot_auction_date']!,
          _snapshotAuctionDateMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_price')) {
      context.handle(
        _snapshotPriceMeta,
        snapshotPrice.isAcceptableOrUnknown(
          data['snapshot_price']!,
          _snapshotPriceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {propertyId};
  @override
  WatchlistEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchlistEntryRow(
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
      snapshotStage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_stage'],
      )!,
      snapshotAuctionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snapshot_auction_date'],
      ),
      snapshotPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snapshot_price'],
      ),
      tags: $WatchlistEntriesTable.$convertertags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags'],
        )!,
      ),
    );
  }

  @override
  $WatchlistEntriesTable createAlias(String alias) {
    return $WatchlistEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertertags =
      const StringListConverter();
}

class WatchlistEntryRow extends DataClass
    implements Insertable<WatchlistEntryRow> {
  final String propertyId;
  final DateTime savedAt;

  /// `PropertyStage.name` at last acknowledgement.
  final String snapshotStage;
  final DateTime? snapshotAuctionDate;

  /// `Property.headlinePrice` at last acknowledgement.
  final int? snapshotPrice;

  /// User tags, e.g. "Drive by", "Call trustee".
  final List<String> tags;
  const WatchlistEntryRow({
    required this.propertyId,
    required this.savedAt,
    required this.snapshotStage,
    this.snapshotAuctionDate,
    this.snapshotPrice,
    required this.tags,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['property_id'] = Variable<String>(propertyId);
    map['saved_at'] = Variable<DateTime>(savedAt);
    map['snapshot_stage'] = Variable<String>(snapshotStage);
    if (!nullToAbsent || snapshotAuctionDate != null) {
      map['snapshot_auction_date'] = Variable<DateTime>(snapshotAuctionDate);
    }
    if (!nullToAbsent || snapshotPrice != null) {
      map['snapshot_price'] = Variable<int>(snapshotPrice);
    }
    {
      map['tags'] = Variable<String>(
        $WatchlistEntriesTable.$convertertags.toSql(tags),
      );
    }
    return map;
  }

  WatchlistEntriesCompanion toCompanion(bool nullToAbsent) {
    return WatchlistEntriesCompanion(
      propertyId: Value(propertyId),
      savedAt: Value(savedAt),
      snapshotStage: Value(snapshotStage),
      snapshotAuctionDate: snapshotAuctionDate == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotAuctionDate),
      snapshotPrice: snapshotPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotPrice),
      tags: Value(tags),
    );
  }

  factory WatchlistEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchlistEntryRow(
      propertyId: serializer.fromJson<String>(json['propertyId']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
      snapshotStage: serializer.fromJson<String>(json['snapshotStage']),
      snapshotAuctionDate: serializer.fromJson<DateTime?>(
        json['snapshotAuctionDate'],
      ),
      snapshotPrice: serializer.fromJson<int?>(json['snapshotPrice']),
      tags: serializer.fromJson<List<String>>(json['tags']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'propertyId': serializer.toJson<String>(propertyId),
      'savedAt': serializer.toJson<DateTime>(savedAt),
      'snapshotStage': serializer.toJson<String>(snapshotStage),
      'snapshotAuctionDate': serializer.toJson<DateTime?>(snapshotAuctionDate),
      'snapshotPrice': serializer.toJson<int?>(snapshotPrice),
      'tags': serializer.toJson<List<String>>(tags),
    };
  }

  WatchlistEntryRow copyWith({
    String? propertyId,
    DateTime? savedAt,
    String? snapshotStage,
    Value<DateTime?> snapshotAuctionDate = const Value.absent(),
    Value<int?> snapshotPrice = const Value.absent(),
    List<String>? tags,
  }) => WatchlistEntryRow(
    propertyId: propertyId ?? this.propertyId,
    savedAt: savedAt ?? this.savedAt,
    snapshotStage: snapshotStage ?? this.snapshotStage,
    snapshotAuctionDate: snapshotAuctionDate.present
        ? snapshotAuctionDate.value
        : this.snapshotAuctionDate,
    snapshotPrice: snapshotPrice.present
        ? snapshotPrice.value
        : this.snapshotPrice,
    tags: tags ?? this.tags,
  );
  WatchlistEntryRow copyWithCompanion(WatchlistEntriesCompanion data) {
    return WatchlistEntryRow(
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
      snapshotStage: data.snapshotStage.present
          ? data.snapshotStage.value
          : this.snapshotStage,
      snapshotAuctionDate: data.snapshotAuctionDate.present
          ? data.snapshotAuctionDate.value
          : this.snapshotAuctionDate,
      snapshotPrice: data.snapshotPrice.present
          ? data.snapshotPrice.value
          : this.snapshotPrice,
      tags: data.tags.present ? data.tags.value : this.tags,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistEntryRow(')
          ..write('propertyId: $propertyId, ')
          ..write('savedAt: $savedAt, ')
          ..write('snapshotStage: $snapshotStage, ')
          ..write('snapshotAuctionDate: $snapshotAuctionDate, ')
          ..write('snapshotPrice: $snapshotPrice, ')
          ..write('tags: $tags')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    propertyId,
    savedAt,
    snapshotStage,
    snapshotAuctionDate,
    snapshotPrice,
    tags,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchlistEntryRow &&
          other.propertyId == this.propertyId &&
          other.savedAt == this.savedAt &&
          other.snapshotStage == this.snapshotStage &&
          other.snapshotAuctionDate == this.snapshotAuctionDate &&
          other.snapshotPrice == this.snapshotPrice &&
          other.tags == this.tags);
}

class WatchlistEntriesCompanion extends UpdateCompanion<WatchlistEntryRow> {
  final Value<String> propertyId;
  final Value<DateTime> savedAt;
  final Value<String> snapshotStage;
  final Value<DateTime?> snapshotAuctionDate;
  final Value<int?> snapshotPrice;
  final Value<List<String>> tags;
  final Value<int> rowid;
  const WatchlistEntriesCompanion({
    this.propertyId = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.snapshotStage = const Value.absent(),
    this.snapshotAuctionDate = const Value.absent(),
    this.snapshotPrice = const Value.absent(),
    this.tags = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WatchlistEntriesCompanion.insert({
    required String propertyId,
    required DateTime savedAt,
    required String snapshotStage,
    this.snapshotAuctionDate = const Value.absent(),
    this.snapshotPrice = const Value.absent(),
    this.tags = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : propertyId = Value(propertyId),
       savedAt = Value(savedAt),
       snapshotStage = Value(snapshotStage);
  static Insertable<WatchlistEntryRow> custom({
    Expression<String>? propertyId,
    Expression<DateTime>? savedAt,
    Expression<String>? snapshotStage,
    Expression<DateTime>? snapshotAuctionDate,
    Expression<int>? snapshotPrice,
    Expression<String>? tags,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (propertyId != null) 'property_id': propertyId,
      if (savedAt != null) 'saved_at': savedAt,
      if (snapshotStage != null) 'snapshot_stage': snapshotStage,
      if (snapshotAuctionDate != null)
        'snapshot_auction_date': snapshotAuctionDate,
      if (snapshotPrice != null) 'snapshot_price': snapshotPrice,
      if (tags != null) 'tags': tags,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WatchlistEntriesCompanion copyWith({
    Value<String>? propertyId,
    Value<DateTime>? savedAt,
    Value<String>? snapshotStage,
    Value<DateTime?>? snapshotAuctionDate,
    Value<int?>? snapshotPrice,
    Value<List<String>>? tags,
    Value<int>? rowid,
  }) {
    return WatchlistEntriesCompanion(
      propertyId: propertyId ?? this.propertyId,
      savedAt: savedAt ?? this.savedAt,
      snapshotStage: snapshotStage ?? this.snapshotStage,
      snapshotAuctionDate: snapshotAuctionDate ?? this.snapshotAuctionDate,
      snapshotPrice: snapshotPrice ?? this.snapshotPrice,
      tags: tags ?? this.tags,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (snapshotStage.present) {
      map['snapshot_stage'] = Variable<String>(snapshotStage.value);
    }
    if (snapshotAuctionDate.present) {
      map['snapshot_auction_date'] = Variable<DateTime>(
        snapshotAuctionDate.value,
      );
    }
    if (snapshotPrice.present) {
      map['snapshot_price'] = Variable<int>(snapshotPrice.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(
        $WatchlistEntriesTable.$convertertags.toSql(tags.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistEntriesCompanion(')
          ..write('propertyId: $propertyId, ')
          ..write('savedAt: $savedAt, ')
          ..write('snapshotStage: $snapshotStage, ')
          ..write('snapshotAuctionDate: $snapshotAuctionDate, ')
          ..write('snapshotPrice: $snapshotPrice, ')
          ..write('tags: $tags, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyNotesTable extends PropertyNotes
    with TableInfo<$PropertyNotesTable, NoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, propertyId, body, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PropertyNotesTable createAlias(String alias) {
    return $PropertyNotesTable(attachedDatabase, alias);
  }
}

class NoteRow extends DataClass implements Insertable<NoteRow> {
  final int id;
  final String propertyId;
  final String body;
  final DateTime createdAt;
  const NoteRow({
    required this.id,
    required this.propertyId,
    required this.body,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PropertyNotesCompanion toCompanion(bool nullToAbsent) {
    return PropertyNotesCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      body: Value(body),
      createdAt: Value(createdAt),
    );
  }

  factory NoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteRow(
      id: serializer.fromJson<int>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  NoteRow copyWith({
    int? id,
    String? propertyId,
    String? body,
    DateTime? createdAt,
  }) => NoteRow(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
  );
  NoteRow copyWithCompanion(PropertyNotesCompanion data) {
    return NoteRow(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteRow(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, propertyId, body, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteRow &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.body == this.body &&
          other.createdAt == this.createdAt);
}

class PropertyNotesCompanion extends UpdateCompanion<NoteRow> {
  final Value<int> id;
  final Value<String> propertyId;
  final Value<String> body;
  final Value<DateTime> createdAt;
  const PropertyNotesCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PropertyNotesCompanion.insert({
    this.id = const Value.absent(),
    required String propertyId,
    required String body,
    required DateTime createdAt,
  }) : propertyId = Value(propertyId),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<NoteRow> custom({
    Expression<int>? id,
    Expression<String>? propertyId,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PropertyNotesCompanion copyWith({
    Value<int>? id,
    Value<String>? propertyId,
    Value<String>? body,
    Value<DateTime>? createdAt,
  }) {
    return PropertyNotesCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyNotesCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SavedSearchesTable extends SavedSearches
    with TableInfo<$SavedSearchesTable, SavedSearchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedSearchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  @override
  late final GeneratedColumnWithTypeConverter<PropertyFilter, String> filter =
      GeneratedColumn<String>(
        'filter',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PropertyFilter>($SavedSearchesTable.$converterfilter);
  static const VerificationMeta _centerLatMeta = const VerificationMeta(
    'centerLat',
  );
  @override
  late final GeneratedColumn<double> centerLat = GeneratedColumn<double>(
    'center_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _centerLngMeta = const VerificationMeta(
    'centerLng',
  );
  @override
  late final GeneratedColumn<double> centerLng = GeneratedColumn<double>(
    'center_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _radiusMilesMeta = const VerificationMeta(
    'radiusMiles',
  );
  @override
  late final GeneratedColumn<double> radiusMiles = GeneratedColumn<double>(
    'radius_miles',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alertsEnabledMeta = const VerificationMeta(
    'alertsEnabled',
  );
  @override
  late final GeneratedColumn<bool> alertsEnabled = GeneratedColumn<bool>(
    'alerts_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerts_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCheckedAtMeta = const VerificationMeta(
    'lastCheckedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCheckedAt =
      GeneratedColumn<DateTime>(
        'last_checked_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> knownIds =
      GeneratedColumn<String>(
        'known_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($SavedSearchesTable.$converterknownIds);
  static const VerificationMeta _unseenCountMeta = const VerificationMeta(
    'unseenCount',
  );
  @override
  late final GeneratedColumn<int> unseenCount = GeneratedColumn<int>(
    'unseen_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    filter,
    centerLat,
    centerLng,
    radiusMiles,
    alertsEnabled,
    createdAt,
    lastCheckedAt,
    knownIds,
    unseenCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_searches';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedSearchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('center_lat')) {
      context.handle(
        _centerLatMeta,
        centerLat.isAcceptableOrUnknown(data['center_lat']!, _centerLatMeta),
      );
    }
    if (data.containsKey('center_lng')) {
      context.handle(
        _centerLngMeta,
        centerLng.isAcceptableOrUnknown(data['center_lng']!, _centerLngMeta),
      );
    }
    if (data.containsKey('radius_miles')) {
      context.handle(
        _radiusMilesMeta,
        radiusMiles.isAcceptableOrUnknown(
          data['radius_miles']!,
          _radiusMilesMeta,
        ),
      );
    }
    if (data.containsKey('alerts_enabled')) {
      context.handle(
        _alertsEnabledMeta,
        alertsEnabled.isAcceptableOrUnknown(
          data['alerts_enabled']!,
          _alertsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_checked_at')) {
      context.handle(
        _lastCheckedAtMeta,
        lastCheckedAt.isAcceptableOrUnknown(
          data['last_checked_at']!,
          _lastCheckedAtMeta,
        ),
      );
    }
    if (data.containsKey('unseen_count')) {
      context.handle(
        _unseenCountMeta,
        unseenCount.isAcceptableOrUnknown(
          data['unseen_count']!,
          _unseenCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedSearchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedSearchRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      filter: $SavedSearchesTable.$converterfilter.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}filter'],
        )!,
      ),
      centerLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}center_lat'],
      ),
      centerLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}center_lng'],
      ),
      radiusMiles: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}radius_miles'],
      ),
      alertsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerts_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastCheckedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_checked_at'],
      ),
      knownIds: $SavedSearchesTable.$converterknownIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}known_ids'],
        )!,
      ),
      unseenCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unseen_count'],
      )!,
    );
  }

  @override
  $SavedSearchesTable createAlias(String alias) {
    return $SavedSearchesTable(attachedDatabase, alias);
  }

  static TypeConverter<PropertyFilter, String> $converterfilter =
      const PropertyFilterConverter();
  static TypeConverter<List<String>, String> $converterknownIds =
      const StringListConverter();
}

class SavedSearchRow extends DataClass implements Insertable<SavedSearchRow> {
  final int id;
  final String name;

  /// Full filter including the free-text query (city, ZIP...).
  final PropertyFilter filter;

  /// Optional circular map area. All three are set together or all null.
  final double? centerLat;
  final double? centerLng;
  final double? radiusMiles;
  final bool alertsEnabled;
  final DateTime createdAt;
  final DateTime? lastCheckedAt;

  /// Property ids already seen for this search; anything new triggers an
  /// alert.
  final List<String> knownIds;

  /// Count of matches found since the user last opened this search.
  final int unseenCount;
  const SavedSearchRow({
    required this.id,
    required this.name,
    required this.filter,
    this.centerLat,
    this.centerLng,
    this.radiusMiles,
    required this.alertsEnabled,
    required this.createdAt,
    this.lastCheckedAt,
    required this.knownIds,
    required this.unseenCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['filter'] = Variable<String>(
        $SavedSearchesTable.$converterfilter.toSql(filter),
      );
    }
    if (!nullToAbsent || centerLat != null) {
      map['center_lat'] = Variable<double>(centerLat);
    }
    if (!nullToAbsent || centerLng != null) {
      map['center_lng'] = Variable<double>(centerLng);
    }
    if (!nullToAbsent || radiusMiles != null) {
      map['radius_miles'] = Variable<double>(radiusMiles);
    }
    map['alerts_enabled'] = Variable<bool>(alertsEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastCheckedAt != null) {
      map['last_checked_at'] = Variable<DateTime>(lastCheckedAt);
    }
    {
      map['known_ids'] = Variable<String>(
        $SavedSearchesTable.$converterknownIds.toSql(knownIds),
      );
    }
    map['unseen_count'] = Variable<int>(unseenCount);
    return map;
  }

  SavedSearchesCompanion toCompanion(bool nullToAbsent) {
    return SavedSearchesCompanion(
      id: Value(id),
      name: Value(name),
      filter: Value(filter),
      centerLat: centerLat == null && nullToAbsent
          ? const Value.absent()
          : Value(centerLat),
      centerLng: centerLng == null && nullToAbsent
          ? const Value.absent()
          : Value(centerLng),
      radiusMiles: radiusMiles == null && nullToAbsent
          ? const Value.absent()
          : Value(radiusMiles),
      alertsEnabled: Value(alertsEnabled),
      createdAt: Value(createdAt),
      lastCheckedAt: lastCheckedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckedAt),
      knownIds: Value(knownIds),
      unseenCount: Value(unseenCount),
    );
  }

  factory SavedSearchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedSearchRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      filter: serializer.fromJson<PropertyFilter>(json['filter']),
      centerLat: serializer.fromJson<double?>(json['centerLat']),
      centerLng: serializer.fromJson<double?>(json['centerLng']),
      radiusMiles: serializer.fromJson<double?>(json['radiusMiles']),
      alertsEnabled: serializer.fromJson<bool>(json['alertsEnabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastCheckedAt: serializer.fromJson<DateTime?>(json['lastCheckedAt']),
      knownIds: serializer.fromJson<List<String>>(json['knownIds']),
      unseenCount: serializer.fromJson<int>(json['unseenCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'filter': serializer.toJson<PropertyFilter>(filter),
      'centerLat': serializer.toJson<double?>(centerLat),
      'centerLng': serializer.toJson<double?>(centerLng),
      'radiusMiles': serializer.toJson<double?>(radiusMiles),
      'alertsEnabled': serializer.toJson<bool>(alertsEnabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastCheckedAt': serializer.toJson<DateTime?>(lastCheckedAt),
      'knownIds': serializer.toJson<List<String>>(knownIds),
      'unseenCount': serializer.toJson<int>(unseenCount),
    };
  }

  SavedSearchRow copyWith({
    int? id,
    String? name,
    PropertyFilter? filter,
    Value<double?> centerLat = const Value.absent(),
    Value<double?> centerLng = const Value.absent(),
    Value<double?> radiusMiles = const Value.absent(),
    bool? alertsEnabled,
    DateTime? createdAt,
    Value<DateTime?> lastCheckedAt = const Value.absent(),
    List<String>? knownIds,
    int? unseenCount,
  }) => SavedSearchRow(
    id: id ?? this.id,
    name: name ?? this.name,
    filter: filter ?? this.filter,
    centerLat: centerLat.present ? centerLat.value : this.centerLat,
    centerLng: centerLng.present ? centerLng.value : this.centerLng,
    radiusMiles: radiusMiles.present ? radiusMiles.value : this.radiusMiles,
    alertsEnabled: alertsEnabled ?? this.alertsEnabled,
    createdAt: createdAt ?? this.createdAt,
    lastCheckedAt: lastCheckedAt.present
        ? lastCheckedAt.value
        : this.lastCheckedAt,
    knownIds: knownIds ?? this.knownIds,
    unseenCount: unseenCount ?? this.unseenCount,
  );
  SavedSearchRow copyWithCompanion(SavedSearchesCompanion data) {
    return SavedSearchRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      filter: data.filter.present ? data.filter.value : this.filter,
      centerLat: data.centerLat.present ? data.centerLat.value : this.centerLat,
      centerLng: data.centerLng.present ? data.centerLng.value : this.centerLng,
      radiusMiles: data.radiusMiles.present
          ? data.radiusMiles.value
          : this.radiusMiles,
      alertsEnabled: data.alertsEnabled.present
          ? data.alertsEnabled.value
          : this.alertsEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastCheckedAt: data.lastCheckedAt.present
          ? data.lastCheckedAt.value
          : this.lastCheckedAt,
      knownIds: data.knownIds.present ? data.knownIds.value : this.knownIds,
      unseenCount: data.unseenCount.present
          ? data.unseenCount.value
          : this.unseenCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedSearchRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('filter: $filter, ')
          ..write('centerLat: $centerLat, ')
          ..write('centerLng: $centerLng, ')
          ..write('radiusMiles: $radiusMiles, ')
          ..write('alertsEnabled: $alertsEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('knownIds: $knownIds, ')
          ..write('unseenCount: $unseenCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    filter,
    centerLat,
    centerLng,
    radiusMiles,
    alertsEnabled,
    createdAt,
    lastCheckedAt,
    knownIds,
    unseenCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedSearchRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.filter == this.filter &&
          other.centerLat == this.centerLat &&
          other.centerLng == this.centerLng &&
          other.radiusMiles == this.radiusMiles &&
          other.alertsEnabled == this.alertsEnabled &&
          other.createdAt == this.createdAt &&
          other.lastCheckedAt == this.lastCheckedAt &&
          other.knownIds == this.knownIds &&
          other.unseenCount == this.unseenCount);
}

class SavedSearchesCompanion extends UpdateCompanion<SavedSearchRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<PropertyFilter> filter;
  final Value<double?> centerLat;
  final Value<double?> centerLng;
  final Value<double?> radiusMiles;
  final Value<bool> alertsEnabled;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lastCheckedAt;
  final Value<List<String>> knownIds;
  final Value<int> unseenCount;
  const SavedSearchesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.filter = const Value.absent(),
    this.centerLat = const Value.absent(),
    this.centerLng = const Value.absent(),
    this.radiusMiles = const Value.absent(),
    this.alertsEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.knownIds = const Value.absent(),
    this.unseenCount = const Value.absent(),
  });
  SavedSearchesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required PropertyFilter filter,
    this.centerLat = const Value.absent(),
    this.centerLng = const Value.absent(),
    this.radiusMiles = const Value.absent(),
    this.alertsEnabled = const Value.absent(),
    required DateTime createdAt,
    this.lastCheckedAt = const Value.absent(),
    this.knownIds = const Value.absent(),
    this.unseenCount = const Value.absent(),
  }) : name = Value(name),
       filter = Value(filter),
       createdAt = Value(createdAt);
  static Insertable<SavedSearchRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? filter,
    Expression<double>? centerLat,
    Expression<double>? centerLng,
    Expression<double>? radiusMiles,
    Expression<bool>? alertsEnabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastCheckedAt,
    Expression<String>? knownIds,
    Expression<int>? unseenCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (filter != null) 'filter': filter,
      if (centerLat != null) 'center_lat': centerLat,
      if (centerLng != null) 'center_lng': centerLng,
      if (radiusMiles != null) 'radius_miles': radiusMiles,
      if (alertsEnabled != null) 'alerts_enabled': alertsEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (lastCheckedAt != null) 'last_checked_at': lastCheckedAt,
      if (knownIds != null) 'known_ids': knownIds,
      if (unseenCount != null) 'unseen_count': unseenCount,
    });
  }

  SavedSearchesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<PropertyFilter>? filter,
    Value<double?>? centerLat,
    Value<double?>? centerLng,
    Value<double?>? radiusMiles,
    Value<bool>? alertsEnabled,
    Value<DateTime>? createdAt,
    Value<DateTime?>? lastCheckedAt,
    Value<List<String>>? knownIds,
    Value<int>? unseenCount,
  }) {
    return SavedSearchesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      filter: filter ?? this.filter,
      centerLat: centerLat ?? this.centerLat,
      centerLng: centerLng ?? this.centerLng,
      radiusMiles: radiusMiles ?? this.radiusMiles,
      alertsEnabled: alertsEnabled ?? this.alertsEnabled,
      createdAt: createdAt ?? this.createdAt,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
      knownIds: knownIds ?? this.knownIds,
      unseenCount: unseenCount ?? this.unseenCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (filter.present) {
      map['filter'] = Variable<String>(
        $SavedSearchesTable.$converterfilter.toSql(filter.value),
      );
    }
    if (centerLat.present) {
      map['center_lat'] = Variable<double>(centerLat.value);
    }
    if (centerLng.present) {
      map['center_lng'] = Variable<double>(centerLng.value);
    }
    if (radiusMiles.present) {
      map['radius_miles'] = Variable<double>(radiusMiles.value);
    }
    if (alertsEnabled.present) {
      map['alerts_enabled'] = Variable<bool>(alertsEnabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastCheckedAt.present) {
      map['last_checked_at'] = Variable<DateTime>(lastCheckedAt.value);
    }
    if (knownIds.present) {
      map['known_ids'] = Variable<String>(
        $SavedSearchesTable.$converterknownIds.toSql(knownIds.value),
      );
    }
    if (unseenCount.present) {
      map['unseen_count'] = Variable<int>(unseenCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedSearchesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('filter: $filter, ')
          ..write('centerLat: $centerLat, ')
          ..write('centerLng: $centerLng, ')
          ..write('radiusMiles: $radiusMiles, ')
          ..write('alertsEnabled: $alertsEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('knownIds: $knownIds, ')
          ..write('unseenCount: $unseenCount')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WatchlistEntriesTable watchlistEntries = $WatchlistEntriesTable(
    this,
  );
  late final $PropertyNotesTable propertyNotes = $PropertyNotesTable(this);
  late final $SavedSearchesTable savedSearches = $SavedSearchesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    watchlistEntries,
    propertyNotes,
    savedSearches,
  ];
}

typedef $$WatchlistEntriesTableCreateCompanionBuilder =
    WatchlistEntriesCompanion Function({
      required String propertyId,
      required DateTime savedAt,
      required String snapshotStage,
      Value<DateTime?> snapshotAuctionDate,
      Value<int?> snapshotPrice,
      Value<List<String>> tags,
      Value<int> rowid,
    });
typedef $$WatchlistEntriesTableUpdateCompanionBuilder =
    WatchlistEntriesCompanion Function({
      Value<String> propertyId,
      Value<DateTime> savedAt,
      Value<String> snapshotStage,
      Value<DateTime?> snapshotAuctionDate,
      Value<int?> snapshotPrice,
      Value<List<String>> tags,
      Value<int> rowid,
    });

class $$WatchlistEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistEntriesTable> {
  $$WatchlistEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotStage => $composableBuilder(
    column: $table.snapshotStage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snapshotAuctionDate => $composableBuilder(
    column: $table.snapshotAuctionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snapshotPrice => $composableBuilder(
    column: $table.snapshotPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get tags =>
      $composableBuilder(
        column: $table.tags,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$WatchlistEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistEntriesTable> {
  $$WatchlistEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotStage => $composableBuilder(
    column: $table.snapshotStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snapshotAuctionDate => $composableBuilder(
    column: $table.snapshotAuctionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snapshotPrice => $composableBuilder(
    column: $table.snapshotPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WatchlistEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistEntriesTable> {
  $$WatchlistEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);

  GeneratedColumn<String> get snapshotStage => $composableBuilder(
    column: $table.snapshotStage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get snapshotAuctionDate => $composableBuilder(
    column: $table.snapshotAuctionDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get snapshotPrice => $composableBuilder(
    column: $table.snapshotPrice,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);
}

class $$WatchlistEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchlistEntriesTable,
          WatchlistEntryRow,
          $$WatchlistEntriesTableFilterComposer,
          $$WatchlistEntriesTableOrderingComposer,
          $$WatchlistEntriesTableAnnotationComposer,
          $$WatchlistEntriesTableCreateCompanionBuilder,
          $$WatchlistEntriesTableUpdateCompanionBuilder,
          (
            WatchlistEntryRow,
            BaseReferences<
              _$AppDatabase,
              $WatchlistEntriesTable,
              WatchlistEntryRow
            >,
          ),
          WatchlistEntryRow,
          PrefetchHooks Function()
        > {
  $$WatchlistEntriesTableTableManager(
    _$AppDatabase db,
    $WatchlistEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> propertyId = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<String> snapshotStage = const Value.absent(),
                Value<DateTime?> snapshotAuctionDate = const Value.absent(),
                Value<int?> snapshotPrice = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WatchlistEntriesCompanion(
                propertyId: propertyId,
                savedAt: savedAt,
                snapshotStage: snapshotStage,
                snapshotAuctionDate: snapshotAuctionDate,
                snapshotPrice: snapshotPrice,
                tags: tags,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String propertyId,
                required DateTime savedAt,
                required String snapshotStage,
                Value<DateTime?> snapshotAuctionDate = const Value.absent(),
                Value<int?> snapshotPrice = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WatchlistEntriesCompanion.insert(
                propertyId: propertyId,
                savedAt: savedAt,
                snapshotStage: snapshotStage,
                snapshotAuctionDate: snapshotAuctionDate,
                snapshotPrice: snapshotPrice,
                tags: tags,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WatchlistEntriesTable, WatchlistEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WatchlistEntriesTable,
                    WatchlistEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WatchlistEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchlistEntriesTable,
      WatchlistEntryRow,
      $$WatchlistEntriesTableFilterComposer,
      $$WatchlistEntriesTableOrderingComposer,
      $$WatchlistEntriesTableAnnotationComposer,
      $$WatchlistEntriesTableCreateCompanionBuilder,
      $$WatchlistEntriesTableUpdateCompanionBuilder,
      (
        WatchlistEntryRow,
        BaseReferences<
          _$AppDatabase,
          $WatchlistEntriesTable,
          WatchlistEntryRow
        >,
      ),
      WatchlistEntryRow,
      PrefetchHooks Function()
    >;
typedef $$PropertyNotesTableCreateCompanionBuilder =
    PropertyNotesCompanion Function({
      Value<int> id,
      required String propertyId,
      required String body,
      required DateTime createdAt,
    });
typedef $$PropertyNotesTableUpdateCompanionBuilder =
    PropertyNotesCompanion Function({
      Value<int> id,
      Value<String> propertyId,
      Value<String> body,
      Value<DateTime> createdAt,
    });

class $$PropertyNotesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PropertyNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PropertyNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PropertyNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyNotesTable,
          NoteRow,
          $$PropertyNotesTableFilterComposer,
          $$PropertyNotesTableOrderingComposer,
          $$PropertyNotesTableAnnotationComposer,
          $$PropertyNotesTableCreateCompanionBuilder,
          $$PropertyNotesTableUpdateCompanionBuilder,
          (
            NoteRow,
            BaseReferences<_$AppDatabase, $PropertyNotesTable, NoteRow>,
          ),
          NoteRow,
          PrefetchHooks Function()
        > {
  $$PropertyNotesTableTableManager(_$AppDatabase db, $PropertyNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PropertyNotesCompanion(
                id: id,
                propertyId: propertyId,
                body: body,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String propertyId,
                required String body,
                required DateTime createdAt,
              }) => PropertyNotesCompanion.insert(
                id: id,
                propertyId: propertyId,
                body: body,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyNotesTable, NoteRow>(table),
                  BaseReferences<_$AppDatabase, $PropertyNotesTable, NoteRow>(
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

typedef $$PropertyNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyNotesTable,
      NoteRow,
      $$PropertyNotesTableFilterComposer,
      $$PropertyNotesTableOrderingComposer,
      $$PropertyNotesTableAnnotationComposer,
      $$PropertyNotesTableCreateCompanionBuilder,
      $$PropertyNotesTableUpdateCompanionBuilder,
      (NoteRow, BaseReferences<_$AppDatabase, $PropertyNotesTable, NoteRow>),
      NoteRow,
      PrefetchHooks Function()
    >;
typedef $$SavedSearchesTableCreateCompanionBuilder =
    SavedSearchesCompanion Function({
      Value<int> id,
      required String name,
      required PropertyFilter filter,
      Value<double?> centerLat,
      Value<double?> centerLng,
      Value<double?> radiusMiles,
      Value<bool> alertsEnabled,
      required DateTime createdAt,
      Value<DateTime?> lastCheckedAt,
      Value<List<String>> knownIds,
      Value<int> unseenCount,
    });
typedef $$SavedSearchesTableUpdateCompanionBuilder =
    SavedSearchesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<PropertyFilter> filter,
      Value<double?> centerLat,
      Value<double?> centerLng,
      Value<double?> radiusMiles,
      Value<bool> alertsEnabled,
      Value<DateTime> createdAt,
      Value<DateTime?> lastCheckedAt,
      Value<List<String>> knownIds,
      Value<int> unseenCount,
    });

class $$SavedSearchesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedSearchesTable> {
  $$SavedSearchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PropertyFilter, PropertyFilter, String>
  get filter => $composableBuilder(
    column: $table.filter,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get centerLat => $composableBuilder(
    column: $table.centerLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get centerLng => $composableBuilder(
    column: $table.centerLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get radiusMiles => $composableBuilder(
    column: $table.radiusMiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get knownIds => $composableBuilder(
    column: $table.knownIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get unseenCount => $composableBuilder(
    column: $table.unseenCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedSearchesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedSearchesTable> {
  $$SavedSearchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filter => $composableBuilder(
    column: $table.filter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get centerLat => $composableBuilder(
    column: $table.centerLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get centerLng => $composableBuilder(
    column: $table.centerLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get radiusMiles => $composableBuilder(
    column: $table.radiusMiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get knownIds => $composableBuilder(
    column: $table.knownIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unseenCount => $composableBuilder(
    column: $table.unseenCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedSearchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedSearchesTable> {
  $$SavedSearchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PropertyFilter, String> get filter =>
      $composableBuilder(column: $table.filter, builder: (column) => column);

  GeneratedColumn<double> get centerLat =>
      $composableBuilder(column: $table.centerLat, builder: (column) => column);

  GeneratedColumn<double> get centerLng =>
      $composableBuilder(column: $table.centerLng, builder: (column) => column);

  GeneratedColumn<double> get radiusMiles => $composableBuilder(
    column: $table.radiusMiles,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get knownIds =>
      $composableBuilder(column: $table.knownIds, builder: (column) => column);

  GeneratedColumn<int> get unseenCount => $composableBuilder(
    column: $table.unseenCount,
    builder: (column) => column,
  );
}

class $$SavedSearchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedSearchesTable,
          SavedSearchRow,
          $$SavedSearchesTableFilterComposer,
          $$SavedSearchesTableOrderingComposer,
          $$SavedSearchesTableAnnotationComposer,
          $$SavedSearchesTableCreateCompanionBuilder,
          $$SavedSearchesTableUpdateCompanionBuilder,
          (
            SavedSearchRow,
            BaseReferences<_$AppDatabase, $SavedSearchesTable, SavedSearchRow>,
          ),
          SavedSearchRow,
          PrefetchHooks Function()
        > {
  $$SavedSearchesTableTableManager(_$AppDatabase db, $SavedSearchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedSearchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedSearchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedSearchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<PropertyFilter> filter = const Value.absent(),
                Value<double?> centerLat = const Value.absent(),
                Value<double?> centerLng = const Value.absent(),
                Value<double?> radiusMiles = const Value.absent(),
                Value<bool> alertsEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lastCheckedAt = const Value.absent(),
                Value<List<String>> knownIds = const Value.absent(),
                Value<int> unseenCount = const Value.absent(),
              }) => SavedSearchesCompanion(
                id: id,
                name: name,
                filter: filter,
                centerLat: centerLat,
                centerLng: centerLng,
                radiusMiles: radiusMiles,
                alertsEnabled: alertsEnabled,
                createdAt: createdAt,
                lastCheckedAt: lastCheckedAt,
                knownIds: knownIds,
                unseenCount: unseenCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required PropertyFilter filter,
                Value<double?> centerLat = const Value.absent(),
                Value<double?> centerLng = const Value.absent(),
                Value<double?> radiusMiles = const Value.absent(),
                Value<bool> alertsEnabled = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> lastCheckedAt = const Value.absent(),
                Value<List<String>> knownIds = const Value.absent(),
                Value<int> unseenCount = const Value.absent(),
              }) => SavedSearchesCompanion.insert(
                id: id,
                name: name,
                filter: filter,
                centerLat: centerLat,
                centerLng: centerLng,
                radiusMiles: radiusMiles,
                alertsEnabled: alertsEnabled,
                createdAt: createdAt,
                lastCheckedAt: lastCheckedAt,
                knownIds: knownIds,
                unseenCount: unseenCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedSearchesTable, SavedSearchRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SavedSearchesTable,
                    SavedSearchRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedSearchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedSearchesTable,
      SavedSearchRow,
      $$SavedSearchesTableFilterComposer,
      $$SavedSearchesTableOrderingComposer,
      $$SavedSearchesTableAnnotationComposer,
      $$SavedSearchesTableCreateCompanionBuilder,
      $$SavedSearchesTableUpdateCompanionBuilder,
      (
        SavedSearchRow,
        BaseReferences<_$AppDatabase, $SavedSearchesTable, SavedSearchRow>,
      ),
      SavedSearchRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WatchlistEntriesTableTableManager get watchlistEntries =>
      $$WatchlistEntriesTableTableManager(_db, _db.watchlistEntries);
  $$PropertyNotesTableTableManager get propertyNotes =>
      $$PropertyNotesTableTableManager(_db, _db.propertyNotes);
  $$SavedSearchesTableTableManager get savedSearches =>
      $$SavedSearchesTableTableManager(_db, _db.savedSearches);
}
