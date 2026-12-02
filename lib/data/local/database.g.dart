// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AttributionsTable extends Attributions
    with TableInfo<$AttributionsTable, Attribution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttributionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseCodeMeta = const VerificationMeta(
    'licenseCode',
  );
  @override
  late final GeneratedColumn<String> licenseCode = GeneratedColumn<String>(
    'license_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseUrlMeta = const VerificationMeta(
    'licenseUrl',
  );
  @override
  late final GeneratedColumn<String> licenseUrl = GeneratedColumn<String>(
    'license_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retrievedAtMeta = const VerificationMeta(
    'retrievedAt',
  );
  @override
  late final GeneratedColumn<DateTime> retrievedAt = GeneratedColumn<DateTime>(
    'retrieved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionTextMeta = const VerificationMeta(
    'attributionText',
  );
  @override
  late final GeneratedColumn<String> attributionText = GeneratedColumn<String>(
    'attribution_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modificationsMeta = const VerificationMeta(
    'modifications',
  );
  @override
  late final GeneratedColumn<String> modifications = GeneratedColumn<String>(
    'modifications',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _approvalStatusMeta = const VerificationMeta(
    'approvalStatus',
  );
  @override
  late final GeneratedColumn<String> approvalStatus = GeneratedColumn<String>(
    'approval_status',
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceName,
    sourceUrl,
    author,
    licenseCode,
    licenseUrl,
    retrievedAt,
    attributionText,
    modifications,
    approvalStatus,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attributions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attribution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('license_code')) {
      context.handle(
        _licenseCodeMeta,
        licenseCode.isAcceptableOrUnknown(
          data['license_code']!,
          _licenseCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licenseCodeMeta);
    }
    if (data.containsKey('license_url')) {
      context.handle(
        _licenseUrlMeta,
        licenseUrl.isAcceptableOrUnknown(data['license_url']!, _licenseUrlMeta),
      );
    }
    if (data.containsKey('retrieved_at')) {
      context.handle(
        _retrievedAtMeta,
        retrievedAt.isAcceptableOrUnknown(
          data['retrieved_at']!,
          _retrievedAtMeta,
        ),
      );
    }
    if (data.containsKey('attribution_text')) {
      context.handle(
        _attributionTextMeta,
        attributionText.isAcceptableOrUnknown(
          data['attribution_text']!,
          _attributionTextMeta,
        ),
      );
    }
    if (data.containsKey('modifications')) {
      context.handle(
        _modificationsMeta,
        modifications.isAcceptableOrUnknown(
          data['modifications']!,
          _modificationsMeta,
        ),
      );
    }
    if (data.containsKey('approval_status')) {
      context.handle(
        _approvalStatusMeta,
        approvalStatus.isAcceptableOrUnknown(
          data['approval_status']!,
          _approvalStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_approvalStatusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Attribution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attribution(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      licenseCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_code'],
      )!,
      licenseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_url'],
      ),
      retrievedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}retrieved_at'],
      ),
      attributionText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_text'],
      ),
      modifications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modifications'],
      ),
      approvalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approval_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $AttributionsTable createAlias(String alias) {
    return $AttributionsTable(attachedDatabase, alias);
  }
}

class Attribution extends DataClass implements Insertable<Attribution> {
  final String id;
  final String sourceName;
  final String? sourceUrl;
  final String? author;
  final String licenseCode;
  final String? licenseUrl;
  final DateTime? retrievedAt;
  final String? attributionText;
  final String? modifications;
  final String approvalStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Attribution({
    required this.id,
    required this.sourceName,
    this.sourceUrl,
    this.author,
    required this.licenseCode,
    this.licenseUrl,
    this.retrievedAt,
    this.attributionText,
    this.modifications,
    required this.approvalStatus,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_name'] = Variable<String>(sourceName);
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    map['license_code'] = Variable<String>(licenseCode);
    if (!nullToAbsent || licenseUrl != null) {
      map['license_url'] = Variable<String>(licenseUrl);
    }
    if (!nullToAbsent || retrievedAt != null) {
      map['retrieved_at'] = Variable<DateTime>(retrievedAt);
    }
    if (!nullToAbsent || attributionText != null) {
      map['attribution_text'] = Variable<String>(attributionText);
    }
    if (!nullToAbsent || modifications != null) {
      map['modifications'] = Variable<String>(modifications);
    }
    map['approval_status'] = Variable<String>(approvalStatus);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  AttributionsCompanion toCompanion(bool nullToAbsent) {
    return AttributionsCompanion(
      id: Value(id),
      sourceName: Value(sourceName),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      licenseCode: Value(licenseCode),
      licenseUrl: licenseUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseUrl),
      retrievedAt: retrievedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(retrievedAt),
      attributionText: attributionText == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionText),
      modifications: modifications == null && nullToAbsent
          ? const Value.absent()
          : Value(modifications),
      approvalStatus: Value(approvalStatus),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Attribution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attribution(
      id: serializer.fromJson<String>(json['id']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      author: serializer.fromJson<String?>(json['author']),
      licenseCode: serializer.fromJson<String>(json['licenseCode']),
      licenseUrl: serializer.fromJson<String?>(json['licenseUrl']),
      retrievedAt: serializer.fromJson<DateTime?>(json['retrievedAt']),
      attributionText: serializer.fromJson<String?>(json['attributionText']),
      modifications: serializer.fromJson<String?>(json['modifications']),
      approvalStatus: serializer.fromJson<String>(json['approvalStatus']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceName': serializer.toJson<String>(sourceName),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'author': serializer.toJson<String?>(author),
      'licenseCode': serializer.toJson<String>(licenseCode),
      'licenseUrl': serializer.toJson<String?>(licenseUrl),
      'retrievedAt': serializer.toJson<DateTime?>(retrievedAt),
      'attributionText': serializer.toJson<String?>(attributionText),
      'modifications': serializer.toJson<String?>(modifications),
      'approvalStatus': serializer.toJson<String>(approvalStatus),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Attribution copyWith({
    String? id,
    String? sourceName,
    Value<String?> sourceUrl = const Value.absent(),
    Value<String?> author = const Value.absent(),
    String? licenseCode,
    Value<String?> licenseUrl = const Value.absent(),
    Value<DateTime?> retrievedAt = const Value.absent(),
    Value<String?> attributionText = const Value.absent(),
    Value<String?> modifications = const Value.absent(),
    String? approvalStatus,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Attribution(
    id: id ?? this.id,
    sourceName: sourceName ?? this.sourceName,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    author: author.present ? author.value : this.author,
    licenseCode: licenseCode ?? this.licenseCode,
    licenseUrl: licenseUrl.present ? licenseUrl.value : this.licenseUrl,
    retrievedAt: retrievedAt.present ? retrievedAt.value : this.retrievedAt,
    attributionText: attributionText.present
        ? attributionText.value
        : this.attributionText,
    modifications: modifications.present
        ? modifications.value
        : this.modifications,
    approvalStatus: approvalStatus ?? this.approvalStatus,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Attribution copyWithCompanion(AttributionsCompanion data) {
    return Attribution(
      id: data.id.present ? data.id.value : this.id,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      author: data.author.present ? data.author.value : this.author,
      licenseCode: data.licenseCode.present
          ? data.licenseCode.value
          : this.licenseCode,
      licenseUrl: data.licenseUrl.present
          ? data.licenseUrl.value
          : this.licenseUrl,
      retrievedAt: data.retrievedAt.present
          ? data.retrievedAt.value
          : this.retrievedAt,
      attributionText: data.attributionText.present
          ? data.attributionText.value
          : this.attributionText,
      modifications: data.modifications.present
          ? data.modifications.value
          : this.modifications,
      approvalStatus: data.approvalStatus.present
          ? data.approvalStatus.value
          : this.approvalStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attribution(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('author: $author, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('retrievedAt: $retrievedAt, ')
          ..write('attributionText: $attributionText, ')
          ..write('modifications: $modifications, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceName,
    sourceUrl,
    author,
    licenseCode,
    licenseUrl,
    retrievedAt,
    attributionText,
    modifications,
    approvalStatus,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attribution &&
          other.id == this.id &&
          other.sourceName == this.sourceName &&
          other.sourceUrl == this.sourceUrl &&
          other.author == this.author &&
          other.licenseCode == this.licenseCode &&
          other.licenseUrl == this.licenseUrl &&
          other.retrievedAt == this.retrievedAt &&
          other.attributionText == this.attributionText &&
          other.modifications == this.modifications &&
          other.approvalStatus == this.approvalStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class AttributionsCompanion extends UpdateCompanion<Attribution> {
  final Value<String> id;
  final Value<String> sourceName;
  final Value<String?> sourceUrl;
  final Value<String?> author;
  final Value<String> licenseCode;
  final Value<String?> licenseUrl;
  final Value<DateTime?> retrievedAt;
  final Value<String?> attributionText;
  final Value<String?> modifications;
  final Value<String> approvalStatus;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const AttributionsCompanion({
    this.id = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.author = const Value.absent(),
    this.licenseCode = const Value.absent(),
    this.licenseUrl = const Value.absent(),
    this.retrievedAt = const Value.absent(),
    this.attributionText = const Value.absent(),
    this.modifications = const Value.absent(),
    this.approvalStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttributionsCompanion.insert({
    required String id,
    required String sourceName,
    this.sourceUrl = const Value.absent(),
    this.author = const Value.absent(),
    required String licenseCode,
    this.licenseUrl = const Value.absent(),
    this.retrievedAt = const Value.absent(),
    this.attributionText = const Value.absent(),
    this.modifications = const Value.absent(),
    required String approvalStatus,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceName = Value(sourceName),
       licenseCode = Value(licenseCode),
       approvalStatus = Value(approvalStatus),
       contentVersion = Value(contentVersion);
  static Insertable<Attribution> custom({
    Expression<String>? id,
    Expression<String>? sourceName,
    Expression<String>? sourceUrl,
    Expression<String>? author,
    Expression<String>? licenseCode,
    Expression<String>? licenseUrl,
    Expression<DateTime>? retrievedAt,
    Expression<String>? attributionText,
    Expression<String>? modifications,
    Expression<String>? approvalStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceName != null) 'source_name': sourceName,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (author != null) 'author': author,
      if (licenseCode != null) 'license_code': licenseCode,
      if (licenseUrl != null) 'license_url': licenseUrl,
      if (retrievedAt != null) 'retrieved_at': retrievedAt,
      if (attributionText != null) 'attribution_text': attributionText,
      if (modifications != null) 'modifications': modifications,
      if (approvalStatus != null) 'approval_status': approvalStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttributionsCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceName,
    Value<String?>? sourceUrl,
    Value<String?>? author,
    Value<String>? licenseCode,
    Value<String?>? licenseUrl,
    Value<DateTime?>? retrievedAt,
    Value<String?>? attributionText,
    Value<String?>? modifications,
    Value<String>? approvalStatus,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return AttributionsCompanion(
      id: id ?? this.id,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      author: author ?? this.author,
      licenseCode: licenseCode ?? this.licenseCode,
      licenseUrl: licenseUrl ?? this.licenseUrl,
      retrievedAt: retrievedAt ?? this.retrievedAt,
      attributionText: attributionText ?? this.attributionText,
      modifications: modifications ?? this.modifications,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (licenseCode.present) {
      map['license_code'] = Variable<String>(licenseCode.value);
    }
    if (licenseUrl.present) {
      map['license_url'] = Variable<String>(licenseUrl.value);
    }
    if (retrievedAt.present) {
      map['retrieved_at'] = Variable<DateTime>(retrievedAt.value);
    }
    if (attributionText.present) {
      map['attribution_text'] = Variable<String>(attributionText.value);
    }
    if (modifications.present) {
      map['modifications'] = Variable<String>(modifications.value);
    }
    if (approvalStatus.present) {
      map['approval_status'] = Variable<String>(approvalStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttributionsCompanion(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('author: $author, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('retrievedAt: $retrievedAt, ')
          ..write('attributionText: $attributionText, ')
          ..write('modifications: $modifications, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ArchivesTable extends Archives with TableInfo<$ArchivesTable, Archive> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArchivesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    city,
    country,
    website,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'archives';
  @override
  VerificationContext validateIntegrity(
    Insertable<Archive> instance, {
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
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Archive map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Archive(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      ),
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ArchivesTable createAlias(String alias) {
    return $ArchivesTable(attachedDatabase, alias);
  }
}

class Archive extends DataClass implements Insertable<Archive> {
  final String id;
  final String name;
  final String? city;
  final String? country;
  final String? website;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Archive({
    required this.id,
    required this.name,
    this.city,
    this.country,
    this.website,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || website != null) {
      map['website'] = Variable<String>(website);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ArchivesCompanion toCompanion(bool nullToAbsent) {
    return ArchivesCompanion(
      id: Value(id),
      name: Value(name),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      website: website == null && nullToAbsent
          ? const Value.absent()
          : Value(website),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Archive.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Archive(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      city: serializer.fromJson<String?>(json['city']),
      country: serializer.fromJson<String?>(json['country']),
      website: serializer.fromJson<String?>(json['website']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'city': serializer.toJson<String?>(city),
      'country': serializer.toJson<String?>(country),
      'website': serializer.toJson<String?>(website),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Archive copyWith({
    String? id,
    String? name,
    Value<String?> city = const Value.absent(),
    Value<String?> country = const Value.absent(),
    Value<String?> website = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Archive(
    id: id ?? this.id,
    name: name ?? this.name,
    city: city.present ? city.value : this.city,
    country: country.present ? country.value : this.country,
    website: website.present ? website.value : this.website,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Archive copyWithCompanion(ArchivesCompanion data) {
    return Archive(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      city: data.city.present ? data.city.value : this.city,
      country: data.country.present ? data.country.value : this.country,
      website: data.website.present ? data.website.value : this.website,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Archive(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('website: $website, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    city,
    country,
    website,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Archive &&
          other.id == this.id &&
          other.name == this.name &&
          other.city == this.city &&
          other.country == this.country &&
          other.website == this.website &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ArchivesCompanion extends UpdateCompanion<Archive> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> city;
  final Value<String?> country;
  final Value<String?> website;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ArchivesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.website = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArchivesCompanion.insert({
    required String id,
    required String name,
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.website = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       contentVersion = Value(contentVersion);
  static Insertable<Archive> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? city,
    Expression<String>? country,
    Expression<String>? website,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (city != null) 'city': city,
      if (country != null) 'country': country,
      if (website != null) 'website': website,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArchivesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? city,
    Value<String?>? country,
    Value<String?>? website,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ArchivesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      country: country ?? this.country,
      website: website ?? this.website,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArchivesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('website: $website, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TraditionsTable extends Traditions
    with TableInfo<$TraditionsTable, Tradition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TraditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'traditions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tradition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tradition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tradition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $TraditionsTable createAlias(String alias) {
    return $TraditionsTable(attachedDatabase, alias);
  }
}

class Tradition extends DataClass implements Insertable<Tradition> {
  final String id;
  final String slug;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Tradition({
    required this.id,
    required this.slug,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  TraditionsCompanion toCompanion(bool nullToAbsent) {
    return TraditionsCompanion(
      id: Value(id),
      slug: Value(slug),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Tradition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tradition(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Tradition copyWith({
    String? id,
    String? slug,
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Tradition(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Tradition copyWithCompanion(TraditionsCompanion data) {
    return Tradition(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tradition(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tradition &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class TraditionsCompanion extends UpdateCompanion<Tradition> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const TraditionsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TraditionsCompanion.insert({
    required String id,
    required String slug,
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       contentVersion = Value(contentVersion);
  static Insertable<Tradition> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TraditionsCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return TraditionsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TraditionsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TraditionTranslationsTable extends TraditionTranslations
    with TableInfo<$TraditionTranslationsTable, TraditionTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TraditionTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _traditionIdMeta = const VerificationMeta(
    'traditionId',
  );
  @override
  late final GeneratedColumn<String> traditionId = GeneratedColumn<String>(
    'tradition_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    traditionId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tradition_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<TraditionTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tradition_id')) {
      context.handle(
        _traditionIdMeta,
        traditionId.isAcceptableOrUnknown(
          data['tradition_id']!,
          _traditionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_traditionIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TraditionTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TraditionTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      traditionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tradition_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $TraditionTranslationsTable createAlias(String alias) {
    return $TraditionTranslationsTable(attachedDatabase, alias);
  }
}

class TraditionTranslation extends DataClass
    implements Insertable<TraditionTranslation> {
  final String id;
  final String traditionId;
  final String lang;
  final String name;
  final String? description;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const TraditionTranslation({
    required this.id,
    required this.traditionId,
    required this.lang,
    required this.name,
    this.description,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tradition_id'] = Variable<String>(traditionId);
    map['lang'] = Variable<String>(lang);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  TraditionTranslationsCompanion toCompanion(bool nullToAbsent) {
    return TraditionTranslationsCompanion(
      id: Value(id),
      traditionId: Value(traditionId),
      lang: Value(lang),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory TraditionTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TraditionTranslation(
      id: serializer.fromJson<String>(json['id']),
      traditionId: serializer.fromJson<String>(json['traditionId']),
      lang: serializer.fromJson<String>(json['lang']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'traditionId': serializer.toJson<String>(traditionId),
      'lang': serializer.toJson<String>(lang),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  TraditionTranslation copyWith({
    String? id,
    String? traditionId,
    String? lang,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => TraditionTranslation(
    id: id ?? this.id,
    traditionId: traditionId ?? this.traditionId,
    lang: lang ?? this.lang,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  TraditionTranslation copyWithCompanion(TraditionTranslationsCompanion data) {
    return TraditionTranslation(
      id: data.id.present ? data.id.value : this.id,
      traditionId: data.traditionId.present
          ? data.traditionId.value
          : this.traditionId,
      lang: data.lang.present ? data.lang.value : this.lang,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TraditionTranslation(')
          ..write('id: $id, ')
          ..write('traditionId: $traditionId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    traditionId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TraditionTranslation &&
          other.id == this.id &&
          other.traditionId == this.traditionId &&
          other.lang == this.lang &&
          other.name == this.name &&
          other.description == this.description &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class TraditionTranslationsCompanion
    extends UpdateCompanion<TraditionTranslation> {
  final Value<String> id;
  final Value<String> traditionId;
  final Value<String> lang;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const TraditionTranslationsCompanion({
    this.id = const Value.absent(),
    this.traditionId = const Value.absent(),
    this.lang = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TraditionTranslationsCompanion.insert({
    required String id,
    required String traditionId,
    required String lang,
    required String name,
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       traditionId = Value(traditionId),
       lang = Value(lang),
       name = Value(name),
       contentVersion = Value(contentVersion);
  static Insertable<TraditionTranslation> custom({
    Expression<String>? id,
    Expression<String>? traditionId,
    Expression<String>? lang,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (traditionId != null) 'tradition_id': traditionId,
      if (lang != null) 'lang': lang,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TraditionTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? traditionId,
    Value<String>? lang,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return TraditionTranslationsCompanion(
      id: id ?? this.id,
      traditionId: traditionId ?? this.traditionId,
      lang: lang ?? this.lang,
      name: name ?? this.name,
      description: description ?? this.description,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (traditionId.present) {
      map['tradition_id'] = Variable<String>(traditionId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TraditionTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('traditionId: $traditionId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeaponsTable extends Weapons with TableInfo<$WeaponsTable, Weapon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeaponsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weapons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Weapon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Weapon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Weapon(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $WeaponsTable createAlias(String alias) {
    return $WeaponsTable(attachedDatabase, alias);
  }
}

class Weapon extends DataClass implements Insertable<Weapon> {
  final String id;
  final String slug;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Weapon({
    required this.id,
    required this.slug,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  WeaponsCompanion toCompanion(bool nullToAbsent) {
    return WeaponsCompanion(
      id: Value(id),
      slug: Value(slug),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Weapon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Weapon(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Weapon copyWith({
    String? id,
    String? slug,
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Weapon(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Weapon copyWithCompanion(WeaponsCompanion data) {
    return Weapon(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Weapon(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Weapon &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class WeaponsCompanion extends UpdateCompanion<Weapon> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const WeaponsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeaponsCompanion.insert({
    required String id,
    required String slug,
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       contentVersion = Value(contentVersion);
  static Insertable<Weapon> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeaponsCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return WeaponsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeaponsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeaponTranslationsTable extends WeaponTranslations
    with TableInfo<$WeaponTranslationsTable, WeaponTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeaponTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weaponIdMeta = const VerificationMeta(
    'weaponId',
  );
  @override
  late final GeneratedColumn<String> weaponId = GeneratedColumn<String>(
    'weapon_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    weaponId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weapon_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeaponTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('weapon_id')) {
      context.handle(
        _weaponIdMeta,
        weaponId.isAcceptableOrUnknown(data['weapon_id']!, _weaponIdMeta),
      );
    } else if (isInserting) {
      context.missing(_weaponIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeaponTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeaponTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      weaponId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weapon_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $WeaponTranslationsTable createAlias(String alias) {
    return $WeaponTranslationsTable(attachedDatabase, alias);
  }
}

class WeaponTranslation extends DataClass
    implements Insertable<WeaponTranslation> {
  final String id;
  final String weaponId;
  final String lang;
  final String name;
  final String? description;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const WeaponTranslation({
    required this.id,
    required this.weaponId,
    required this.lang,
    required this.name,
    this.description,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['weapon_id'] = Variable<String>(weaponId);
    map['lang'] = Variable<String>(lang);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  WeaponTranslationsCompanion toCompanion(bool nullToAbsent) {
    return WeaponTranslationsCompanion(
      id: Value(id),
      weaponId: Value(weaponId),
      lang: Value(lang),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory WeaponTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeaponTranslation(
      id: serializer.fromJson<String>(json['id']),
      weaponId: serializer.fromJson<String>(json['weaponId']),
      lang: serializer.fromJson<String>(json['lang']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'weaponId': serializer.toJson<String>(weaponId),
      'lang': serializer.toJson<String>(lang),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  WeaponTranslation copyWith({
    String? id,
    String? weaponId,
    String? lang,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => WeaponTranslation(
    id: id ?? this.id,
    weaponId: weaponId ?? this.weaponId,
    lang: lang ?? this.lang,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  WeaponTranslation copyWithCompanion(WeaponTranslationsCompanion data) {
    return WeaponTranslation(
      id: data.id.present ? data.id.value : this.id,
      weaponId: data.weaponId.present ? data.weaponId.value : this.weaponId,
      lang: data.lang.present ? data.lang.value : this.lang,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeaponTranslation(')
          ..write('id: $id, ')
          ..write('weaponId: $weaponId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    weaponId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeaponTranslation &&
          other.id == this.id &&
          other.weaponId == this.weaponId &&
          other.lang == this.lang &&
          other.name == this.name &&
          other.description == this.description &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class WeaponTranslationsCompanion extends UpdateCompanion<WeaponTranslation> {
  final Value<String> id;
  final Value<String> weaponId;
  final Value<String> lang;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const WeaponTranslationsCompanion({
    this.id = const Value.absent(),
    this.weaponId = const Value.absent(),
    this.lang = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeaponTranslationsCompanion.insert({
    required String id,
    required String weaponId,
    required String lang,
    required String name,
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       weaponId = Value(weaponId),
       lang = Value(lang),
       name = Value(name),
       contentVersion = Value(contentVersion);
  static Insertable<WeaponTranslation> custom({
    Expression<String>? id,
    Expression<String>? weaponId,
    Expression<String>? lang,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weaponId != null) 'weapon_id': weaponId,
      if (lang != null) 'lang': lang,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeaponTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? weaponId,
    Value<String>? lang,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return WeaponTranslationsCompanion(
      id: id ?? this.id,
      weaponId: weaponId ?? this.weaponId,
      lang: lang ?? this.lang,
      name: name ?? this.name,
      description: description ?? this.description,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (weaponId.present) {
      map['weapon_id'] = Variable<String>(weaponId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeaponTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('weaponId: $weaponId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MastersTable extends Masters with TableInfo<$MastersTable, Master> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MastersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _nameVariantsMeta = const VerificationMeta(
    'nameVariants',
  );
  @override
  late final GeneratedColumn<String> nameVariants = GeneratedColumn<String>(
    'name_variants',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthMeta = const VerificationMeta('birth');
  @override
  late final GeneratedColumn<String> birth = GeneratedColumn<String>(
    'birth',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deathMeta = const VerificationMeta('death');
  @override
  late final GeneratedColumn<String> death = GeneratedColumn<String>(
    'death',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _traditionIdMeta = const VerificationMeta(
    'traditionId',
  );
  @override
  late final GeneratedColumn<String> traditionId = GeneratedColumn<String>(
    'tradition_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    nameVariants,
    birth,
    death,
    traditionId,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'masters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Master> instance, {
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
    if (data.containsKey('name_variants')) {
      context.handle(
        _nameVariantsMeta,
        nameVariants.isAcceptableOrUnknown(
          data['name_variants']!,
          _nameVariantsMeta,
        ),
      );
    }
    if (data.containsKey('birth')) {
      context.handle(
        _birthMeta,
        birth.isAcceptableOrUnknown(data['birth']!, _birthMeta),
      );
    }
    if (data.containsKey('death')) {
      context.handle(
        _deathMeta,
        death.isAcceptableOrUnknown(data['death']!, _deathMeta),
      );
    }
    if (data.containsKey('tradition_id')) {
      context.handle(
        _traditionIdMeta,
        traditionId.isAcceptableOrUnknown(
          data['tradition_id']!,
          _traditionIdMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Master map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Master(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameVariants: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_variants'],
      ),
      birth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth'],
      ),
      death: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}death'],
      ),
      traditionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tradition_id'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $MastersTable createAlias(String alias) {
    return $MastersTable(attachedDatabase, alias);
  }
}

class Master extends DataClass implements Insertable<Master> {
  final String id;
  final String name;
  final String? nameVariants;
  final String? birth;
  final String? death;
  final String? traditionId;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Master({
    required this.id,
    required this.name,
    this.nameVariants,
    this.birth,
    this.death,
    this.traditionId,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || nameVariants != null) {
      map['name_variants'] = Variable<String>(nameVariants);
    }
    if (!nullToAbsent || birth != null) {
      map['birth'] = Variable<String>(birth);
    }
    if (!nullToAbsent || death != null) {
      map['death'] = Variable<String>(death);
    }
    if (!nullToAbsent || traditionId != null) {
      map['tradition_id'] = Variable<String>(traditionId);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  MastersCompanion toCompanion(bool nullToAbsent) {
    return MastersCompanion(
      id: Value(id),
      name: Value(name),
      nameVariants: nameVariants == null && nullToAbsent
          ? const Value.absent()
          : Value(nameVariants),
      birth: birth == null && nullToAbsent
          ? const Value.absent()
          : Value(birth),
      death: death == null && nullToAbsent
          ? const Value.absent()
          : Value(death),
      traditionId: traditionId == null && nullToAbsent
          ? const Value.absent()
          : Value(traditionId),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Master.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Master(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      nameVariants: serializer.fromJson<String?>(json['nameVariants']),
      birth: serializer.fromJson<String?>(json['birth']),
      death: serializer.fromJson<String?>(json['death']),
      traditionId: serializer.fromJson<String?>(json['traditionId']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'nameVariants': serializer.toJson<String?>(nameVariants),
      'birth': serializer.toJson<String?>(birth),
      'death': serializer.toJson<String?>(death),
      'traditionId': serializer.toJson<String?>(traditionId),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Master copyWith({
    String? id,
    String? name,
    Value<String?> nameVariants = const Value.absent(),
    Value<String?> birth = const Value.absent(),
    Value<String?> death = const Value.absent(),
    Value<String?> traditionId = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Master(
    id: id ?? this.id,
    name: name ?? this.name,
    nameVariants: nameVariants.present ? nameVariants.value : this.nameVariants,
    birth: birth.present ? birth.value : this.birth,
    death: death.present ? death.value : this.death,
    traditionId: traditionId.present ? traditionId.value : this.traditionId,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Master copyWithCompanion(MastersCompanion data) {
    return Master(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      nameVariants: data.nameVariants.present
          ? data.nameVariants.value
          : this.nameVariants,
      birth: data.birth.present ? data.birth.value : this.birth,
      death: data.death.present ? data.death.value : this.death,
      traditionId: data.traditionId.present
          ? data.traditionId.value
          : this.traditionId,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Master(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nameVariants: $nameVariants, ')
          ..write('birth: $birth, ')
          ..write('death: $death, ')
          ..write('traditionId: $traditionId, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    nameVariants,
    birth,
    death,
    traditionId,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Master &&
          other.id == this.id &&
          other.name == this.name &&
          other.nameVariants == this.nameVariants &&
          other.birth == this.birth &&
          other.death == this.death &&
          other.traditionId == this.traditionId &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class MastersCompanion extends UpdateCompanion<Master> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> nameVariants;
  final Value<String?> birth;
  final Value<String?> death;
  final Value<String?> traditionId;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const MastersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.nameVariants = const Value.absent(),
    this.birth = const Value.absent(),
    this.death = const Value.absent(),
    this.traditionId = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MastersCompanion.insert({
    required String id,
    required String name,
    this.nameVariants = const Value.absent(),
    this.birth = const Value.absent(),
    this.death = const Value.absent(),
    this.traditionId = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       contentVersion = Value(contentVersion);
  static Insertable<Master> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? nameVariants,
    Expression<String>? birth,
    Expression<String>? death,
    Expression<String>? traditionId,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (nameVariants != null) 'name_variants': nameVariants,
      if (birth != null) 'birth': birth,
      if (death != null) 'death': death,
      if (traditionId != null) 'tradition_id': traditionId,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MastersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? nameVariants,
    Value<String?>? birth,
    Value<String?>? death,
    Value<String?>? traditionId,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return MastersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      nameVariants: nameVariants ?? this.nameVariants,
      birth: birth ?? this.birth,
      death: death ?? this.death,
      traditionId: traditionId ?? this.traditionId,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameVariants.present) {
      map['name_variants'] = Variable<String>(nameVariants.value);
    }
    if (birth.present) {
      map['birth'] = Variable<String>(birth.value);
    }
    if (death.present) {
      map['death'] = Variable<String>(death.value);
    }
    if (traditionId.present) {
      map['tradition_id'] = Variable<String>(traditionId.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MastersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nameVariants: $nameVariants, ')
          ..write('birth: $birth, ')
          ..write('death: $death, ')
          ..write('traditionId: $traditionId, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MasterTranslationsTable extends MasterTranslations
    with TableInfo<$MasterTranslationsTable, MasterTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasterTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _masterIdMeta = const VerificationMeta(
    'masterId',
  );
  @override
  late final GeneratedColumn<String> masterId = GeneratedColumn<String>(
    'master_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    masterId,
    lang,
    bio,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'master_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasterTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('master_id')) {
      context.handle(
        _masterIdMeta,
        masterId.isAcceptableOrUnknown(data['master_id']!, _masterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_masterIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MasterTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      masterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}master_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $MasterTranslationsTable createAlias(String alias) {
    return $MasterTranslationsTable(attachedDatabase, alias);
  }
}

class MasterTranslation extends DataClass
    implements Insertable<MasterTranslation> {
  final String id;
  final String masterId;
  final String lang;
  final String? bio;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const MasterTranslation({
    required this.id,
    required this.masterId,
    required this.lang,
    this.bio,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['master_id'] = Variable<String>(masterId);
    map['lang'] = Variable<String>(lang);
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  MasterTranslationsCompanion toCompanion(bool nullToAbsent) {
    return MasterTranslationsCompanion(
      id: Value(id),
      masterId: Value(masterId),
      lang: Value(lang),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory MasterTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasterTranslation(
      id: serializer.fromJson<String>(json['id']),
      masterId: serializer.fromJson<String>(json['masterId']),
      lang: serializer.fromJson<String>(json['lang']),
      bio: serializer.fromJson<String?>(json['bio']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'masterId': serializer.toJson<String>(masterId),
      'lang': serializer.toJson<String>(lang),
      'bio': serializer.toJson<String?>(bio),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  MasterTranslation copyWith({
    String? id,
    String? masterId,
    String? lang,
    Value<String?> bio = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => MasterTranslation(
    id: id ?? this.id,
    masterId: masterId ?? this.masterId,
    lang: lang ?? this.lang,
    bio: bio.present ? bio.value : this.bio,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  MasterTranslation copyWithCompanion(MasterTranslationsCompanion data) {
    return MasterTranslation(
      id: data.id.present ? data.id.value : this.id,
      masterId: data.masterId.present ? data.masterId.value : this.masterId,
      lang: data.lang.present ? data.lang.value : this.lang,
      bio: data.bio.present ? data.bio.value : this.bio,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterTranslation(')
          ..write('id: $id, ')
          ..write('masterId: $masterId, ')
          ..write('lang: $lang, ')
          ..write('bio: $bio, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    masterId,
    lang,
    bio,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterTranslation &&
          other.id == this.id &&
          other.masterId == this.masterId &&
          other.lang == this.lang &&
          other.bio == this.bio &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class MasterTranslationsCompanion extends UpdateCompanion<MasterTranslation> {
  final Value<String> id;
  final Value<String> masterId;
  final Value<String> lang;
  final Value<String?> bio;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const MasterTranslationsCompanion({
    this.id = const Value.absent(),
    this.masterId = const Value.absent(),
    this.lang = const Value.absent(),
    this.bio = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MasterTranslationsCompanion.insert({
    required String id,
    required String masterId,
    required String lang,
    this.bio = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       masterId = Value(masterId),
       lang = Value(lang),
       contentVersion = Value(contentVersion);
  static Insertable<MasterTranslation> custom({
    Expression<String>? id,
    Expression<String>? masterId,
    Expression<String>? lang,
    Expression<String>? bio,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (masterId != null) 'master_id': masterId,
      if (lang != null) 'lang': lang,
      if (bio != null) 'bio': bio,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MasterTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? masterId,
    Value<String>? lang,
    Value<String?>? bio,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return MasterTranslationsCompanion(
      id: id ?? this.id,
      masterId: masterId ?? this.masterId,
      lang: lang ?? this.lang,
      bio: bio ?? this.bio,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (masterId.present) {
      map['master_id'] = Variable<String>(masterId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasterTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('masterId: $masterId, ')
          ..write('lang: $lang, ')
          ..write('bio: $bio, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ManuscriptsTable extends Manuscripts
    with TableInfo<$ManuscriptsTable, Manuscript> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManuscriptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _shelfmarkMeta = const VerificationMeta(
    'shelfmark',
  );
  @override
  late final GeneratedColumn<String> shelfmark = GeneratedColumn<String>(
    'shelfmark',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archiveIdMeta = const VerificationMeta(
    'archiveId',
  );
  @override
  late final GeneratedColumn<String> archiveId = GeneratedColumn<String>(
    'archive_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _datingMeta = const VerificationMeta('dating');
  @override
  late final GeneratedColumn<String> dating = GeneratedColumn<String>(
    'dating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originalLanguageMeta = const VerificationMeta(
    'originalLanguage',
  );
  @override
  late final GeneratedColumn<String> originalLanguage = GeneratedColumn<String>(
    'original_language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _masterIdMeta = const VerificationMeta(
    'masterId',
  );
  @override
  late final GeneratedColumn<String> masterId = GeneratedColumn<String>(
    'master_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    shelfmark,
    archiveId,
    dating,
    originalLanguage,
    masterId,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'manuscripts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Manuscript> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('shelfmark')) {
      context.handle(
        _shelfmarkMeta,
        shelfmark.isAcceptableOrUnknown(data['shelfmark']!, _shelfmarkMeta),
      );
    }
    if (data.containsKey('archive_id')) {
      context.handle(
        _archiveIdMeta,
        archiveId.isAcceptableOrUnknown(data['archive_id']!, _archiveIdMeta),
      );
    }
    if (data.containsKey('dating')) {
      context.handle(
        _datingMeta,
        dating.isAcceptableOrUnknown(data['dating']!, _datingMeta),
      );
    }
    if (data.containsKey('original_language')) {
      context.handle(
        _originalLanguageMeta,
        originalLanguage.isAcceptableOrUnknown(
          data['original_language']!,
          _originalLanguageMeta,
        ),
      );
    }
    if (data.containsKey('master_id')) {
      context.handle(
        _masterIdMeta,
        masterId.isAcceptableOrUnknown(data['master_id']!, _masterIdMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Manuscript map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Manuscript(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      shelfmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shelfmark'],
      ),
      archiveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archive_id'],
      ),
      dating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dating'],
      ),
      originalLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_language'],
      ),
      masterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}master_id'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ManuscriptsTable createAlias(String alias) {
    return $ManuscriptsTable(attachedDatabase, alias);
  }
}

class Manuscript extends DataClass implements Insertable<Manuscript> {
  final String id;
  final String title;
  final String? shelfmark;
  final String? archiveId;
  final String? dating;
  final String? originalLanguage;
  final String? masterId;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Manuscript({
    required this.id,
    required this.title,
    this.shelfmark,
    this.archiveId,
    this.dating,
    this.originalLanguage,
    this.masterId,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || shelfmark != null) {
      map['shelfmark'] = Variable<String>(shelfmark);
    }
    if (!nullToAbsent || archiveId != null) {
      map['archive_id'] = Variable<String>(archiveId);
    }
    if (!nullToAbsent || dating != null) {
      map['dating'] = Variable<String>(dating);
    }
    if (!nullToAbsent || originalLanguage != null) {
      map['original_language'] = Variable<String>(originalLanguage);
    }
    if (!nullToAbsent || masterId != null) {
      map['master_id'] = Variable<String>(masterId);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ManuscriptsCompanion toCompanion(bool nullToAbsent) {
    return ManuscriptsCompanion(
      id: Value(id),
      title: Value(title),
      shelfmark: shelfmark == null && nullToAbsent
          ? const Value.absent()
          : Value(shelfmark),
      archiveId: archiveId == null && nullToAbsent
          ? const Value.absent()
          : Value(archiveId),
      dating: dating == null && nullToAbsent
          ? const Value.absent()
          : Value(dating),
      originalLanguage: originalLanguage == null && nullToAbsent
          ? const Value.absent()
          : Value(originalLanguage),
      masterId: masterId == null && nullToAbsent
          ? const Value.absent()
          : Value(masterId),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Manuscript.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Manuscript(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      shelfmark: serializer.fromJson<String?>(json['shelfmark']),
      archiveId: serializer.fromJson<String?>(json['archiveId']),
      dating: serializer.fromJson<String?>(json['dating']),
      originalLanguage: serializer.fromJson<String?>(json['originalLanguage']),
      masterId: serializer.fromJson<String?>(json['masterId']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'shelfmark': serializer.toJson<String?>(shelfmark),
      'archiveId': serializer.toJson<String?>(archiveId),
      'dating': serializer.toJson<String?>(dating),
      'originalLanguage': serializer.toJson<String?>(originalLanguage),
      'masterId': serializer.toJson<String?>(masterId),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Manuscript copyWith({
    String? id,
    String? title,
    Value<String?> shelfmark = const Value.absent(),
    Value<String?> archiveId = const Value.absent(),
    Value<String?> dating = const Value.absent(),
    Value<String?> originalLanguage = const Value.absent(),
    Value<String?> masterId = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Manuscript(
    id: id ?? this.id,
    title: title ?? this.title,
    shelfmark: shelfmark.present ? shelfmark.value : this.shelfmark,
    archiveId: archiveId.present ? archiveId.value : this.archiveId,
    dating: dating.present ? dating.value : this.dating,
    originalLanguage: originalLanguage.present
        ? originalLanguage.value
        : this.originalLanguage,
    masterId: masterId.present ? masterId.value : this.masterId,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Manuscript copyWithCompanion(ManuscriptsCompanion data) {
    return Manuscript(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      shelfmark: data.shelfmark.present ? data.shelfmark.value : this.shelfmark,
      archiveId: data.archiveId.present ? data.archiveId.value : this.archiveId,
      dating: data.dating.present ? data.dating.value : this.dating,
      originalLanguage: data.originalLanguage.present
          ? data.originalLanguage.value
          : this.originalLanguage,
      masterId: data.masterId.present ? data.masterId.value : this.masterId,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Manuscript(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('archiveId: $archiveId, ')
          ..write('dating: $dating, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('masterId: $masterId, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    shelfmark,
    archiveId,
    dating,
    originalLanguage,
    masterId,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Manuscript &&
          other.id == this.id &&
          other.title == this.title &&
          other.shelfmark == this.shelfmark &&
          other.archiveId == this.archiveId &&
          other.dating == this.dating &&
          other.originalLanguage == this.originalLanguage &&
          other.masterId == this.masterId &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ManuscriptsCompanion extends UpdateCompanion<Manuscript> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> shelfmark;
  final Value<String?> archiveId;
  final Value<String?> dating;
  final Value<String?> originalLanguage;
  final Value<String?> masterId;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ManuscriptsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.shelfmark = const Value.absent(),
    this.archiveId = const Value.absent(),
    this.dating = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.masterId = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ManuscriptsCompanion.insert({
    required String id,
    required String title,
    this.shelfmark = const Value.absent(),
    this.archiveId = const Value.absent(),
    this.dating = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.masterId = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       contentVersion = Value(contentVersion);
  static Insertable<Manuscript> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? shelfmark,
    Expression<String>? archiveId,
    Expression<String>? dating,
    Expression<String>? originalLanguage,
    Expression<String>? masterId,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (shelfmark != null) 'shelfmark': shelfmark,
      if (archiveId != null) 'archive_id': archiveId,
      if (dating != null) 'dating': dating,
      if (originalLanguage != null) 'original_language': originalLanguage,
      if (masterId != null) 'master_id': masterId,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ManuscriptsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? shelfmark,
    Value<String?>? archiveId,
    Value<String?>? dating,
    Value<String?>? originalLanguage,
    Value<String?>? masterId,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ManuscriptsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      shelfmark: shelfmark ?? this.shelfmark,
      archiveId: archiveId ?? this.archiveId,
      dating: dating ?? this.dating,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      masterId: masterId ?? this.masterId,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (shelfmark.present) {
      map['shelfmark'] = Variable<String>(shelfmark.value);
    }
    if (archiveId.present) {
      map['archive_id'] = Variable<String>(archiveId.value);
    }
    if (dating.present) {
      map['dating'] = Variable<String>(dating.value);
    }
    if (originalLanguage.present) {
      map['original_language'] = Variable<String>(originalLanguage.value);
    }
    if (masterId.present) {
      map['master_id'] = Variable<String>(masterId.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManuscriptsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('archiveId: $archiveId, ')
          ..write('dating: $dating, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('masterId: $masterId, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ManuscriptTranslationsTable extends ManuscriptTranslations
    with TableInfo<$ManuscriptTranslationsTable, ManuscriptTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManuscriptTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manuscriptIdMeta = const VerificationMeta(
    'manuscriptId',
  );
  @override
  late final GeneratedColumn<String> manuscriptId = GeneratedColumn<String>(
    'manuscript_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manuscriptId,
    lang,
    title,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'manuscript_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ManuscriptTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manuscript_id')) {
      context.handle(
        _manuscriptIdMeta,
        manuscriptId.isAcceptableOrUnknown(
          data['manuscript_id']!,
          _manuscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manuscriptIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ManuscriptTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ManuscriptTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manuscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manuscript_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ManuscriptTranslationsTable createAlias(String alias) {
    return $ManuscriptTranslationsTable(attachedDatabase, alias);
  }
}

class ManuscriptTranslation extends DataClass
    implements Insertable<ManuscriptTranslation> {
  final String id;
  final String manuscriptId;
  final String lang;
  final String? title;
  final String? description;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const ManuscriptTranslation({
    required this.id,
    required this.manuscriptId,
    required this.lang,
    this.title,
    this.description,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manuscript_id'] = Variable<String>(manuscriptId);
    map['lang'] = Variable<String>(lang);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ManuscriptTranslationsCompanion toCompanion(bool nullToAbsent) {
    return ManuscriptTranslationsCompanion(
      id: Value(id),
      manuscriptId: Value(manuscriptId),
      lang: Value(lang),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory ManuscriptTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ManuscriptTranslation(
      id: serializer.fromJson<String>(json['id']),
      manuscriptId: serializer.fromJson<String>(json['manuscriptId']),
      lang: serializer.fromJson<String>(json['lang']),
      title: serializer.fromJson<String?>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manuscriptId': serializer.toJson<String>(manuscriptId),
      'lang': serializer.toJson<String>(lang),
      'title': serializer.toJson<String?>(title),
      'description': serializer.toJson<String?>(description),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  ManuscriptTranslation copyWith({
    String? id,
    String? manuscriptId,
    String? lang,
    Value<String?> title = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => ManuscriptTranslation(
    id: id ?? this.id,
    manuscriptId: manuscriptId ?? this.manuscriptId,
    lang: lang ?? this.lang,
    title: title.present ? title.value : this.title,
    description: description.present ? description.value : this.description,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  ManuscriptTranslation copyWithCompanion(
    ManuscriptTranslationsCompanion data,
  ) {
    return ManuscriptTranslation(
      id: data.id.present ? data.id.value : this.id,
      manuscriptId: data.manuscriptId.present
          ? data.manuscriptId.value
          : this.manuscriptId,
      lang: data.lang.present ? data.lang.value : this.lang,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ManuscriptTranslation(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('lang: $lang, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manuscriptId,
    lang,
    title,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ManuscriptTranslation &&
          other.id == this.id &&
          other.manuscriptId == this.manuscriptId &&
          other.lang == this.lang &&
          other.title == this.title &&
          other.description == this.description &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ManuscriptTranslationsCompanion
    extends UpdateCompanion<ManuscriptTranslation> {
  final Value<String> id;
  final Value<String> manuscriptId;
  final Value<String> lang;
  final Value<String?> title;
  final Value<String?> description;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ManuscriptTranslationsCompanion({
    this.id = const Value.absent(),
    this.manuscriptId = const Value.absent(),
    this.lang = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ManuscriptTranslationsCompanion.insert({
    required String id,
    required String manuscriptId,
    required String lang,
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manuscriptId = Value(manuscriptId),
       lang = Value(lang),
       contentVersion = Value(contentVersion);
  static Insertable<ManuscriptTranslation> custom({
    Expression<String>? id,
    Expression<String>? manuscriptId,
    Expression<String>? lang,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manuscriptId != null) 'manuscript_id': manuscriptId,
      if (lang != null) 'lang': lang,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ManuscriptTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? manuscriptId,
    Value<String>? lang,
    Value<String?>? title,
    Value<String?>? description,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ManuscriptTranslationsCompanion(
      id: id ?? this.id,
      manuscriptId: manuscriptId ?? this.manuscriptId,
      lang: lang ?? this.lang,
      title: title ?? this.title,
      description: description ?? this.description,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manuscriptId.present) {
      map['manuscript_id'] = Variable<String>(manuscriptId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManuscriptTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('lang: $lang, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChaptersTable extends Chapters with TableInfo<$ChaptersTable, Chapter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChaptersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manuscriptIdMeta = const VerificationMeta(
    'manuscriptId',
  );
  @override
  late final GeneratedColumn<String> manuscriptId = GeneratedColumn<String>(
    'manuscript_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleSourceMeta = const VerificationMeta(
    'titleSource',
  );
  @override
  late final GeneratedColumn<String> titleSource = GeneratedColumn<String>(
    'title_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manuscriptId,
    parentId,
    sortOrder,
    slug,
    titleSource,
    origin,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chapters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Chapter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manuscript_id')) {
      context.handle(
        _manuscriptIdMeta,
        manuscriptId.isAcceptableOrUnknown(
          data['manuscript_id']!,
          _manuscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manuscriptIdMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('title_source')) {
      context.handle(
        _titleSourceMeta,
        titleSource.isAcceptableOrUnknown(
          data['title_source']!,
          _titleSourceMeta,
        ),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attributionIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chapter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chapter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manuscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manuscript_id'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      titleSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_source'],
      ),
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ChaptersTable createAlias(String alias) {
    return $ChaptersTable(attachedDatabase, alias);
  }
}

class Chapter extends DataClass implements Insertable<Chapter> {
  final String id;
  final String manuscriptId;
  final String? parentId;
  final int sortOrder;
  final String slug;
  final String? titleSource;
  final String origin;
  final String attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Chapter({
    required this.id,
    required this.manuscriptId,
    this.parentId,
    required this.sortOrder,
    required this.slug,
    this.titleSource,
    required this.origin,
    required this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manuscript_id'] = Variable<String>(manuscriptId);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || titleSource != null) {
      map['title_source'] = Variable<String>(titleSource);
    }
    map['origin'] = Variable<String>(origin);
    map['attribution_id'] = Variable<String>(attributionId);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ChaptersCompanion toCompanion(bool nullToAbsent) {
    return ChaptersCompanion(
      id: Value(id),
      manuscriptId: Value(manuscriptId),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      sortOrder: Value(sortOrder),
      slug: Value(slug),
      titleSource: titleSource == null && nullToAbsent
          ? const Value.absent()
          : Value(titleSource),
      origin: Value(origin),
      attributionId: Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Chapter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Chapter(
      id: serializer.fromJson<String>(json['id']),
      manuscriptId: serializer.fromJson<String>(json['manuscriptId']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      slug: serializer.fromJson<String>(json['slug']),
      titleSource: serializer.fromJson<String?>(json['titleSource']),
      origin: serializer.fromJson<String>(json['origin']),
      attributionId: serializer.fromJson<String>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manuscriptId': serializer.toJson<String>(manuscriptId),
      'parentId': serializer.toJson<String?>(parentId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'slug': serializer.toJson<String>(slug),
      'titleSource': serializer.toJson<String?>(titleSource),
      'origin': serializer.toJson<String>(origin),
      'attributionId': serializer.toJson<String>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Chapter copyWith({
    String? id,
    String? manuscriptId,
    Value<String?> parentId = const Value.absent(),
    int? sortOrder,
    String? slug,
    Value<String?> titleSource = const Value.absent(),
    String? origin,
    String? attributionId,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Chapter(
    id: id ?? this.id,
    manuscriptId: manuscriptId ?? this.manuscriptId,
    parentId: parentId.present ? parentId.value : this.parentId,
    sortOrder: sortOrder ?? this.sortOrder,
    slug: slug ?? this.slug,
    titleSource: titleSource.present ? titleSource.value : this.titleSource,
    origin: origin ?? this.origin,
    attributionId: attributionId ?? this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Chapter copyWithCompanion(ChaptersCompanion data) {
    return Chapter(
      id: data.id.present ? data.id.value : this.id,
      manuscriptId: data.manuscriptId.present
          ? data.manuscriptId.value
          : this.manuscriptId,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      slug: data.slug.present ? data.slug.value : this.slug,
      titleSource: data.titleSource.present
          ? data.titleSource.value
          : this.titleSource,
      origin: data.origin.present ? data.origin.value : this.origin,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Chapter(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('slug: $slug, ')
          ..write('titleSource: $titleSource, ')
          ..write('origin: $origin, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manuscriptId,
    parentId,
    sortOrder,
    slug,
    titleSource,
    origin,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Chapter &&
          other.id == this.id &&
          other.manuscriptId == this.manuscriptId &&
          other.parentId == this.parentId &&
          other.sortOrder == this.sortOrder &&
          other.slug == this.slug &&
          other.titleSource == this.titleSource &&
          other.origin == this.origin &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ChaptersCompanion extends UpdateCompanion<Chapter> {
  final Value<String> id;
  final Value<String> manuscriptId;
  final Value<String?> parentId;
  final Value<int> sortOrder;
  final Value<String> slug;
  final Value<String?> titleSource;
  final Value<String> origin;
  final Value<String> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ChaptersCompanion({
    this.id = const Value.absent(),
    this.manuscriptId = const Value.absent(),
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.slug = const Value.absent(),
    this.titleSource = const Value.absent(),
    this.origin = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChaptersCompanion.insert({
    required String id,
    required String manuscriptId,
    this.parentId = const Value.absent(),
    required int sortOrder,
    required String slug,
    this.titleSource = const Value.absent(),
    required String origin,
    required String attributionId,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manuscriptId = Value(manuscriptId),
       sortOrder = Value(sortOrder),
       slug = Value(slug),
       origin = Value(origin),
       attributionId = Value(attributionId),
       contentVersion = Value(contentVersion);
  static Insertable<Chapter> custom({
    Expression<String>? id,
    Expression<String>? manuscriptId,
    Expression<String>? parentId,
    Expression<int>? sortOrder,
    Expression<String>? slug,
    Expression<String>? titleSource,
    Expression<String>? origin,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manuscriptId != null) 'manuscript_id': manuscriptId,
      if (parentId != null) 'parent_id': parentId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (slug != null) 'slug': slug,
      if (titleSource != null) 'title_source': titleSource,
      if (origin != null) 'origin': origin,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChaptersCompanion copyWith({
    Value<String>? id,
    Value<String>? manuscriptId,
    Value<String?>? parentId,
    Value<int>? sortOrder,
    Value<String>? slug,
    Value<String?>? titleSource,
    Value<String>? origin,
    Value<String>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ChaptersCompanion(
      id: id ?? this.id,
      manuscriptId: manuscriptId ?? this.manuscriptId,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      slug: slug ?? this.slug,
      titleSource: titleSource ?? this.titleSource,
      origin: origin ?? this.origin,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manuscriptId.present) {
      map['manuscript_id'] = Variable<String>(manuscriptId.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (titleSource.present) {
      map['title_source'] = Variable<String>(titleSource.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChaptersCompanion(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('slug: $slug, ')
          ..write('titleSource: $titleSource, ')
          ..write('origin: $origin, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChapterTranslationsTable extends ChapterTranslations
    with TableInfo<$ChapterTranslationsTable, ChapterTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChapterTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chapterId,
    lang,
    title,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chapter_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChapterTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChapterTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChapterTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ChapterTranslationsTable createAlias(String alias) {
    return $ChapterTranslationsTable(attachedDatabase, alias);
  }
}

class ChapterTranslation extends DataClass
    implements Insertable<ChapterTranslation> {
  final String id;
  final String chapterId;
  final String lang;
  final String title;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const ChapterTranslation({
    required this.id,
    required this.chapterId,
    required this.lang,
    required this.title,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['chapter_id'] = Variable<String>(chapterId);
    map['lang'] = Variable<String>(lang);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ChapterTranslationsCompanion toCompanion(bool nullToAbsent) {
    return ChapterTranslationsCompanion(
      id: Value(id),
      chapterId: Value(chapterId),
      lang: Value(lang),
      title: Value(title),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory ChapterTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChapterTranslation(
      id: serializer.fromJson<String>(json['id']),
      chapterId: serializer.fromJson<String>(json['chapterId']),
      lang: serializer.fromJson<String>(json['lang']),
      title: serializer.fromJson<String>(json['title']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'chapterId': serializer.toJson<String>(chapterId),
      'lang': serializer.toJson<String>(lang),
      'title': serializer.toJson<String>(title),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  ChapterTranslation copyWith({
    String? id,
    String? chapterId,
    String? lang,
    String? title,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => ChapterTranslation(
    id: id ?? this.id,
    chapterId: chapterId ?? this.chapterId,
    lang: lang ?? this.lang,
    title: title ?? this.title,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  ChapterTranslation copyWithCompanion(ChapterTranslationsCompanion data) {
    return ChapterTranslation(
      id: data.id.present ? data.id.value : this.id,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      lang: data.lang.present ? data.lang.value : this.lang,
      title: data.title.present ? data.title.value : this.title,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChapterTranslation(')
          ..write('id: $id, ')
          ..write('chapterId: $chapterId, ')
          ..write('lang: $lang, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chapterId,
    lang,
    title,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChapterTranslation &&
          other.id == this.id &&
          other.chapterId == this.chapterId &&
          other.lang == this.lang &&
          other.title == this.title &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ChapterTranslationsCompanion extends UpdateCompanion<ChapterTranslation> {
  final Value<String> id;
  final Value<String> chapterId;
  final Value<String> lang;
  final Value<String> title;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ChapterTranslationsCompanion({
    this.id = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.lang = const Value.absent(),
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChapterTranslationsCompanion.insert({
    required String id,
    required String chapterId,
    required String lang,
    required String title,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       chapterId = Value(chapterId),
       lang = Value(lang),
       title = Value(title),
       contentVersion = Value(contentVersion);
  static Insertable<ChapterTranslation> custom({
    Expression<String>? id,
    Expression<String>? chapterId,
    Expression<String>? lang,
    Expression<String>? title,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chapterId != null) 'chapter_id': chapterId,
      if (lang != null) 'lang': lang,
      if (title != null) 'title': title,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChapterTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? chapterId,
    Value<String>? lang,
    Value<String>? title,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ChapterTranslationsCompanion(
      id: id ?? this.id,
      chapterId: chapterId ?? this.chapterId,
      lang: lang ?? this.lang,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChapterTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('chapterId: $chapterId, ')
          ..write('lang: $lang, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TextPassagesTable extends TextPassages
    with TableInfo<$TextPassagesTable, TextPassage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TextPassagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manuscriptIdMeta = const VerificationMeta(
    'manuscriptId',
  );
  @override
  late final GeneratedColumn<String> manuscriptId = GeneratedColumn<String>(
    'manuscript_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folioStartMeta = const VerificationMeta(
    'folioStart',
  );
  @override
  late final GeneratedColumn<String> folioStart = GeneratedColumn<String>(
    'folio_start',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _folioEndMeta = const VerificationMeta(
    'folioEnd',
  );
  @override
  late final GeneratedColumn<String> folioEnd = GeneratedColumn<String>(
    'folio_end',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalTextMeta = const VerificationMeta(
    'originalText',
  );
  @override
  late final GeneratedColumn<String> originalText = GeneratedColumn<String>(
    'original_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptionMeta = const VerificationMeta(
    'transcription',
  );
  @override
  late final GeneratedColumn<String> transcription = GeneratedColumn<String>(
    'transcription',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manuscriptId,
    folioStart,
    folioEnd,
    chapterId,
    sortOrder,
    originalText,
    transcription,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'text_passages';
  @override
  VerificationContext validateIntegrity(
    Insertable<TextPassage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manuscript_id')) {
      context.handle(
        _manuscriptIdMeta,
        manuscriptId.isAcceptableOrUnknown(
          data['manuscript_id']!,
          _manuscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manuscriptIdMeta);
    }
    if (data.containsKey('folio_start')) {
      context.handle(
        _folioStartMeta,
        folioStart.isAcceptableOrUnknown(data['folio_start']!, _folioStartMeta),
      );
    }
    if (data.containsKey('folio_end')) {
      context.handle(
        _folioEndMeta,
        folioEnd.isAcceptableOrUnknown(data['folio_end']!, _folioEndMeta),
      );
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('original_text')) {
      context.handle(
        _originalTextMeta,
        originalText.isAcceptableOrUnknown(
          data['original_text']!,
          _originalTextMeta,
        ),
      );
    }
    if (data.containsKey('transcription')) {
      context.handle(
        _transcriptionMeta,
        transcription.isAcceptableOrUnknown(
          data['transcription']!,
          _transcriptionMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TextPassage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TextPassage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manuscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manuscript_id'],
      )!,
      folioStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folio_start'],
      ),
      folioEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folio_end'],
      ),
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      originalText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_text'],
      ),
      transcription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcription'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $TextPassagesTable createAlias(String alias) {
    return $TextPassagesTable(attachedDatabase, alias);
  }
}

class TextPassage extends DataClass implements Insertable<TextPassage> {
  final String id;
  final String manuscriptId;
  final String? folioStart;
  final String? folioEnd;
  final String? chapterId;
  final int sortOrder;
  final String? originalText;
  final String? transcription;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const TextPassage({
    required this.id,
    required this.manuscriptId,
    this.folioStart,
    this.folioEnd,
    this.chapterId,
    required this.sortOrder,
    this.originalText,
    this.transcription,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manuscript_id'] = Variable<String>(manuscriptId);
    if (!nullToAbsent || folioStart != null) {
      map['folio_start'] = Variable<String>(folioStart);
    }
    if (!nullToAbsent || folioEnd != null) {
      map['folio_end'] = Variable<String>(folioEnd);
    }
    if (!nullToAbsent || chapterId != null) {
      map['chapter_id'] = Variable<String>(chapterId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || originalText != null) {
      map['original_text'] = Variable<String>(originalText);
    }
    if (!nullToAbsent || transcription != null) {
      map['transcription'] = Variable<String>(transcription);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  TextPassagesCompanion toCompanion(bool nullToAbsent) {
    return TextPassagesCompanion(
      id: Value(id),
      manuscriptId: Value(manuscriptId),
      folioStart: folioStart == null && nullToAbsent
          ? const Value.absent()
          : Value(folioStart),
      folioEnd: folioEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(folioEnd),
      chapterId: chapterId == null && nullToAbsent
          ? const Value.absent()
          : Value(chapterId),
      sortOrder: Value(sortOrder),
      originalText: originalText == null && nullToAbsent
          ? const Value.absent()
          : Value(originalText),
      transcription: transcription == null && nullToAbsent
          ? const Value.absent()
          : Value(transcription),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory TextPassage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TextPassage(
      id: serializer.fromJson<String>(json['id']),
      manuscriptId: serializer.fromJson<String>(json['manuscriptId']),
      folioStart: serializer.fromJson<String?>(json['folioStart']),
      folioEnd: serializer.fromJson<String?>(json['folioEnd']),
      chapterId: serializer.fromJson<String?>(json['chapterId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      originalText: serializer.fromJson<String?>(json['originalText']),
      transcription: serializer.fromJson<String?>(json['transcription']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manuscriptId': serializer.toJson<String>(manuscriptId),
      'folioStart': serializer.toJson<String?>(folioStart),
      'folioEnd': serializer.toJson<String?>(folioEnd),
      'chapterId': serializer.toJson<String?>(chapterId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'originalText': serializer.toJson<String?>(originalText),
      'transcription': serializer.toJson<String?>(transcription),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  TextPassage copyWith({
    String? id,
    String? manuscriptId,
    Value<String?> folioStart = const Value.absent(),
    Value<String?> folioEnd = const Value.absent(),
    Value<String?> chapterId = const Value.absent(),
    int? sortOrder,
    Value<String?> originalText = const Value.absent(),
    Value<String?> transcription = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => TextPassage(
    id: id ?? this.id,
    manuscriptId: manuscriptId ?? this.manuscriptId,
    folioStart: folioStart.present ? folioStart.value : this.folioStart,
    folioEnd: folioEnd.present ? folioEnd.value : this.folioEnd,
    chapterId: chapterId.present ? chapterId.value : this.chapterId,
    sortOrder: sortOrder ?? this.sortOrder,
    originalText: originalText.present ? originalText.value : this.originalText,
    transcription: transcription.present
        ? transcription.value
        : this.transcription,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  TextPassage copyWithCompanion(TextPassagesCompanion data) {
    return TextPassage(
      id: data.id.present ? data.id.value : this.id,
      manuscriptId: data.manuscriptId.present
          ? data.manuscriptId.value
          : this.manuscriptId,
      folioStart: data.folioStart.present
          ? data.folioStart.value
          : this.folioStart,
      folioEnd: data.folioEnd.present ? data.folioEnd.value : this.folioEnd,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      originalText: data.originalText.present
          ? data.originalText.value
          : this.originalText,
      transcription: data.transcription.present
          ? data.transcription.value
          : this.transcription,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TextPassage(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('folioStart: $folioStart, ')
          ..write('folioEnd: $folioEnd, ')
          ..write('chapterId: $chapterId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('originalText: $originalText, ')
          ..write('transcription: $transcription, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manuscriptId,
    folioStart,
    folioEnd,
    chapterId,
    sortOrder,
    originalText,
    transcription,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextPassage &&
          other.id == this.id &&
          other.manuscriptId == this.manuscriptId &&
          other.folioStart == this.folioStart &&
          other.folioEnd == this.folioEnd &&
          other.chapterId == this.chapterId &&
          other.sortOrder == this.sortOrder &&
          other.originalText == this.originalText &&
          other.transcription == this.transcription &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class TextPassagesCompanion extends UpdateCompanion<TextPassage> {
  final Value<String> id;
  final Value<String> manuscriptId;
  final Value<String?> folioStart;
  final Value<String?> folioEnd;
  final Value<String?> chapterId;
  final Value<int> sortOrder;
  final Value<String?> originalText;
  final Value<String?> transcription;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const TextPassagesCompanion({
    this.id = const Value.absent(),
    this.manuscriptId = const Value.absent(),
    this.folioStart = const Value.absent(),
    this.folioEnd = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.originalText = const Value.absent(),
    this.transcription = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TextPassagesCompanion.insert({
    required String id,
    required String manuscriptId,
    this.folioStart = const Value.absent(),
    this.folioEnd = const Value.absent(),
    this.chapterId = const Value.absent(),
    required int sortOrder,
    this.originalText = const Value.absent(),
    this.transcription = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manuscriptId = Value(manuscriptId),
       sortOrder = Value(sortOrder),
       contentVersion = Value(contentVersion);
  static Insertable<TextPassage> custom({
    Expression<String>? id,
    Expression<String>? manuscriptId,
    Expression<String>? folioStart,
    Expression<String>? folioEnd,
    Expression<String>? chapterId,
    Expression<int>? sortOrder,
    Expression<String>? originalText,
    Expression<String>? transcription,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manuscriptId != null) 'manuscript_id': manuscriptId,
      if (folioStart != null) 'folio_start': folioStart,
      if (folioEnd != null) 'folio_end': folioEnd,
      if (chapterId != null) 'chapter_id': chapterId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (originalText != null) 'original_text': originalText,
      if (transcription != null) 'transcription': transcription,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TextPassagesCompanion copyWith({
    Value<String>? id,
    Value<String>? manuscriptId,
    Value<String?>? folioStart,
    Value<String?>? folioEnd,
    Value<String?>? chapterId,
    Value<int>? sortOrder,
    Value<String?>? originalText,
    Value<String?>? transcription,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return TextPassagesCompanion(
      id: id ?? this.id,
      manuscriptId: manuscriptId ?? this.manuscriptId,
      folioStart: folioStart ?? this.folioStart,
      folioEnd: folioEnd ?? this.folioEnd,
      chapterId: chapterId ?? this.chapterId,
      sortOrder: sortOrder ?? this.sortOrder,
      originalText: originalText ?? this.originalText,
      transcription: transcription ?? this.transcription,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manuscriptId.present) {
      map['manuscript_id'] = Variable<String>(manuscriptId.value);
    }
    if (folioStart.present) {
      map['folio_start'] = Variable<String>(folioStart.value);
    }
    if (folioEnd.present) {
      map['folio_end'] = Variable<String>(folioEnd.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (originalText.present) {
      map['original_text'] = Variable<String>(originalText.value);
    }
    if (transcription.present) {
      map['transcription'] = Variable<String>(transcription.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TextPassagesCompanion(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('folioStart: $folioStart, ')
          ..write('folioEnd: $folioEnd, ')
          ..write('chapterId: $chapterId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('originalText: $originalText, ')
          ..write('transcription: $transcription, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PassageTranslationsTable extends PassageTranslations
    with TableInfo<$PassageTranslationsTable, PassageTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PassageTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passageIdMeta = const VerificationMeta(
    'passageId',
  );
  @override
  late final GeneratedColumn<String> passageId = GeneratedColumn<String>(
    'passage_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translatedTextMeta = const VerificationMeta(
    'translatedText',
  );
  @override
  late final GeneratedColumn<String> translatedText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translatorMeta = const VerificationMeta(
    'translator',
  );
  @override
  late final GeneratedColumn<String> translator = GeneratedColumn<String>(
    'translator',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isAiGeneratedMeta = const VerificationMeta(
    'isAiGenerated',
  );
  @override
  late final GeneratedColumn<bool> isAiGenerated = GeneratedColumn<bool>(
    'is_ai_generated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ai_generated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unreviewed'),
  );
  static const VerificationMeta _generatorMeta = const VerificationMeta(
    'generator',
  );
  @override
  late final GeneratedColumn<String> generator = GeneratedColumn<String>(
    'generator',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    passageId,
    lang,
    translatedText,
    translator,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'passage_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<PassageTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('passage_id')) {
      context.handle(
        _passageIdMeta,
        passageId.isAcceptableOrUnknown(data['passage_id']!, _passageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_passageIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _translatedTextMeta,
        translatedText.isAcceptableOrUnknown(
          data['text']!,
          _translatedTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translatedTextMeta);
    }
    if (data.containsKey('translator')) {
      context.handle(
        _translatorMeta,
        translator.isAcceptableOrUnknown(data['translator']!, _translatorMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('is_ai_generated')) {
      context.handle(
        _isAiGeneratedMeta,
        isAiGenerated.isAcceptableOrUnknown(
          data['is_ai_generated']!,
          _isAiGeneratedMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    if (data.containsKey('generator')) {
      context.handle(
        _generatorMeta,
        generator.isAcceptableOrUnknown(data['generator']!, _generatorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PassageTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PassageTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      passageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}passage_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      translatedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      translator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translator'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      isAiGenerated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ai_generated'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      )!,
      generator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generator'],
      ),
    );
  }

  @override
  $PassageTranslationsTable createAlias(String alias) {
    return $PassageTranslationsTable(attachedDatabase, alias);
  }
}

class PassageTranslation extends DataClass
    implements Insertable<PassageTranslation> {
  final String id;
  final String passageId;
  final String lang;
  final String translatedText;
  final String? translator;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final bool isAiGenerated;
  final String reviewStatus;
  final String? generator;
  const PassageTranslation({
    required this.id,
    required this.passageId,
    required this.lang,
    required this.translatedText,
    this.translator,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    required this.isAiGenerated,
    required this.reviewStatus,
    this.generator,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['passage_id'] = Variable<String>(passageId);
    map['lang'] = Variable<String>(lang);
    map['text'] = Variable<String>(translatedText);
    if (!nullToAbsent || translator != null) {
      map['translator'] = Variable<String>(translator);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    map['is_ai_generated'] = Variable<bool>(isAiGenerated);
    map['review_status'] = Variable<String>(reviewStatus);
    if (!nullToAbsent || generator != null) {
      map['generator'] = Variable<String>(generator);
    }
    return map;
  }

  PassageTranslationsCompanion toCompanion(bool nullToAbsent) {
    return PassageTranslationsCompanion(
      id: Value(id),
      passageId: Value(passageId),
      lang: Value(lang),
      translatedText: Value(translatedText),
      translator: translator == null && nullToAbsent
          ? const Value.absent()
          : Value(translator),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      isAiGenerated: Value(isAiGenerated),
      reviewStatus: Value(reviewStatus),
      generator: generator == null && nullToAbsent
          ? const Value.absent()
          : Value(generator),
    );
  }

  factory PassageTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PassageTranslation(
      id: serializer.fromJson<String>(json['id']),
      passageId: serializer.fromJson<String>(json['passageId']),
      lang: serializer.fromJson<String>(json['lang']),
      translatedText: serializer.fromJson<String>(json['translatedText']),
      translator: serializer.fromJson<String?>(json['translator']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      isAiGenerated: serializer.fromJson<bool>(json['isAiGenerated']),
      reviewStatus: serializer.fromJson<String>(json['reviewStatus']),
      generator: serializer.fromJson<String?>(json['generator']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'passageId': serializer.toJson<String>(passageId),
      'lang': serializer.toJson<String>(lang),
      'translatedText': serializer.toJson<String>(translatedText),
      'translator': serializer.toJson<String?>(translator),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'isAiGenerated': serializer.toJson<bool>(isAiGenerated),
      'reviewStatus': serializer.toJson<String>(reviewStatus),
      'generator': serializer.toJson<String?>(generator),
    };
  }

  PassageTranslation copyWith({
    String? id,
    String? passageId,
    String? lang,
    String? translatedText,
    Value<String?> translator = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    bool? isAiGenerated,
    String? reviewStatus,
    Value<String?> generator = const Value.absent(),
  }) => PassageTranslation(
    id: id ?? this.id,
    passageId: passageId ?? this.passageId,
    lang: lang ?? this.lang,
    translatedText: translatedText ?? this.translatedText,
    translator: translator.present ? translator.value : this.translator,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    isAiGenerated: isAiGenerated ?? this.isAiGenerated,
    reviewStatus: reviewStatus ?? this.reviewStatus,
    generator: generator.present ? generator.value : this.generator,
  );
  PassageTranslation copyWithCompanion(PassageTranslationsCompanion data) {
    return PassageTranslation(
      id: data.id.present ? data.id.value : this.id,
      passageId: data.passageId.present ? data.passageId.value : this.passageId,
      lang: data.lang.present ? data.lang.value : this.lang,
      translatedText: data.translatedText.present
          ? data.translatedText.value
          : this.translatedText,
      translator: data.translator.present
          ? data.translator.value
          : this.translator,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      isAiGenerated: data.isAiGenerated.present
          ? data.isAiGenerated.value
          : this.isAiGenerated,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      generator: data.generator.present ? data.generator.value : this.generator,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PassageTranslation(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('lang: $lang, ')
          ..write('translatedText: $translatedText, ')
          ..write('translator: $translator, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    passageId,
    lang,
    translatedText,
    translator,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PassageTranslation &&
          other.id == this.id &&
          other.passageId == this.passageId &&
          other.lang == this.lang &&
          other.translatedText == this.translatedText &&
          other.translator == this.translator &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.isAiGenerated == this.isAiGenerated &&
          other.reviewStatus == this.reviewStatus &&
          other.generator == this.generator);
}

class PassageTranslationsCompanion extends UpdateCompanion<PassageTranslation> {
  final Value<String> id;
  final Value<String> passageId;
  final Value<String> lang;
  final Value<String> translatedText;
  final Value<String?> translator;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<bool> isAiGenerated;
  final Value<String> reviewStatus;
  final Value<String?> generator;
  final Value<int> rowid;
  const PassageTranslationsCompanion({
    this.id = const Value.absent(),
    this.passageId = const Value.absent(),
    this.lang = const Value.absent(),
    this.translatedText = const Value.absent(),
    this.translator = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PassageTranslationsCompanion.insert({
    required String id,
    required String passageId,
    required String lang,
    required String translatedText,
    this.translator = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       passageId = Value(passageId),
       lang = Value(lang),
       translatedText = Value(translatedText),
       contentVersion = Value(contentVersion);
  static Insertable<PassageTranslation> custom({
    Expression<String>? id,
    Expression<String>? passageId,
    Expression<String>? lang,
    Expression<String>? translatedText,
    Expression<String>? translator,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<bool>? isAiGenerated,
    Expression<String>? reviewStatus,
    Expression<String>? generator,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (passageId != null) 'passage_id': passageId,
      if (lang != null) 'lang': lang,
      if (translatedText != null) 'text': translatedText,
      if (translator != null) 'translator': translator,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (isAiGenerated != null) 'is_ai_generated': isAiGenerated,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (generator != null) 'generator': generator,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PassageTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? passageId,
    Value<String>? lang,
    Value<String>? translatedText,
    Value<String?>? translator,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<bool>? isAiGenerated,
    Value<String>? reviewStatus,
    Value<String?>? generator,
    Value<int>? rowid,
  }) {
    return PassageTranslationsCompanion(
      id: id ?? this.id,
      passageId: passageId ?? this.passageId,
      lang: lang ?? this.lang,
      translatedText: translatedText ?? this.translatedText,
      translator: translator ?? this.translator,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      generator: generator ?? this.generator,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (passageId.present) {
      map['passage_id'] = Variable<String>(passageId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (translatedText.present) {
      map['text'] = Variable<String>(translatedText.value);
    }
    if (translator.present) {
      map['translator'] = Variable<String>(translator.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (isAiGenerated.present) {
      map['is_ai_generated'] = Variable<bool>(isAiGenerated.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (generator.present) {
      map['generator'] = Variable<String>(generator.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PassageTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('lang: $lang, ')
          ..write('translatedText: $translatedText, ')
          ..write('translator: $translator, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DigitalExemplarsTable extends DigitalExemplars
    with TableInfo<$DigitalExemplarsTable, DigitalExemplar> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DigitalExemplarsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manuscriptIdMeta = const VerificationMeta(
    'manuscriptId',
  );
  @override
  late final GeneratedColumn<String> manuscriptId = GeneratedColumn<String>(
    'manuscript_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archiveIdMeta = const VerificationMeta(
    'archiveId',
  );
  @override
  late final GeneratedColumn<String> archiveId = GeneratedColumn<String>(
    'archive_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shelfmarkMeta = const VerificationMeta(
    'shelfmark',
  );
  @override
  late final GeneratedColumn<String> shelfmark = GeneratedColumn<String>(
    'shelfmark',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archiveOriginalUrlMeta =
      const VerificationMeta('archiveOriginalUrl');
  @override
  late final GeneratedColumn<String> archiveOriginalUrl =
      GeneratedColumn<String>(
        'archive_original_url',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _iiifManifestUrlMeta = const VerificationMeta(
    'iiifManifestUrl',
  );
  @override
  late final GeneratedColumn<String> iiifManifestUrl = GeneratedColumn<String>(
    'iiif_manifest_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseCodeMeta = const VerificationMeta(
    'licenseCode',
  );
  @override
  late final GeneratedColumn<String> licenseCode = GeneratedColumn<String>(
    'license_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseUrlMeta = const VerificationMeta(
    'licenseUrl',
  );
  @override
  late final GeneratedColumn<String> licenseUrl = GeneratedColumn<String>(
    'license_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manuscriptId,
    archiveId,
    shelfmark,
    archiveOriginalUrl,
    iiifManifestUrl,
    licenseCode,
    licenseUrl,
    isPrimary,
    notes,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'digital_exemplars';
  @override
  VerificationContext validateIntegrity(
    Insertable<DigitalExemplar> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manuscript_id')) {
      context.handle(
        _manuscriptIdMeta,
        manuscriptId.isAcceptableOrUnknown(
          data['manuscript_id']!,
          _manuscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manuscriptIdMeta);
    }
    if (data.containsKey('archive_id')) {
      context.handle(
        _archiveIdMeta,
        archiveId.isAcceptableOrUnknown(data['archive_id']!, _archiveIdMeta),
      );
    }
    if (data.containsKey('shelfmark')) {
      context.handle(
        _shelfmarkMeta,
        shelfmark.isAcceptableOrUnknown(data['shelfmark']!, _shelfmarkMeta),
      );
    }
    if (data.containsKey('archive_original_url')) {
      context.handle(
        _archiveOriginalUrlMeta,
        archiveOriginalUrl.isAcceptableOrUnknown(
          data['archive_original_url']!,
          _archiveOriginalUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_archiveOriginalUrlMeta);
    }
    if (data.containsKey('iiif_manifest_url')) {
      context.handle(
        _iiifManifestUrlMeta,
        iiifManifestUrl.isAcceptableOrUnknown(
          data['iiif_manifest_url']!,
          _iiifManifestUrlMeta,
        ),
      );
    }
    if (data.containsKey('license_code')) {
      context.handle(
        _licenseCodeMeta,
        licenseCode.isAcceptableOrUnknown(
          data['license_code']!,
          _licenseCodeMeta,
        ),
      );
    }
    if (data.containsKey('license_url')) {
      context.handle(
        _licenseUrlMeta,
        licenseUrl.isAcceptableOrUnknown(data['license_url']!, _licenseUrlMeta),
      );
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DigitalExemplar map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DigitalExemplar(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manuscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manuscript_id'],
      )!,
      archiveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archive_id'],
      ),
      shelfmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shelfmark'],
      ),
      archiveOriginalUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archive_original_url'],
      )!,
      iiifManifestUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}iiif_manifest_url'],
      ),
      licenseCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_code'],
      ),
      licenseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_url'],
      ),
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $DigitalExemplarsTable createAlias(String alias) {
    return $DigitalExemplarsTable(attachedDatabase, alias);
  }
}

class DigitalExemplar extends DataClass implements Insertable<DigitalExemplar> {
  final String id;
  final String manuscriptId;
  final String? archiveId;
  final String? shelfmark;
  final String archiveOriginalUrl;
  final String? iiifManifestUrl;
  final String? licenseCode;
  final String? licenseUrl;
  final bool isPrimary;
  final String? notes;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const DigitalExemplar({
    required this.id,
    required this.manuscriptId,
    this.archiveId,
    this.shelfmark,
    required this.archiveOriginalUrl,
    this.iiifManifestUrl,
    this.licenseCode,
    this.licenseUrl,
    required this.isPrimary,
    this.notes,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manuscript_id'] = Variable<String>(manuscriptId);
    if (!nullToAbsent || archiveId != null) {
      map['archive_id'] = Variable<String>(archiveId);
    }
    if (!nullToAbsent || shelfmark != null) {
      map['shelfmark'] = Variable<String>(shelfmark);
    }
    map['archive_original_url'] = Variable<String>(archiveOriginalUrl);
    if (!nullToAbsent || iiifManifestUrl != null) {
      map['iiif_manifest_url'] = Variable<String>(iiifManifestUrl);
    }
    if (!nullToAbsent || licenseCode != null) {
      map['license_code'] = Variable<String>(licenseCode);
    }
    if (!nullToAbsent || licenseUrl != null) {
      map['license_url'] = Variable<String>(licenseUrl);
    }
    map['is_primary'] = Variable<bool>(isPrimary);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  DigitalExemplarsCompanion toCompanion(bool nullToAbsent) {
    return DigitalExemplarsCompanion(
      id: Value(id),
      manuscriptId: Value(manuscriptId),
      archiveId: archiveId == null && nullToAbsent
          ? const Value.absent()
          : Value(archiveId),
      shelfmark: shelfmark == null && nullToAbsent
          ? const Value.absent()
          : Value(shelfmark),
      archiveOriginalUrl: Value(archiveOriginalUrl),
      iiifManifestUrl: iiifManifestUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(iiifManifestUrl),
      licenseCode: licenseCode == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseCode),
      licenseUrl: licenseUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseUrl),
      isPrimary: Value(isPrimary),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory DigitalExemplar.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DigitalExemplar(
      id: serializer.fromJson<String>(json['id']),
      manuscriptId: serializer.fromJson<String>(json['manuscriptId']),
      archiveId: serializer.fromJson<String?>(json['archiveId']),
      shelfmark: serializer.fromJson<String?>(json['shelfmark']),
      archiveOriginalUrl: serializer.fromJson<String>(
        json['archiveOriginalUrl'],
      ),
      iiifManifestUrl: serializer.fromJson<String?>(json['iiifManifestUrl']),
      licenseCode: serializer.fromJson<String?>(json['licenseCode']),
      licenseUrl: serializer.fromJson<String?>(json['licenseUrl']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
      notes: serializer.fromJson<String?>(json['notes']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manuscriptId': serializer.toJson<String>(manuscriptId),
      'archiveId': serializer.toJson<String?>(archiveId),
      'shelfmark': serializer.toJson<String?>(shelfmark),
      'archiveOriginalUrl': serializer.toJson<String>(archiveOriginalUrl),
      'iiifManifestUrl': serializer.toJson<String?>(iiifManifestUrl),
      'licenseCode': serializer.toJson<String?>(licenseCode),
      'licenseUrl': serializer.toJson<String?>(licenseUrl),
      'isPrimary': serializer.toJson<bool>(isPrimary),
      'notes': serializer.toJson<String?>(notes),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  DigitalExemplar copyWith({
    String? id,
    String? manuscriptId,
    Value<String?> archiveId = const Value.absent(),
    Value<String?> shelfmark = const Value.absent(),
    String? archiveOriginalUrl,
    Value<String?> iiifManifestUrl = const Value.absent(),
    Value<String?> licenseCode = const Value.absent(),
    Value<String?> licenseUrl = const Value.absent(),
    bool? isPrimary,
    Value<String?> notes = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => DigitalExemplar(
    id: id ?? this.id,
    manuscriptId: manuscriptId ?? this.manuscriptId,
    archiveId: archiveId.present ? archiveId.value : this.archiveId,
    shelfmark: shelfmark.present ? shelfmark.value : this.shelfmark,
    archiveOriginalUrl: archiveOriginalUrl ?? this.archiveOriginalUrl,
    iiifManifestUrl: iiifManifestUrl.present
        ? iiifManifestUrl.value
        : this.iiifManifestUrl,
    licenseCode: licenseCode.present ? licenseCode.value : this.licenseCode,
    licenseUrl: licenseUrl.present ? licenseUrl.value : this.licenseUrl,
    isPrimary: isPrimary ?? this.isPrimary,
    notes: notes.present ? notes.value : this.notes,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  DigitalExemplar copyWithCompanion(DigitalExemplarsCompanion data) {
    return DigitalExemplar(
      id: data.id.present ? data.id.value : this.id,
      manuscriptId: data.manuscriptId.present
          ? data.manuscriptId.value
          : this.manuscriptId,
      archiveId: data.archiveId.present ? data.archiveId.value : this.archiveId,
      shelfmark: data.shelfmark.present ? data.shelfmark.value : this.shelfmark,
      archiveOriginalUrl: data.archiveOriginalUrl.present
          ? data.archiveOriginalUrl.value
          : this.archiveOriginalUrl,
      iiifManifestUrl: data.iiifManifestUrl.present
          ? data.iiifManifestUrl.value
          : this.iiifManifestUrl,
      licenseCode: data.licenseCode.present
          ? data.licenseCode.value
          : this.licenseCode,
      licenseUrl: data.licenseUrl.present
          ? data.licenseUrl.value
          : this.licenseUrl,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
      notes: data.notes.present ? data.notes.value : this.notes,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DigitalExemplar(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('archiveId: $archiveId, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('archiveOriginalUrl: $archiveOriginalUrl, ')
          ..write('iiifManifestUrl: $iiifManifestUrl, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('notes: $notes, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manuscriptId,
    archiveId,
    shelfmark,
    archiveOriginalUrl,
    iiifManifestUrl,
    licenseCode,
    licenseUrl,
    isPrimary,
    notes,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DigitalExemplar &&
          other.id == this.id &&
          other.manuscriptId == this.manuscriptId &&
          other.archiveId == this.archiveId &&
          other.shelfmark == this.shelfmark &&
          other.archiveOriginalUrl == this.archiveOriginalUrl &&
          other.iiifManifestUrl == this.iiifManifestUrl &&
          other.licenseCode == this.licenseCode &&
          other.licenseUrl == this.licenseUrl &&
          other.isPrimary == this.isPrimary &&
          other.notes == this.notes &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class DigitalExemplarsCompanion extends UpdateCompanion<DigitalExemplar> {
  final Value<String> id;
  final Value<String> manuscriptId;
  final Value<String?> archiveId;
  final Value<String?> shelfmark;
  final Value<String> archiveOriginalUrl;
  final Value<String?> iiifManifestUrl;
  final Value<String?> licenseCode;
  final Value<String?> licenseUrl;
  final Value<bool> isPrimary;
  final Value<String?> notes;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const DigitalExemplarsCompanion({
    this.id = const Value.absent(),
    this.manuscriptId = const Value.absent(),
    this.archiveId = const Value.absent(),
    this.shelfmark = const Value.absent(),
    this.archiveOriginalUrl = const Value.absent(),
    this.iiifManifestUrl = const Value.absent(),
    this.licenseCode = const Value.absent(),
    this.licenseUrl = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.notes = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DigitalExemplarsCompanion.insert({
    required String id,
    required String manuscriptId,
    this.archiveId = const Value.absent(),
    this.shelfmark = const Value.absent(),
    required String archiveOriginalUrl,
    this.iiifManifestUrl = const Value.absent(),
    this.licenseCode = const Value.absent(),
    this.licenseUrl = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.notes = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manuscriptId = Value(manuscriptId),
       archiveOriginalUrl = Value(archiveOriginalUrl),
       contentVersion = Value(contentVersion);
  static Insertable<DigitalExemplar> custom({
    Expression<String>? id,
    Expression<String>? manuscriptId,
    Expression<String>? archiveId,
    Expression<String>? shelfmark,
    Expression<String>? archiveOriginalUrl,
    Expression<String>? iiifManifestUrl,
    Expression<String>? licenseCode,
    Expression<String>? licenseUrl,
    Expression<bool>? isPrimary,
    Expression<String>? notes,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manuscriptId != null) 'manuscript_id': manuscriptId,
      if (archiveId != null) 'archive_id': archiveId,
      if (shelfmark != null) 'shelfmark': shelfmark,
      if (archiveOriginalUrl != null)
        'archive_original_url': archiveOriginalUrl,
      if (iiifManifestUrl != null) 'iiif_manifest_url': iiifManifestUrl,
      if (licenseCode != null) 'license_code': licenseCode,
      if (licenseUrl != null) 'license_url': licenseUrl,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (notes != null) 'notes': notes,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DigitalExemplarsCompanion copyWith({
    Value<String>? id,
    Value<String>? manuscriptId,
    Value<String?>? archiveId,
    Value<String?>? shelfmark,
    Value<String>? archiveOriginalUrl,
    Value<String?>? iiifManifestUrl,
    Value<String?>? licenseCode,
    Value<String?>? licenseUrl,
    Value<bool>? isPrimary,
    Value<String?>? notes,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return DigitalExemplarsCompanion(
      id: id ?? this.id,
      manuscriptId: manuscriptId ?? this.manuscriptId,
      archiveId: archiveId ?? this.archiveId,
      shelfmark: shelfmark ?? this.shelfmark,
      archiveOriginalUrl: archiveOriginalUrl ?? this.archiveOriginalUrl,
      iiifManifestUrl: iiifManifestUrl ?? this.iiifManifestUrl,
      licenseCode: licenseCode ?? this.licenseCode,
      licenseUrl: licenseUrl ?? this.licenseUrl,
      isPrimary: isPrimary ?? this.isPrimary,
      notes: notes ?? this.notes,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manuscriptId.present) {
      map['manuscript_id'] = Variable<String>(manuscriptId.value);
    }
    if (archiveId.present) {
      map['archive_id'] = Variable<String>(archiveId.value);
    }
    if (shelfmark.present) {
      map['shelfmark'] = Variable<String>(shelfmark.value);
    }
    if (archiveOriginalUrl.present) {
      map['archive_original_url'] = Variable<String>(archiveOriginalUrl.value);
    }
    if (iiifManifestUrl.present) {
      map['iiif_manifest_url'] = Variable<String>(iiifManifestUrl.value);
    }
    if (licenseCode.present) {
      map['license_code'] = Variable<String>(licenseCode.value);
    }
    if (licenseUrl.present) {
      map['license_url'] = Variable<String>(licenseUrl.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DigitalExemplarsCompanion(')
          ..write('id: $id, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('archiveId: $archiveId, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('archiveOriginalUrl: $archiveOriginalUrl, ')
          ..write('iiifManifestUrl: $iiifManifestUrl, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('notes: $notes, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TechniquesTable extends Techniques
    with TableInfo<$TechniquesTable, Technique> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TechniquesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weaponIdMeta = const VerificationMeta(
    'weaponId',
  );
  @override
  late final GeneratedColumn<String> weaponId = GeneratedColumn<String>(
    'weapon_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalNameMeta = const VerificationMeta(
    'originalName',
  );
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
    'original_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameVariantsMeta = const VerificationMeta(
    'nameVariants',
  );
  @override
  late final GeneratedColumn<String> nameVariants = GeneratedColumn<String>(
    'name_variants',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    weaponId,
    category,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    originalName,
    nameVariants,
    reviewStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'techniques';
  @override
  VerificationContext validateIntegrity(
    Insertable<Technique> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('weapon_id')) {
      context.handle(
        _weaponIdMeta,
        weaponId.isAcceptableOrUnknown(data['weapon_id']!, _weaponIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('original_name')) {
      context.handle(
        _originalNameMeta,
        originalName.isAcceptableOrUnknown(
          data['original_name']!,
          _originalNameMeta,
        ),
      );
    }
    if (data.containsKey('name_variants')) {
      context.handle(
        _nameVariantsMeta,
        nameVariants.isAcceptableOrUnknown(
          data['name_variants']!,
          _nameVariantsMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Technique map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Technique(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      weaponId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weapon_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      originalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_name'],
      ),
      nameVariants: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_variants'],
      ),
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      ),
    );
  }

  @override
  $TechniquesTable createAlias(String alias) {
    return $TechniquesTable(attachedDatabase, alias);
  }
}

class Technique extends DataClass implements Insertable<Technique> {
  final String id;
  final String? weaponId;
  final String category;
  final String slug;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final String? originalName;
  final String? nameVariants;
  final String? reviewStatus;
  const Technique({
    required this.id,
    this.weaponId,
    required this.category,
    required this.slug,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    this.originalName,
    this.nameVariants,
    this.reviewStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || weaponId != null) {
      map['weapon_id'] = Variable<String>(weaponId);
    }
    map['category'] = Variable<String>(category);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    if (!nullToAbsent || originalName != null) {
      map['original_name'] = Variable<String>(originalName);
    }
    if (!nullToAbsent || nameVariants != null) {
      map['name_variants'] = Variable<String>(nameVariants);
    }
    if (!nullToAbsent || reviewStatus != null) {
      map['review_status'] = Variable<String>(reviewStatus);
    }
    return map;
  }

  TechniquesCompanion toCompanion(bool nullToAbsent) {
    return TechniquesCompanion(
      id: Value(id),
      weaponId: weaponId == null && nullToAbsent
          ? const Value.absent()
          : Value(weaponId),
      category: Value(category),
      slug: Value(slug),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      originalName: originalName == null && nullToAbsent
          ? const Value.absent()
          : Value(originalName),
      nameVariants: nameVariants == null && nullToAbsent
          ? const Value.absent()
          : Value(nameVariants),
      reviewStatus: reviewStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewStatus),
    );
  }

  factory Technique.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Technique(
      id: serializer.fromJson<String>(json['id']),
      weaponId: serializer.fromJson<String?>(json['weaponId']),
      category: serializer.fromJson<String>(json['category']),
      slug: serializer.fromJson<String>(json['slug']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      originalName: serializer.fromJson<String?>(json['originalName']),
      nameVariants: serializer.fromJson<String?>(json['nameVariants']),
      reviewStatus: serializer.fromJson<String?>(json['reviewStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'weaponId': serializer.toJson<String?>(weaponId),
      'category': serializer.toJson<String>(category),
      'slug': serializer.toJson<String>(slug),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'originalName': serializer.toJson<String?>(originalName),
      'nameVariants': serializer.toJson<String?>(nameVariants),
      'reviewStatus': serializer.toJson<String?>(reviewStatus),
    };
  }

  Technique copyWith({
    String? id,
    Value<String?> weaponId = const Value.absent(),
    String? category,
    String? slug,
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    Value<String?> originalName = const Value.absent(),
    Value<String?> nameVariants = const Value.absent(),
    Value<String?> reviewStatus = const Value.absent(),
  }) => Technique(
    id: id ?? this.id,
    weaponId: weaponId.present ? weaponId.value : this.weaponId,
    category: category ?? this.category,
    slug: slug ?? this.slug,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    originalName: originalName.present ? originalName.value : this.originalName,
    nameVariants: nameVariants.present ? nameVariants.value : this.nameVariants,
    reviewStatus: reviewStatus.present ? reviewStatus.value : this.reviewStatus,
  );
  Technique copyWithCompanion(TechniquesCompanion data) {
    return Technique(
      id: data.id.present ? data.id.value : this.id,
      weaponId: data.weaponId.present ? data.weaponId.value : this.weaponId,
      category: data.category.present ? data.category.value : this.category,
      slug: data.slug.present ? data.slug.value : this.slug,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      nameVariants: data.nameVariants.present
          ? data.nameVariants.value
          : this.nameVariants,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Technique(')
          ..write('id: $id, ')
          ..write('weaponId: $weaponId, ')
          ..write('category: $category, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('originalName: $originalName, ')
          ..write('nameVariants: $nameVariants, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    weaponId,
    category,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    originalName,
    nameVariants,
    reviewStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Technique &&
          other.id == this.id &&
          other.weaponId == this.weaponId &&
          other.category == this.category &&
          other.slug == this.slug &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.originalName == this.originalName &&
          other.nameVariants == this.nameVariants &&
          other.reviewStatus == this.reviewStatus);
}

class TechniquesCompanion extends UpdateCompanion<Technique> {
  final Value<String> id;
  final Value<String?> weaponId;
  final Value<String> category;
  final Value<String> slug;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<String?> originalName;
  final Value<String?> nameVariants;
  final Value<String?> reviewStatus;
  final Value<int> rowid;
  const TechniquesCompanion({
    this.id = const Value.absent(),
    this.weaponId = const Value.absent(),
    this.category = const Value.absent(),
    this.slug = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.originalName = const Value.absent(),
    this.nameVariants = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TechniquesCompanion.insert({
    required String id,
    this.weaponId = const Value.absent(),
    required String category,
    required String slug,
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.originalName = const Value.absent(),
    this.nameVariants = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       category = Value(category),
       slug = Value(slug),
       contentVersion = Value(contentVersion);
  static Insertable<Technique> custom({
    Expression<String>? id,
    Expression<String>? weaponId,
    Expression<String>? category,
    Expression<String>? slug,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<String>? originalName,
    Expression<String>? nameVariants,
    Expression<String>? reviewStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weaponId != null) 'weapon_id': weaponId,
      if (category != null) 'category': category,
      if (slug != null) 'slug': slug,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (originalName != null) 'original_name': originalName,
      if (nameVariants != null) 'name_variants': nameVariants,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TechniquesCompanion copyWith({
    Value<String>? id,
    Value<String?>? weaponId,
    Value<String>? category,
    Value<String>? slug,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<String?>? originalName,
    Value<String?>? nameVariants,
    Value<String?>? reviewStatus,
    Value<int>? rowid,
  }) {
    return TechniquesCompanion(
      id: id ?? this.id,
      weaponId: weaponId ?? this.weaponId,
      category: category ?? this.category,
      slug: slug ?? this.slug,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      originalName: originalName ?? this.originalName,
      nameVariants: nameVariants ?? this.nameVariants,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (weaponId.present) {
      map['weapon_id'] = Variable<String>(weaponId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (nameVariants.present) {
      map['name_variants'] = Variable<String>(nameVariants.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TechniquesCompanion(')
          ..write('id: $id, ')
          ..write('weaponId: $weaponId, ')
          ..write('category: $category, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('originalName: $originalName, ')
          ..write('nameVariants: $nameVariants, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TechniqueTranslationsTable extends TechniqueTranslations
    with TableInfo<$TechniqueTranslationsTable, TechniqueTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TechniqueTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _techniqueIdMeta = const VerificationMeta(
    'techniqueId',
  );
  @override
  late final GeneratedColumn<String> techniqueId = GeneratedColumn<String>(
    'technique_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isAiGeneratedMeta = const VerificationMeta(
    'isAiGenerated',
  );
  @override
  late final GeneratedColumn<bool> isAiGenerated = GeneratedColumn<bool>(
    'is_ai_generated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ai_generated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generatorMeta = const VerificationMeta(
    'generator',
  );
  @override
  late final GeneratedColumn<String> generator = GeneratedColumn<String>(
    'generator',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    techniqueId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
    label,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'technique_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<TechniqueTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('technique_id')) {
      context.handle(
        _techniqueIdMeta,
        techniqueId.isAcceptableOrUnknown(
          data['technique_id']!,
          _techniqueIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_techniqueIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('is_ai_generated')) {
      context.handle(
        _isAiGeneratedMeta,
        isAiGenerated.isAcceptableOrUnknown(
          data['is_ai_generated']!,
          _isAiGeneratedMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    if (data.containsKey('generator')) {
      context.handle(
        _generatorMeta,
        generator.isAcceptableOrUnknown(data['generator']!, _generatorMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TechniqueTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TechniqueTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      techniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}technique_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      isAiGenerated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ai_generated'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      ),
      generator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generator'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
    );
  }

  @override
  $TechniqueTranslationsTable createAlias(String alias) {
    return $TechniqueTranslationsTable(attachedDatabase, alias);
  }
}

class TechniqueTranslation extends DataClass
    implements Insertable<TechniqueTranslation> {
  final String id;
  final String techniqueId;
  final String lang;
  final String name;
  final String? description;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? generator;
  final String? label;
  const TechniqueTranslation({
    required this.id,
    required this.techniqueId,
    required this.lang,
    required this.name,
    this.description,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    required this.isAiGenerated,
    this.reviewStatus,
    this.generator,
    this.label,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['technique_id'] = Variable<String>(techniqueId);
    map['lang'] = Variable<String>(lang);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    map['is_ai_generated'] = Variable<bool>(isAiGenerated);
    if (!nullToAbsent || reviewStatus != null) {
      map['review_status'] = Variable<String>(reviewStatus);
    }
    if (!nullToAbsent || generator != null) {
      map['generator'] = Variable<String>(generator);
    }
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    return map;
  }

  TechniqueTranslationsCompanion toCompanion(bool nullToAbsent) {
    return TechniqueTranslationsCompanion(
      id: Value(id),
      techniqueId: Value(techniqueId),
      lang: Value(lang),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      isAiGenerated: Value(isAiGenerated),
      reviewStatus: reviewStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewStatus),
      generator: generator == null && nullToAbsent
          ? const Value.absent()
          : Value(generator),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
    );
  }

  factory TechniqueTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TechniqueTranslation(
      id: serializer.fromJson<String>(json['id']),
      techniqueId: serializer.fromJson<String>(json['techniqueId']),
      lang: serializer.fromJson<String>(json['lang']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      isAiGenerated: serializer.fromJson<bool>(json['isAiGenerated']),
      reviewStatus: serializer.fromJson<String?>(json['reviewStatus']),
      generator: serializer.fromJson<String?>(json['generator']),
      label: serializer.fromJson<String?>(json['label']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'techniqueId': serializer.toJson<String>(techniqueId),
      'lang': serializer.toJson<String>(lang),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'isAiGenerated': serializer.toJson<bool>(isAiGenerated),
      'reviewStatus': serializer.toJson<String?>(reviewStatus),
      'generator': serializer.toJson<String?>(generator),
      'label': serializer.toJson<String?>(label),
    };
  }

  TechniqueTranslation copyWith({
    String? id,
    String? techniqueId,
    String? lang,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    bool? isAiGenerated,
    Value<String?> reviewStatus = const Value.absent(),
    Value<String?> generator = const Value.absent(),
    Value<String?> label = const Value.absent(),
  }) => TechniqueTranslation(
    id: id ?? this.id,
    techniqueId: techniqueId ?? this.techniqueId,
    lang: lang ?? this.lang,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    isAiGenerated: isAiGenerated ?? this.isAiGenerated,
    reviewStatus: reviewStatus.present ? reviewStatus.value : this.reviewStatus,
    generator: generator.present ? generator.value : this.generator,
    label: label.present ? label.value : this.label,
  );
  TechniqueTranslation copyWithCompanion(TechniqueTranslationsCompanion data) {
    return TechniqueTranslation(
      id: data.id.present ? data.id.value : this.id,
      techniqueId: data.techniqueId.present
          ? data.techniqueId.value
          : this.techniqueId,
      lang: data.lang.present ? data.lang.value : this.lang,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      isAiGenerated: data.isAiGenerated.present
          ? data.isAiGenerated.value
          : this.isAiGenerated,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      generator: data.generator.present ? data.generator.value : this.generator,
      label: data.label.present ? data.label.value : this.label,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TechniqueTranslation(')
          ..write('id: $id, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator, ')
          ..write('label: $label')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    techniqueId,
    lang,
    name,
    description,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
    label,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TechniqueTranslation &&
          other.id == this.id &&
          other.techniqueId == this.techniqueId &&
          other.lang == this.lang &&
          other.name == this.name &&
          other.description == this.description &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.isAiGenerated == this.isAiGenerated &&
          other.reviewStatus == this.reviewStatus &&
          other.generator == this.generator &&
          other.label == this.label);
}

class TechniqueTranslationsCompanion
    extends UpdateCompanion<TechniqueTranslation> {
  final Value<String> id;
  final Value<String> techniqueId;
  final Value<String> lang;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<bool> isAiGenerated;
  final Value<String?> reviewStatus;
  final Value<String?> generator;
  final Value<String?> label;
  final Value<int> rowid;
  const TechniqueTranslationsCompanion({
    this.id = const Value.absent(),
    this.techniqueId = const Value.absent(),
    this.lang = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.label = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TechniqueTranslationsCompanion.insert({
    required String id,
    required String techniqueId,
    required String lang,
    required String name,
    this.description = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.label = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       techniqueId = Value(techniqueId),
       lang = Value(lang),
       name = Value(name),
       contentVersion = Value(contentVersion);
  static Insertable<TechniqueTranslation> custom({
    Expression<String>? id,
    Expression<String>? techniqueId,
    Expression<String>? lang,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<bool>? isAiGenerated,
    Expression<String>? reviewStatus,
    Expression<String>? generator,
    Expression<String>? label,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (techniqueId != null) 'technique_id': techniqueId,
      if (lang != null) 'lang': lang,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (isAiGenerated != null) 'is_ai_generated': isAiGenerated,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (generator != null) 'generator': generator,
      if (label != null) 'label': label,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TechniqueTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? techniqueId,
    Value<String>? lang,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<bool>? isAiGenerated,
    Value<String?>? reviewStatus,
    Value<String?>? generator,
    Value<String?>? label,
    Value<int>? rowid,
  }) {
    return TechniqueTranslationsCompanion(
      id: id ?? this.id,
      techniqueId: techniqueId ?? this.techniqueId,
      lang: lang ?? this.lang,
      name: name ?? this.name,
      description: description ?? this.description,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      generator: generator ?? this.generator,
      label: label ?? this.label,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (techniqueId.present) {
      map['technique_id'] = Variable<String>(techniqueId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (isAiGenerated.present) {
      map['is_ai_generated'] = Variable<bool>(isAiGenerated.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (generator.present) {
      map['generator'] = Variable<String>(generator.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TechniqueTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('lang: $lang, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator, ')
          ..write('label: $label, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TechniqueSourcesTable extends TechniqueSources
    with TableInfo<$TechniqueSourcesTable, TechniqueSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TechniqueSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _techniqueIdMeta = const VerificationMeta(
    'techniqueId',
  );
  @override
  late final GeneratedColumn<String> techniqueId = GeneratedColumn<String>(
    'technique_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passageIdMeta = const VerificationMeta(
    'passageId',
  );
  @override
  late final GeneratedColumn<String> passageId = GeneratedColumn<String>(
    'passage_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pageIdMeta = const VerificationMeta('pageId');
  @override
  late final GeneratedColumn<String> pageId = GeneratedColumn<String>(
    'page_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    techniqueId,
    passageId,
    pageId,
    note,
    createdAt,
    updatedAt,
    contentVersion,
    role,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'technique_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<TechniqueSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('technique_id')) {
      context.handle(
        _techniqueIdMeta,
        techniqueId.isAcceptableOrUnknown(
          data['technique_id']!,
          _techniqueIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_techniqueIdMeta);
    }
    if (data.containsKey('passage_id')) {
      context.handle(
        _passageIdMeta,
        passageId.isAcceptableOrUnknown(data['passage_id']!, _passageIdMeta),
      );
    }
    if (data.containsKey('page_id')) {
      context.handle(
        _pageIdMeta,
        pageId.isAcceptableOrUnknown(data['page_id']!, _pageIdMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TechniqueSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TechniqueSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      techniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}technique_id'],
      )!,
      passageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}passage_id'],
      ),
      pageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}page_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      ),
    );
  }

  @override
  $TechniqueSourcesTable createAlias(String alias) {
    return $TechniqueSourcesTable(attachedDatabase, alias);
  }
}

class TechniqueSource extends DataClass implements Insertable<TechniqueSource> {
  final String id;
  final String techniqueId;
  final String? passageId;
  final String? pageId;
  final String? note;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final String? role;
  const TechniqueSource({
    required this.id,
    required this.techniqueId,
    this.passageId,
    this.pageId,
    this.note,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    this.role,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['technique_id'] = Variable<String>(techniqueId);
    if (!nullToAbsent || passageId != null) {
      map['passage_id'] = Variable<String>(passageId);
    }
    if (!nullToAbsent || pageId != null) {
      map['page_id'] = Variable<String>(pageId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    if (!nullToAbsent || role != null) {
      map['role'] = Variable<String>(role);
    }
    return map;
  }

  TechniqueSourcesCompanion toCompanion(bool nullToAbsent) {
    return TechniqueSourcesCompanion(
      id: Value(id),
      techniqueId: Value(techniqueId),
      passageId: passageId == null && nullToAbsent
          ? const Value.absent()
          : Value(passageId),
      pageId: pageId == null && nullToAbsent
          ? const Value.absent()
          : Value(pageId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      role: role == null && nullToAbsent ? const Value.absent() : Value(role),
    );
  }

  factory TechniqueSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TechniqueSource(
      id: serializer.fromJson<String>(json['id']),
      techniqueId: serializer.fromJson<String>(json['techniqueId']),
      passageId: serializer.fromJson<String?>(json['passageId']),
      pageId: serializer.fromJson<String?>(json['pageId']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      role: serializer.fromJson<String?>(json['role']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'techniqueId': serializer.toJson<String>(techniqueId),
      'passageId': serializer.toJson<String?>(passageId),
      'pageId': serializer.toJson<String?>(pageId),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'role': serializer.toJson<String?>(role),
    };
  }

  TechniqueSource copyWith({
    String? id,
    String? techniqueId,
    Value<String?> passageId = const Value.absent(),
    Value<String?> pageId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    Value<String?> role = const Value.absent(),
  }) => TechniqueSource(
    id: id ?? this.id,
    techniqueId: techniqueId ?? this.techniqueId,
    passageId: passageId.present ? passageId.value : this.passageId,
    pageId: pageId.present ? pageId.value : this.pageId,
    note: note.present ? note.value : this.note,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    role: role.present ? role.value : this.role,
  );
  TechniqueSource copyWithCompanion(TechniqueSourcesCompanion data) {
    return TechniqueSource(
      id: data.id.present ? data.id.value : this.id,
      techniqueId: data.techniqueId.present
          ? data.techniqueId.value
          : this.techniqueId,
      passageId: data.passageId.present ? data.passageId.value : this.passageId,
      pageId: data.pageId.present ? data.pageId.value : this.pageId,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      role: data.role.present ? data.role.value : this.role,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TechniqueSource(')
          ..write('id: $id, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('passageId: $passageId, ')
          ..write('pageId: $pageId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('role: $role')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    techniqueId,
    passageId,
    pageId,
    note,
    createdAt,
    updatedAt,
    contentVersion,
    role,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TechniqueSource &&
          other.id == this.id &&
          other.techniqueId == this.techniqueId &&
          other.passageId == this.passageId &&
          other.pageId == this.pageId &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.role == this.role);
}

class TechniqueSourcesCompanion extends UpdateCompanion<TechniqueSource> {
  final Value<String> id;
  final Value<String> techniqueId;
  final Value<String?> passageId;
  final Value<String?> pageId;
  final Value<String?> note;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<String?> role;
  final Value<int> rowid;
  const TechniqueSourcesCompanion({
    this.id = const Value.absent(),
    this.techniqueId = const Value.absent(),
    this.passageId = const Value.absent(),
    this.pageId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.role = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TechniqueSourcesCompanion.insert({
    required String id,
    required String techniqueId,
    this.passageId = const Value.absent(),
    this.pageId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.role = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       techniqueId = Value(techniqueId),
       contentVersion = Value(contentVersion);
  static Insertable<TechniqueSource> custom({
    Expression<String>? id,
    Expression<String>? techniqueId,
    Expression<String>? passageId,
    Expression<String>? pageId,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<String>? role,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (techniqueId != null) 'technique_id': techniqueId,
      if (passageId != null) 'passage_id': passageId,
      if (pageId != null) 'page_id': pageId,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (role != null) 'role': role,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TechniqueSourcesCompanion copyWith({
    Value<String>? id,
    Value<String>? techniqueId,
    Value<String?>? passageId,
    Value<String?>? pageId,
    Value<String?>? note,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<String?>? role,
    Value<int>? rowid,
  }) {
    return TechniqueSourcesCompanion(
      id: id ?? this.id,
      techniqueId: techniqueId ?? this.techniqueId,
      passageId: passageId ?? this.passageId,
      pageId: pageId ?? this.pageId,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      role: role ?? this.role,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (techniqueId.present) {
      map['technique_id'] = Variable<String>(techniqueId.value);
    }
    if (passageId.present) {
      map['passage_id'] = Variable<String>(passageId.value);
    }
    if (pageId.present) {
      map['page_id'] = Variable<String>(pageId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TechniqueSourcesCompanion(')
          ..write('id: $id, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('passageId: $passageId, ')
          ..write('pageId: $pageId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('role: $role, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossaryTermsTable extends GlossaryTerms
    with TableInfo<$GlossaryTermsTable, GlossaryTerm> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossaryTermsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalNameMeta = const VerificationMeta(
    'originalName',
  );
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
    'original_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    originalName,
    reviewStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossary_terms';
  @override
  VerificationContext validateIntegrity(
    Insertable<GlossaryTerm> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('original_name')) {
      context.handle(
        _originalNameMeta,
        originalName.isAcceptableOrUnknown(
          data['original_name']!,
          _originalNameMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GlossaryTerm map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlossaryTerm(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      originalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_name'],
      ),
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      ),
    );
  }

  @override
  $GlossaryTermsTable createAlias(String alias) {
    return $GlossaryTermsTable(attachedDatabase, alias);
  }
}

class GlossaryTerm extends DataClass implements Insertable<GlossaryTerm> {
  final String id;
  final String slug;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final String? originalName;
  final String? reviewStatus;
  const GlossaryTerm({
    required this.id,
    required this.slug,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    this.originalName,
    this.reviewStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    if (!nullToAbsent || originalName != null) {
      map['original_name'] = Variable<String>(originalName);
    }
    if (!nullToAbsent || reviewStatus != null) {
      map['review_status'] = Variable<String>(reviewStatus);
    }
    return map;
  }

  GlossaryTermsCompanion toCompanion(bool nullToAbsent) {
    return GlossaryTermsCompanion(
      id: Value(id),
      slug: Value(slug),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      originalName: originalName == null && nullToAbsent
          ? const Value.absent()
          : Value(originalName),
      reviewStatus: reviewStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewStatus),
    );
  }

  factory GlossaryTerm.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlossaryTerm(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      originalName: serializer.fromJson<String?>(json['originalName']),
      reviewStatus: serializer.fromJson<String?>(json['reviewStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'originalName': serializer.toJson<String?>(originalName),
      'reviewStatus': serializer.toJson<String?>(reviewStatus),
    };
  }

  GlossaryTerm copyWith({
    String? id,
    String? slug,
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    Value<String?> originalName = const Value.absent(),
    Value<String?> reviewStatus = const Value.absent(),
  }) => GlossaryTerm(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    originalName: originalName.present ? originalName.value : this.originalName,
    reviewStatus: reviewStatus.present ? reviewStatus.value : this.reviewStatus,
  );
  GlossaryTerm copyWithCompanion(GlossaryTermsCompanion data) {
    return GlossaryTerm(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTerm(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('originalName: $originalName, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    originalName,
    reviewStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlossaryTerm &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.originalName == this.originalName &&
          other.reviewStatus == this.reviewStatus);
}

class GlossaryTermsCompanion extends UpdateCompanion<GlossaryTerm> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<String?> originalName;
  final Value<String?> reviewStatus;
  final Value<int> rowid;
  const GlossaryTermsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.originalName = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossaryTermsCompanion.insert({
    required String id,
    required String slug,
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.originalName = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       contentVersion = Value(contentVersion);
  static Insertable<GlossaryTerm> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<String>? originalName,
    Expression<String>? reviewStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (originalName != null) 'original_name': originalName,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossaryTermsCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<String?>? originalName,
    Value<String?>? reviewStatus,
    Value<int>? rowid,
  }) {
    return GlossaryTermsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      originalName: originalName ?? this.originalName,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTermsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('originalName: $originalName, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossaryTranslationsTable extends GlossaryTranslations
    with TableInfo<$GlossaryTranslationsTable, GlossaryTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossaryTranslationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termIdMeta = const VerificationMeta('termId');
  @override
  late final GeneratedColumn<String> termId = GeneratedColumn<String>(
    'term_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termMeta = const VerificationMeta('term');
  @override
  late final GeneratedColumn<String> term = GeneratedColumn<String>(
    'term',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isAiGeneratedMeta = const VerificationMeta(
    'isAiGenerated',
  );
  @override
  late final GeneratedColumn<bool> isAiGenerated = GeneratedColumn<bool>(
    'is_ai_generated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ai_generated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generatorMeta = const VerificationMeta(
    'generator',
  );
  @override
  late final GeneratedColumn<String> generator = GeneratedColumn<String>(
    'generator',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    termId,
    lang,
    term,
    definition,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
    label,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossary_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<GlossaryTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('term_id')) {
      context.handle(
        _termIdMeta,
        termId.isAcceptableOrUnknown(data['term_id']!, _termIdMeta),
      );
    } else if (isInserting) {
      context.missing(_termIdMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('term')) {
      context.handle(
        _termMeta,
        term.isAcceptableOrUnknown(data['term']!, _termMeta),
      );
    } else if (isInserting) {
      context.missing(_termMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    if (data.containsKey('is_ai_generated')) {
      context.handle(
        _isAiGeneratedMeta,
        isAiGenerated.isAcceptableOrUnknown(
          data['is_ai_generated']!,
          _isAiGeneratedMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    if (data.containsKey('generator')) {
      context.handle(
        _generatorMeta,
        generator.isAcceptableOrUnknown(data['generator']!, _generatorMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GlossaryTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlossaryTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      termId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}term_id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      term: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}term'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      isAiGenerated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ai_generated'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      ),
      generator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generator'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
    );
  }

  @override
  $GlossaryTranslationsTable createAlias(String alias) {
    return $GlossaryTranslationsTable(attachedDatabase, alias);
  }
}

class GlossaryTranslation extends DataClass
    implements Insertable<GlossaryTranslation> {
  final String id;
  final String termId;
  final String lang;
  final String term;
  final String? definition;
  final String? attributionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? generator;
  final String? label;
  const GlossaryTranslation({
    required this.id,
    required this.termId,
    required this.lang,
    required this.term,
    this.definition,
    this.attributionId,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
    required this.isAiGenerated,
    this.reviewStatus,
    this.generator,
    this.label,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['term_id'] = Variable<String>(termId);
    map['lang'] = Variable<String>(lang);
    map['term'] = Variable<String>(term);
    if (!nullToAbsent || definition != null) {
      map['definition'] = Variable<String>(definition);
    }
    if (!nullToAbsent || attributionId != null) {
      map['attribution_id'] = Variable<String>(attributionId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    map['is_ai_generated'] = Variable<bool>(isAiGenerated);
    if (!nullToAbsent || reviewStatus != null) {
      map['review_status'] = Variable<String>(reviewStatus);
    }
    if (!nullToAbsent || generator != null) {
      map['generator'] = Variable<String>(generator);
    }
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    return map;
  }

  GlossaryTranslationsCompanion toCompanion(bool nullToAbsent) {
    return GlossaryTranslationsCompanion(
      id: Value(id),
      termId: Value(termId),
      lang: Value(lang),
      term: Value(term),
      definition: definition == null && nullToAbsent
          ? const Value.absent()
          : Value(definition),
      attributionId: attributionId == null && nullToAbsent
          ? const Value.absent()
          : Value(attributionId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
      isAiGenerated: Value(isAiGenerated),
      reviewStatus: reviewStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewStatus),
      generator: generator == null && nullToAbsent
          ? const Value.absent()
          : Value(generator),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
    );
  }

  factory GlossaryTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlossaryTranslation(
      id: serializer.fromJson<String>(json['id']),
      termId: serializer.fromJson<String>(json['termId']),
      lang: serializer.fromJson<String>(json['lang']),
      term: serializer.fromJson<String>(json['term']),
      definition: serializer.fromJson<String?>(json['definition']),
      attributionId: serializer.fromJson<String?>(json['attributionId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      isAiGenerated: serializer.fromJson<bool>(json['isAiGenerated']),
      reviewStatus: serializer.fromJson<String?>(json['reviewStatus']),
      generator: serializer.fromJson<String?>(json['generator']),
      label: serializer.fromJson<String?>(json['label']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'termId': serializer.toJson<String>(termId),
      'lang': serializer.toJson<String>(lang),
      'term': serializer.toJson<String>(term),
      'definition': serializer.toJson<String?>(definition),
      'attributionId': serializer.toJson<String?>(attributionId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'isAiGenerated': serializer.toJson<bool>(isAiGenerated),
      'reviewStatus': serializer.toJson<String?>(reviewStatus),
      'generator': serializer.toJson<String?>(generator),
      'label': serializer.toJson<String?>(label),
    };
  }

  GlossaryTranslation copyWith({
    String? id,
    String? termId,
    String? lang,
    String? term,
    Value<String?> definition = const Value.absent(),
    Value<String?> attributionId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
    bool? isAiGenerated,
    Value<String?> reviewStatus = const Value.absent(),
    Value<String?> generator = const Value.absent(),
    Value<String?> label = const Value.absent(),
  }) => GlossaryTranslation(
    id: id ?? this.id,
    termId: termId ?? this.termId,
    lang: lang ?? this.lang,
    term: term ?? this.term,
    definition: definition.present ? definition.value : this.definition,
    attributionId: attributionId.present
        ? attributionId.value
        : this.attributionId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
    isAiGenerated: isAiGenerated ?? this.isAiGenerated,
    reviewStatus: reviewStatus.present ? reviewStatus.value : this.reviewStatus,
    generator: generator.present ? generator.value : this.generator,
    label: label.present ? label.value : this.label,
  );
  GlossaryTranslation copyWithCompanion(GlossaryTranslationsCompanion data) {
    return GlossaryTranslation(
      id: data.id.present ? data.id.value : this.id,
      termId: data.termId.present ? data.termId.value : this.termId,
      lang: data.lang.present ? data.lang.value : this.lang,
      term: data.term.present ? data.term.value : this.term,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      isAiGenerated: data.isAiGenerated.present
          ? data.isAiGenerated.value
          : this.isAiGenerated,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      generator: data.generator.present ? data.generator.value : this.generator,
      label: data.label.present ? data.label.value : this.label,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTranslation(')
          ..write('id: $id, ')
          ..write('termId: $termId, ')
          ..write('lang: $lang, ')
          ..write('term: $term, ')
          ..write('definition: $definition, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator, ')
          ..write('label: $label')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    termId,
    lang,
    term,
    definition,
    attributionId,
    createdAt,
    updatedAt,
    contentVersion,
    isAiGenerated,
    reviewStatus,
    generator,
    label,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlossaryTranslation &&
          other.id == this.id &&
          other.termId == this.termId &&
          other.lang == this.lang &&
          other.term == this.term &&
          other.definition == this.definition &&
          other.attributionId == this.attributionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion &&
          other.isAiGenerated == this.isAiGenerated &&
          other.reviewStatus == this.reviewStatus &&
          other.generator == this.generator &&
          other.label == this.label);
}

class GlossaryTranslationsCompanion
    extends UpdateCompanion<GlossaryTranslation> {
  final Value<String> id;
  final Value<String> termId;
  final Value<String> lang;
  final Value<String> term;
  final Value<String?> definition;
  final Value<String?> attributionId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<bool> isAiGenerated;
  final Value<String?> reviewStatus;
  final Value<String?> generator;
  final Value<String?> label;
  final Value<int> rowid;
  const GlossaryTranslationsCompanion({
    this.id = const Value.absent(),
    this.termId = const Value.absent(),
    this.lang = const Value.absent(),
    this.term = const Value.absent(),
    this.definition = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.label = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossaryTranslationsCompanion.insert({
    required String id,
    required String termId,
    required String lang,
    required String term,
    this.definition = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.isAiGenerated = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.generator = const Value.absent(),
    this.label = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       termId = Value(termId),
       lang = Value(lang),
       term = Value(term),
       contentVersion = Value(contentVersion);
  static Insertable<GlossaryTranslation> custom({
    Expression<String>? id,
    Expression<String>? termId,
    Expression<String>? lang,
    Expression<String>? term,
    Expression<String>? definition,
    Expression<String>? attributionId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<bool>? isAiGenerated,
    Expression<String>? reviewStatus,
    Expression<String>? generator,
    Expression<String>? label,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (termId != null) 'term_id': termId,
      if (lang != null) 'lang': lang,
      if (term != null) 'term': term,
      if (definition != null) 'definition': definition,
      if (attributionId != null) 'attribution_id': attributionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (isAiGenerated != null) 'is_ai_generated': isAiGenerated,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (generator != null) 'generator': generator,
      if (label != null) 'label': label,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossaryTranslationsCompanion copyWith({
    Value<String>? id,
    Value<String>? termId,
    Value<String>? lang,
    Value<String>? term,
    Value<String?>? definition,
    Value<String?>? attributionId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<bool>? isAiGenerated,
    Value<String?>? reviewStatus,
    Value<String?>? generator,
    Value<String?>? label,
    Value<int>? rowid,
  }) {
    return GlossaryTranslationsCompanion(
      id: id ?? this.id,
      termId: termId ?? this.termId,
      lang: lang ?? this.lang,
      term: term ?? this.term,
      definition: definition ?? this.definition,
      attributionId: attributionId ?? this.attributionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      generator: generator ?? this.generator,
      label: label ?? this.label,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (termId.present) {
      map['term_id'] = Variable<String>(termId.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (term.present) {
      map['term'] = Variable<String>(term.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (isAiGenerated.present) {
      map['is_ai_generated'] = Variable<bool>(isAiGenerated.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (generator.present) {
      map['generator'] = Variable<String>(generator.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('termId: $termId, ')
          ..write('lang: $lang, ')
          ..write('term: $term, ')
          ..write('definition: $definition, ')
          ..write('attributionId: $attributionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isAiGenerated: $isAiGenerated, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('generator: $generator, ')
          ..write('label: $label, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImagesTable extends Images with TableInfo<$ImagesTable, Image> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archiveIdMeta = const VerificationMeta(
    'archiveId',
  );
  @override
  late final GeneratedColumn<String> archiveId = GeneratedColumn<String>(
    'archive_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manuscriptIdMeta = const VerificationMeta(
    'manuscriptId',
  );
  @override
  late final GeneratedColumn<String> manuscriptId = GeneratedColumn<String>(
    'manuscript_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shelfmarkMeta = const VerificationMeta(
    'shelfmark',
  );
  @override
  late final GeneratedColumn<String> shelfmark = GeneratedColumn<String>(
    'shelfmark',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folioMeta = const VerificationMeta('folio');
  @override
  late final GeneratedColumn<String> folio = GeneratedColumn<String>(
    'folio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iiifSourceUrlMeta = const VerificationMeta(
    'iiifSourceUrl',
  );
  @override
  late final GeneratedColumn<String> iiifSourceUrl = GeneratedColumn<String>(
    'iiif_source_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _viewerUrlMeta = const VerificationMeta(
    'viewerUrl',
  );
  @override
  late final GeneratedColumn<String> viewerUrl = GeneratedColumn<String>(
    'viewer_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseCodeMeta = const VerificationMeta(
    'licenseCode',
  );
  @override
  late final GeneratedColumn<String> licenseCode = GeneratedColumn<String>(
    'license_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseUrlMeta = const VerificationMeta(
    'licenseUrl',
  );
  @override
  late final GeneratedColumn<String> licenseUrl = GeneratedColumn<String>(
    'license_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionIdMeta = const VerificationMeta(
    'attributionId',
  );
  @override
  late final GeneratedColumn<String> attributionId = GeneratedColumn<String>(
    'attribution_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storagePathMeta = const VerificationMeta(
    'storagePath',
  );
  @override
  late final GeneratedColumn<String> storagePath = GeneratedColumn<String>(
    'storage_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicUrlMeta = const VerificationMeta(
    'publicUrl',
  );
  @override
  late final GeneratedColumn<String> publicUrl = GeneratedColumn<String>(
    'public_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<int> bytes = GeneratedColumn<int>(
    'bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    archiveId,
    manuscriptId,
    shelfmark,
    folio,
    label,
    iiifSourceUrl,
    viewerUrl,
    licenseCode,
    licenseUrl,
    attributionId,
    storagePath,
    publicUrl,
    mimeType,
    width,
    height,
    bytes,
    notes,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'images';
  @override
  VerificationContext validateIntegrity(
    Insertable<Image> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('archive_id')) {
      context.handle(
        _archiveIdMeta,
        archiveId.isAcceptableOrUnknown(data['archive_id']!, _archiveIdMeta),
      );
    } else if (isInserting) {
      context.missing(_archiveIdMeta);
    }
    if (data.containsKey('manuscript_id')) {
      context.handle(
        _manuscriptIdMeta,
        manuscriptId.isAcceptableOrUnknown(
          data['manuscript_id']!,
          _manuscriptIdMeta,
        ),
      );
    }
    if (data.containsKey('shelfmark')) {
      context.handle(
        _shelfmarkMeta,
        shelfmark.isAcceptableOrUnknown(data['shelfmark']!, _shelfmarkMeta),
      );
    } else if (isInserting) {
      context.missing(_shelfmarkMeta);
    }
    if (data.containsKey('folio')) {
      context.handle(
        _folioMeta,
        folio.isAcceptableOrUnknown(data['folio']!, _folioMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('iiif_source_url')) {
      context.handle(
        _iiifSourceUrlMeta,
        iiifSourceUrl.isAcceptableOrUnknown(
          data['iiif_source_url']!,
          _iiifSourceUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_iiifSourceUrlMeta);
    }
    if (data.containsKey('viewer_url')) {
      context.handle(
        _viewerUrlMeta,
        viewerUrl.isAcceptableOrUnknown(data['viewer_url']!, _viewerUrlMeta),
      );
    }
    if (data.containsKey('license_code')) {
      context.handle(
        _licenseCodeMeta,
        licenseCode.isAcceptableOrUnknown(
          data['license_code']!,
          _licenseCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licenseCodeMeta);
    }
    if (data.containsKey('license_url')) {
      context.handle(
        _licenseUrlMeta,
        licenseUrl.isAcceptableOrUnknown(data['license_url']!, _licenseUrlMeta),
      );
    }
    if (data.containsKey('attribution_id')) {
      context.handle(
        _attributionIdMeta,
        attributionId.isAcceptableOrUnknown(
          data['attribution_id']!,
          _attributionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attributionIdMeta);
    }
    if (data.containsKey('storage_path')) {
      context.handle(
        _storagePathMeta,
        storagePath.isAcceptableOrUnknown(
          data['storage_path']!,
          _storagePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storagePathMeta);
    }
    if (data.containsKey('public_url')) {
      context.handle(
        _publicUrlMeta,
        publicUrl.isAcceptableOrUnknown(data['public_url']!, _publicUrlMeta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Image map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Image(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      archiveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archive_id'],
      )!,
      manuscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manuscript_id'],
      ),
      shelfmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shelfmark'],
      )!,
      folio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folio'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      iiifSourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}iiif_source_url'],
      )!,
      viewerUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}viewer_url'],
      ),
      licenseCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_code'],
      )!,
      licenseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_url'],
      ),
      attributionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_id'],
      )!,
      storagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_path'],
      )!,
      publicUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}public_url'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bytes'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $ImagesTable createAlias(String alias) {
    return $ImagesTable(attachedDatabase, alias);
  }
}

class Image extends DataClass implements Insertable<Image> {
  final String id;
  final String archiveId;
  final String? manuscriptId;
  final String shelfmark;
  final String? folio;
  final String? label;
  final String iiifSourceUrl;
  final String? viewerUrl;
  final String licenseCode;
  final String? licenseUrl;
  final String attributionId;
  final String storagePath;
  final String? publicUrl;
  final String? mimeType;
  final int? width;
  final int? height;
  final int? bytes;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const Image({
    required this.id,
    required this.archiveId,
    this.manuscriptId,
    required this.shelfmark,
    this.folio,
    this.label,
    required this.iiifSourceUrl,
    this.viewerUrl,
    required this.licenseCode,
    this.licenseUrl,
    required this.attributionId,
    required this.storagePath,
    this.publicUrl,
    this.mimeType,
    this.width,
    this.height,
    this.bytes,
    this.notes,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['archive_id'] = Variable<String>(archiveId);
    if (!nullToAbsent || manuscriptId != null) {
      map['manuscript_id'] = Variable<String>(manuscriptId);
    }
    map['shelfmark'] = Variable<String>(shelfmark);
    if (!nullToAbsent || folio != null) {
      map['folio'] = Variable<String>(folio);
    }
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    map['iiif_source_url'] = Variable<String>(iiifSourceUrl);
    if (!nullToAbsent || viewerUrl != null) {
      map['viewer_url'] = Variable<String>(viewerUrl);
    }
    map['license_code'] = Variable<String>(licenseCode);
    if (!nullToAbsent || licenseUrl != null) {
      map['license_url'] = Variable<String>(licenseUrl);
    }
    map['attribution_id'] = Variable<String>(attributionId);
    map['storage_path'] = Variable<String>(storagePath);
    if (!nullToAbsent || publicUrl != null) {
      map['public_url'] = Variable<String>(publicUrl);
    }
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    if (!nullToAbsent || bytes != null) {
      map['bytes'] = Variable<int>(bytes);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  ImagesCompanion toCompanion(bool nullToAbsent) {
    return ImagesCompanion(
      id: Value(id),
      archiveId: Value(archiveId),
      manuscriptId: manuscriptId == null && nullToAbsent
          ? const Value.absent()
          : Value(manuscriptId),
      shelfmark: Value(shelfmark),
      folio: folio == null && nullToAbsent
          ? const Value.absent()
          : Value(folio),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      iiifSourceUrl: Value(iiifSourceUrl),
      viewerUrl: viewerUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(viewerUrl),
      licenseCode: Value(licenseCode),
      licenseUrl: licenseUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseUrl),
      attributionId: Value(attributionId),
      storagePath: Value(storagePath),
      publicUrl: publicUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(publicUrl),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      bytes: bytes == null && nullToAbsent
          ? const Value.absent()
          : Value(bytes),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory Image.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Image(
      id: serializer.fromJson<String>(json['id']),
      archiveId: serializer.fromJson<String>(json['archiveId']),
      manuscriptId: serializer.fromJson<String?>(json['manuscriptId']),
      shelfmark: serializer.fromJson<String>(json['shelfmark']),
      folio: serializer.fromJson<String?>(json['folio']),
      label: serializer.fromJson<String?>(json['label']),
      iiifSourceUrl: serializer.fromJson<String>(json['iiifSourceUrl']),
      viewerUrl: serializer.fromJson<String?>(json['viewerUrl']),
      licenseCode: serializer.fromJson<String>(json['licenseCode']),
      licenseUrl: serializer.fromJson<String?>(json['licenseUrl']),
      attributionId: serializer.fromJson<String>(json['attributionId']),
      storagePath: serializer.fromJson<String>(json['storagePath']),
      publicUrl: serializer.fromJson<String?>(json['publicUrl']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      bytes: serializer.fromJson<int?>(json['bytes']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'archiveId': serializer.toJson<String>(archiveId),
      'manuscriptId': serializer.toJson<String?>(manuscriptId),
      'shelfmark': serializer.toJson<String>(shelfmark),
      'folio': serializer.toJson<String?>(folio),
      'label': serializer.toJson<String?>(label),
      'iiifSourceUrl': serializer.toJson<String>(iiifSourceUrl),
      'viewerUrl': serializer.toJson<String?>(viewerUrl),
      'licenseCode': serializer.toJson<String>(licenseCode),
      'licenseUrl': serializer.toJson<String?>(licenseUrl),
      'attributionId': serializer.toJson<String>(attributionId),
      'storagePath': serializer.toJson<String>(storagePath),
      'publicUrl': serializer.toJson<String?>(publicUrl),
      'mimeType': serializer.toJson<String?>(mimeType),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'bytes': serializer.toJson<int?>(bytes),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  Image copyWith({
    String? id,
    String? archiveId,
    Value<String?> manuscriptId = const Value.absent(),
    String? shelfmark,
    Value<String?> folio = const Value.absent(),
    Value<String?> label = const Value.absent(),
    String? iiifSourceUrl,
    Value<String?> viewerUrl = const Value.absent(),
    String? licenseCode,
    Value<String?> licenseUrl = const Value.absent(),
    String? attributionId,
    String? storagePath,
    Value<String?> publicUrl = const Value.absent(),
    Value<String?> mimeType = const Value.absent(),
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    Value<int?> bytes = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => Image(
    id: id ?? this.id,
    archiveId: archiveId ?? this.archiveId,
    manuscriptId: manuscriptId.present ? manuscriptId.value : this.manuscriptId,
    shelfmark: shelfmark ?? this.shelfmark,
    folio: folio.present ? folio.value : this.folio,
    label: label.present ? label.value : this.label,
    iiifSourceUrl: iiifSourceUrl ?? this.iiifSourceUrl,
    viewerUrl: viewerUrl.present ? viewerUrl.value : this.viewerUrl,
    licenseCode: licenseCode ?? this.licenseCode,
    licenseUrl: licenseUrl.present ? licenseUrl.value : this.licenseUrl,
    attributionId: attributionId ?? this.attributionId,
    storagePath: storagePath ?? this.storagePath,
    publicUrl: publicUrl.present ? publicUrl.value : this.publicUrl,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    bytes: bytes.present ? bytes.value : this.bytes,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  Image copyWithCompanion(ImagesCompanion data) {
    return Image(
      id: data.id.present ? data.id.value : this.id,
      archiveId: data.archiveId.present ? data.archiveId.value : this.archiveId,
      manuscriptId: data.manuscriptId.present
          ? data.manuscriptId.value
          : this.manuscriptId,
      shelfmark: data.shelfmark.present ? data.shelfmark.value : this.shelfmark,
      folio: data.folio.present ? data.folio.value : this.folio,
      label: data.label.present ? data.label.value : this.label,
      iiifSourceUrl: data.iiifSourceUrl.present
          ? data.iiifSourceUrl.value
          : this.iiifSourceUrl,
      viewerUrl: data.viewerUrl.present ? data.viewerUrl.value : this.viewerUrl,
      licenseCode: data.licenseCode.present
          ? data.licenseCode.value
          : this.licenseCode,
      licenseUrl: data.licenseUrl.present
          ? data.licenseUrl.value
          : this.licenseUrl,
      attributionId: data.attributionId.present
          ? data.attributionId.value
          : this.attributionId,
      storagePath: data.storagePath.present
          ? data.storagePath.value
          : this.storagePath,
      publicUrl: data.publicUrl.present ? data.publicUrl.value : this.publicUrl,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Image(')
          ..write('id: $id, ')
          ..write('archiveId: $archiveId, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('folio: $folio, ')
          ..write('label: $label, ')
          ..write('iiifSourceUrl: $iiifSourceUrl, ')
          ..write('viewerUrl: $viewerUrl, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('attributionId: $attributionId, ')
          ..write('storagePath: $storagePath, ')
          ..write('publicUrl: $publicUrl, ')
          ..write('mimeType: $mimeType, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('bytes: $bytes, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    archiveId,
    manuscriptId,
    shelfmark,
    folio,
    label,
    iiifSourceUrl,
    viewerUrl,
    licenseCode,
    licenseUrl,
    attributionId,
    storagePath,
    publicUrl,
    mimeType,
    width,
    height,
    bytes,
    notes,
    createdAt,
    updatedAt,
    contentVersion,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Image &&
          other.id == this.id &&
          other.archiveId == this.archiveId &&
          other.manuscriptId == this.manuscriptId &&
          other.shelfmark == this.shelfmark &&
          other.folio == this.folio &&
          other.label == this.label &&
          other.iiifSourceUrl == this.iiifSourceUrl &&
          other.viewerUrl == this.viewerUrl &&
          other.licenseCode == this.licenseCode &&
          other.licenseUrl == this.licenseUrl &&
          other.attributionId == this.attributionId &&
          other.storagePath == this.storagePath &&
          other.publicUrl == this.publicUrl &&
          other.mimeType == this.mimeType &&
          other.width == this.width &&
          other.height == this.height &&
          other.bytes == this.bytes &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class ImagesCompanion extends UpdateCompanion<Image> {
  final Value<String> id;
  final Value<String> archiveId;
  final Value<String?> manuscriptId;
  final Value<String> shelfmark;
  final Value<String?> folio;
  final Value<String?> label;
  final Value<String> iiifSourceUrl;
  final Value<String?> viewerUrl;
  final Value<String> licenseCode;
  final Value<String?> licenseUrl;
  final Value<String> attributionId;
  final Value<String> storagePath;
  final Value<String?> publicUrl;
  final Value<String?> mimeType;
  final Value<int?> width;
  final Value<int?> height;
  final Value<int?> bytes;
  final Value<String?> notes;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const ImagesCompanion({
    this.id = const Value.absent(),
    this.archiveId = const Value.absent(),
    this.manuscriptId = const Value.absent(),
    this.shelfmark = const Value.absent(),
    this.folio = const Value.absent(),
    this.label = const Value.absent(),
    this.iiifSourceUrl = const Value.absent(),
    this.viewerUrl = const Value.absent(),
    this.licenseCode = const Value.absent(),
    this.licenseUrl = const Value.absent(),
    this.attributionId = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.publicUrl = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.bytes = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImagesCompanion.insert({
    required String id,
    required String archiveId,
    this.manuscriptId = const Value.absent(),
    required String shelfmark,
    this.folio = const Value.absent(),
    this.label = const Value.absent(),
    required String iiifSourceUrl,
    this.viewerUrl = const Value.absent(),
    required String licenseCode,
    this.licenseUrl = const Value.absent(),
    required String attributionId,
    required String storagePath,
    this.publicUrl = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.bytes = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       archiveId = Value(archiveId),
       shelfmark = Value(shelfmark),
       iiifSourceUrl = Value(iiifSourceUrl),
       licenseCode = Value(licenseCode),
       attributionId = Value(attributionId),
       storagePath = Value(storagePath),
       contentVersion = Value(contentVersion);
  static Insertable<Image> custom({
    Expression<String>? id,
    Expression<String>? archiveId,
    Expression<String>? manuscriptId,
    Expression<String>? shelfmark,
    Expression<String>? folio,
    Expression<String>? label,
    Expression<String>? iiifSourceUrl,
    Expression<String>? viewerUrl,
    Expression<String>? licenseCode,
    Expression<String>? licenseUrl,
    Expression<String>? attributionId,
    Expression<String>? storagePath,
    Expression<String>? publicUrl,
    Expression<String>? mimeType,
    Expression<int>? width,
    Expression<int>? height,
    Expression<int>? bytes,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (archiveId != null) 'archive_id': archiveId,
      if (manuscriptId != null) 'manuscript_id': manuscriptId,
      if (shelfmark != null) 'shelfmark': shelfmark,
      if (folio != null) 'folio': folio,
      if (label != null) 'label': label,
      if (iiifSourceUrl != null) 'iiif_source_url': iiifSourceUrl,
      if (viewerUrl != null) 'viewer_url': viewerUrl,
      if (licenseCode != null) 'license_code': licenseCode,
      if (licenseUrl != null) 'license_url': licenseUrl,
      if (attributionId != null) 'attribution_id': attributionId,
      if (storagePath != null) 'storage_path': storagePath,
      if (publicUrl != null) 'public_url': publicUrl,
      if (mimeType != null) 'mime_type': mimeType,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (bytes != null) 'bytes': bytes,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? archiveId,
    Value<String?>? manuscriptId,
    Value<String>? shelfmark,
    Value<String?>? folio,
    Value<String?>? label,
    Value<String>? iiifSourceUrl,
    Value<String?>? viewerUrl,
    Value<String>? licenseCode,
    Value<String?>? licenseUrl,
    Value<String>? attributionId,
    Value<String>? storagePath,
    Value<String?>? publicUrl,
    Value<String?>? mimeType,
    Value<int?>? width,
    Value<int?>? height,
    Value<int?>? bytes,
    Value<String?>? notes,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return ImagesCompanion(
      id: id ?? this.id,
      archiveId: archiveId ?? this.archiveId,
      manuscriptId: manuscriptId ?? this.manuscriptId,
      shelfmark: shelfmark ?? this.shelfmark,
      folio: folio ?? this.folio,
      label: label ?? this.label,
      iiifSourceUrl: iiifSourceUrl ?? this.iiifSourceUrl,
      viewerUrl: viewerUrl ?? this.viewerUrl,
      licenseCode: licenseCode ?? this.licenseCode,
      licenseUrl: licenseUrl ?? this.licenseUrl,
      attributionId: attributionId ?? this.attributionId,
      storagePath: storagePath ?? this.storagePath,
      publicUrl: publicUrl ?? this.publicUrl,
      mimeType: mimeType ?? this.mimeType,
      width: width ?? this.width,
      height: height ?? this.height,
      bytes: bytes ?? this.bytes,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (archiveId.present) {
      map['archive_id'] = Variable<String>(archiveId.value);
    }
    if (manuscriptId.present) {
      map['manuscript_id'] = Variable<String>(manuscriptId.value);
    }
    if (shelfmark.present) {
      map['shelfmark'] = Variable<String>(shelfmark.value);
    }
    if (folio.present) {
      map['folio'] = Variable<String>(folio.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (iiifSourceUrl.present) {
      map['iiif_source_url'] = Variable<String>(iiifSourceUrl.value);
    }
    if (viewerUrl.present) {
      map['viewer_url'] = Variable<String>(viewerUrl.value);
    }
    if (licenseCode.present) {
      map['license_code'] = Variable<String>(licenseCode.value);
    }
    if (licenseUrl.present) {
      map['license_url'] = Variable<String>(licenseUrl.value);
    }
    if (attributionId.present) {
      map['attribution_id'] = Variable<String>(attributionId.value);
    }
    if (storagePath.present) {
      map['storage_path'] = Variable<String>(storagePath.value);
    }
    if (publicUrl.present) {
      map['public_url'] = Variable<String>(publicUrl.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<int>(bytes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImagesCompanion(')
          ..write('id: $id, ')
          ..write('archiveId: $archiveId, ')
          ..write('manuscriptId: $manuscriptId, ')
          ..write('shelfmark: $shelfmark, ')
          ..write('folio: $folio, ')
          ..write('label: $label, ')
          ..write('iiifSourceUrl: $iiifSourceUrl, ')
          ..write('viewerUrl: $viewerUrl, ')
          ..write('licenseCode: $licenseCode, ')
          ..write('licenseUrl: $licenseUrl, ')
          ..write('attributionId: $attributionId, ')
          ..write('storagePath: $storagePath, ')
          ..write('publicUrl: $publicUrl, ')
          ..write('mimeType: $mimeType, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('bytes: $bytes, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PassageImagesTable extends PassageImages
    with TableInfo<$PassageImagesTable, PassageImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PassageImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passageIdMeta = const VerificationMeta(
    'passageId',
  );
  @override
  late final GeneratedColumn<String> passageId = GeneratedColumn<String>(
    'passage_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageIdMeta = const VerificationMeta(
    'imageId',
  );
  @override
  late final GeneratedColumn<String> imageId = GeneratedColumn<String>(
    'image_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _figureLabelMeta = const VerificationMeta(
    'figureLabel',
  );
  @override
  late final GeneratedColumn<String> figureLabel = GeneratedColumn<String>(
    'figure_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _assignmentConfidenceMeta =
      const VerificationMeta('assignmentConfidence');
  @override
  late final GeneratedColumn<String> assignmentConfidence =
      GeneratedColumn<String>(
        'assignment_confidence',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('certain'),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    passageId,
    imageId,
    figureLabel,
    sortOrder,
    assignmentConfidence,
    notes,
    reviewStatus,
    createdAt,
    updatedAt,
    contentVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'passage_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<PassageImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('passage_id')) {
      context.handle(
        _passageIdMeta,
        passageId.isAcceptableOrUnknown(data['passage_id']!, _passageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_passageIdMeta);
    }
    if (data.containsKey('image_id')) {
      context.handle(
        _imageIdMeta,
        imageId.isAcceptableOrUnknown(data['image_id']!, _imageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_imageIdMeta);
    }
    if (data.containsKey('figure_label')) {
      context.handle(
        _figureLabelMeta,
        figureLabel.isAcceptableOrUnknown(
          data['figure_label']!,
          _figureLabelMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('assignment_confidence')) {
      context.handle(
        _assignmentConfidenceMeta,
        assignmentConfidence.isAcceptableOrUnknown(
          data['assignment_confidence']!,
          _assignmentConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PassageImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PassageImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      passageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}passage_id'],
      )!,
      imageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_id'],
      )!,
      figureLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}figure_label'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      assignmentConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignment_confidence'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
    );
  }

  @override
  $PassageImagesTable createAlias(String alias) {
    return $PassageImagesTable(attachedDatabase, alias);
  }
}

class PassageImage extends DataClass implements Insertable<PassageImage> {
  final String id;
  final String passageId;
  final String imageId;
  final String? figureLabel;
  final int sortOrder;
  final String assignmentConfidence;
  final String? notes;

  /// 'unreviewed' for rule-based (KI-generiert) assignments, null otherwise.
  final String? reviewStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int contentVersion;
  const PassageImage({
    required this.id,
    required this.passageId,
    required this.imageId,
    this.figureLabel,
    required this.sortOrder,
    required this.assignmentConfidence,
    this.notes,
    this.reviewStatus,
    this.createdAt,
    this.updatedAt,
    required this.contentVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['passage_id'] = Variable<String>(passageId);
    map['image_id'] = Variable<String>(imageId);
    if (!nullToAbsent || figureLabel != null) {
      map['figure_label'] = Variable<String>(figureLabel);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['assignment_confidence'] = Variable<String>(assignmentConfidence);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || reviewStatus != null) {
      map['review_status'] = Variable<String>(reviewStatus);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['content_version'] = Variable<int>(contentVersion);
    return map;
  }

  PassageImagesCompanion toCompanion(bool nullToAbsent) {
    return PassageImagesCompanion(
      id: Value(id),
      passageId: Value(passageId),
      imageId: Value(imageId),
      figureLabel: figureLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(figureLabel),
      sortOrder: Value(sortOrder),
      assignmentConfidence: Value(assignmentConfidence),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      reviewStatus: reviewStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewStatus),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      contentVersion: Value(contentVersion),
    );
  }

  factory PassageImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PassageImage(
      id: serializer.fromJson<String>(json['id']),
      passageId: serializer.fromJson<String>(json['passageId']),
      imageId: serializer.fromJson<String>(json['imageId']),
      figureLabel: serializer.fromJson<String?>(json['figureLabel']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      assignmentConfidence: serializer.fromJson<String>(
        json['assignmentConfidence'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      reviewStatus: serializer.fromJson<String?>(json['reviewStatus']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'passageId': serializer.toJson<String>(passageId),
      'imageId': serializer.toJson<String>(imageId),
      'figureLabel': serializer.toJson<String?>(figureLabel),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'assignmentConfidence': serializer.toJson<String>(assignmentConfidence),
      'notes': serializer.toJson<String?>(notes),
      'reviewStatus': serializer.toJson<String?>(reviewStatus),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'contentVersion': serializer.toJson<int>(contentVersion),
    };
  }

  PassageImage copyWith({
    String? id,
    String? passageId,
    String? imageId,
    Value<String?> figureLabel = const Value.absent(),
    int? sortOrder,
    String? assignmentConfidence,
    Value<String?> notes = const Value.absent(),
    Value<String?> reviewStatus = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? contentVersion,
  }) => PassageImage(
    id: id ?? this.id,
    passageId: passageId ?? this.passageId,
    imageId: imageId ?? this.imageId,
    figureLabel: figureLabel.present ? figureLabel.value : this.figureLabel,
    sortOrder: sortOrder ?? this.sortOrder,
    assignmentConfidence: assignmentConfidence ?? this.assignmentConfidence,
    notes: notes.present ? notes.value : this.notes,
    reviewStatus: reviewStatus.present ? reviewStatus.value : this.reviewStatus,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    contentVersion: contentVersion ?? this.contentVersion,
  );
  PassageImage copyWithCompanion(PassageImagesCompanion data) {
    return PassageImage(
      id: data.id.present ? data.id.value : this.id,
      passageId: data.passageId.present ? data.passageId.value : this.passageId,
      imageId: data.imageId.present ? data.imageId.value : this.imageId,
      figureLabel: data.figureLabel.present
          ? data.figureLabel.value
          : this.figureLabel,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      assignmentConfidence: data.assignmentConfidence.present
          ? data.assignmentConfidence.value
          : this.assignmentConfidence,
      notes: data.notes.present ? data.notes.value : this.notes,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PassageImage(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('imageId: $imageId, ')
          ..write('figureLabel: $figureLabel, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('assignmentConfidence: $assignmentConfidence, ')
          ..write('notes: $notes, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    passageId,
    imageId,
    figureLabel,
    sortOrder,
    assignmentConfidence,
    notes,
    reviewStatus,
    createdAt,
    updatedAt,
    contentVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PassageImage &&
          other.id == this.id &&
          other.passageId == this.passageId &&
          other.imageId == this.imageId &&
          other.figureLabel == this.figureLabel &&
          other.sortOrder == this.sortOrder &&
          other.assignmentConfidence == this.assignmentConfidence &&
          other.notes == this.notes &&
          other.reviewStatus == this.reviewStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.contentVersion == this.contentVersion);
}

class PassageImagesCompanion extends UpdateCompanion<PassageImage> {
  final Value<String> id;
  final Value<String> passageId;
  final Value<String> imageId;
  final Value<String?> figureLabel;
  final Value<int> sortOrder;
  final Value<String> assignmentConfidence;
  final Value<String?> notes;
  final Value<String?> reviewStatus;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> contentVersion;
  final Value<int> rowid;
  const PassageImagesCompanion({
    this.id = const Value.absent(),
    this.passageId = const Value.absent(),
    this.imageId = const Value.absent(),
    this.figureLabel = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.assignmentConfidence = const Value.absent(),
    this.notes = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PassageImagesCompanion.insert({
    required String id,
    required String passageId,
    required String imageId,
    this.figureLabel = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.assignmentConfidence = const Value.absent(),
    this.notes = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required int contentVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       passageId = Value(passageId),
       imageId = Value(imageId),
       contentVersion = Value(contentVersion);
  static Insertable<PassageImage> custom({
    Expression<String>? id,
    Expression<String>? passageId,
    Expression<String>? imageId,
    Expression<String>? figureLabel,
    Expression<int>? sortOrder,
    Expression<String>? assignmentConfidence,
    Expression<String>? notes,
    Expression<String>? reviewStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? contentVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (passageId != null) 'passage_id': passageId,
      if (imageId != null) 'image_id': imageId,
      if (figureLabel != null) 'figure_label': figureLabel,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (assignmentConfidence != null)
        'assignment_confidence': assignmentConfidence,
      if (notes != null) 'notes': notes,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (contentVersion != null) 'content_version': contentVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PassageImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? passageId,
    Value<String>? imageId,
    Value<String?>? figureLabel,
    Value<int>? sortOrder,
    Value<String>? assignmentConfidence,
    Value<String?>? notes,
    Value<String?>? reviewStatus,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? contentVersion,
    Value<int>? rowid,
  }) {
    return PassageImagesCompanion(
      id: id ?? this.id,
      passageId: passageId ?? this.passageId,
      imageId: imageId ?? this.imageId,
      figureLabel: figureLabel ?? this.figureLabel,
      sortOrder: sortOrder ?? this.sortOrder,
      assignmentConfidence: assignmentConfidence ?? this.assignmentConfidence,
      notes: notes ?? this.notes,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contentVersion: contentVersion ?? this.contentVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (passageId.present) {
      map['passage_id'] = Variable<String>(passageId.value);
    }
    if (imageId.present) {
      map['image_id'] = Variable<String>(imageId.value);
    }
    if (figureLabel.present) {
      map['figure_label'] = Variable<String>(figureLabel.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (assignmentConfidence.present) {
      map['assignment_confidence'] = Variable<String>(
        assignmentConfidence.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PassageImagesCompanion(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('imageId: $imageId, ')
          ..write('figureLabel: $figureLabel, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('assignmentConfidence: $assignmentConfidence, ')
          ..write('notes: $notes, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSyncMetaTable extends LocalSyncMeta
    with TableInfo<$LocalSyncMetaTable, LocalSyncMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSyncMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastContentVersionMeta =
      const VerificationMeta('lastContentVersion');
  @override
  late final GeneratedColumn<int> lastContentVersion = GeneratedColumn<int>(
    'last_content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastSyncAtMeta = const VerificationMeta(
    'lastSyncAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncAt = GeneratedColumn<DateTime>(
    'last_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastRowCountMeta = const VerificationMeta(
    'lastRowCount',
  );
  @override
  late final GeneratedColumn<int> lastRowCount = GeneratedColumn<int>(
    'last_row_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastContentVersion,
    lastSyncAt,
    lastError,
    lastRowCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_sync_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSyncMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('last_content_version')) {
      context.handle(
        _lastContentVersionMeta,
        lastContentVersion.isAcceptableOrUnknown(
          data['last_content_version']!,
          _lastContentVersionMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_at')) {
      context.handle(
        _lastSyncAtMeta,
        lastSyncAt.isAcceptableOrUnknown(
          data['last_sync_at']!,
          _lastSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_row_count')) {
      context.handle(
        _lastRowCountMeta,
        lastRowCount.isAcceptableOrUnknown(
          data['last_row_count']!,
          _lastRowCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalSyncMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSyncMetaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastContentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_content_version'],
      )!,
      lastSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_sync_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastRowCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_row_count'],
      )!,
    );
  }

  @override
  $LocalSyncMetaTable createAlias(String alias) {
    return $LocalSyncMetaTable(attachedDatabase, alias);
  }
}

class LocalSyncMetaData extends DataClass
    implements Insertable<LocalSyncMetaData> {
  final int id;
  final int lastContentVersion;
  final DateTime? lastSyncAt;
  final String? lastError;
  final int lastRowCount;
  const LocalSyncMetaData({
    required this.id,
    required this.lastContentVersion,
    this.lastSyncAt,
    this.lastError,
    required this.lastRowCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_content_version'] = Variable<int>(lastContentVersion);
    if (!nullToAbsent || lastSyncAt != null) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['last_row_count'] = Variable<int>(lastRowCount);
    return map;
  }

  LocalSyncMetaCompanion toCompanion(bool nullToAbsent) {
    return LocalSyncMetaCompanion(
      id: Value(id),
      lastContentVersion: Value(lastContentVersion),
      lastSyncAt: lastSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastRowCount: Value(lastRowCount),
    );
  }

  factory LocalSyncMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSyncMetaData(
      id: serializer.fromJson<int>(json['id']),
      lastContentVersion: serializer.fromJson<int>(json['lastContentVersion']),
      lastSyncAt: serializer.fromJson<DateTime?>(json['lastSyncAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastRowCount: serializer.fromJson<int>(json['lastRowCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastContentVersion': serializer.toJson<int>(lastContentVersion),
      'lastSyncAt': serializer.toJson<DateTime?>(lastSyncAt),
      'lastError': serializer.toJson<String?>(lastError),
      'lastRowCount': serializer.toJson<int>(lastRowCount),
    };
  }

  LocalSyncMetaData copyWith({
    int? id,
    int? lastContentVersion,
    Value<DateTime?> lastSyncAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    int? lastRowCount,
  }) => LocalSyncMetaData(
    id: id ?? this.id,
    lastContentVersion: lastContentVersion ?? this.lastContentVersion,
    lastSyncAt: lastSyncAt.present ? lastSyncAt.value : this.lastSyncAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastRowCount: lastRowCount ?? this.lastRowCount,
  );
  LocalSyncMetaData copyWithCompanion(LocalSyncMetaCompanion data) {
    return LocalSyncMetaData(
      id: data.id.present ? data.id.value : this.id,
      lastContentVersion: data.lastContentVersion.present
          ? data.lastContentVersion.value
          : this.lastContentVersion,
      lastSyncAt: data.lastSyncAt.present
          ? data.lastSyncAt.value
          : this.lastSyncAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastRowCount: data.lastRowCount.present
          ? data.lastRowCount.value
          : this.lastRowCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSyncMetaData(')
          ..write('id: $id, ')
          ..write('lastContentVersion: $lastContentVersion, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('lastError: $lastError, ')
          ..write('lastRowCount: $lastRowCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, lastContentVersion, lastSyncAt, lastError, lastRowCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSyncMetaData &&
          other.id == this.id &&
          other.lastContentVersion == this.lastContentVersion &&
          other.lastSyncAt == this.lastSyncAt &&
          other.lastError == this.lastError &&
          other.lastRowCount == this.lastRowCount);
}

class LocalSyncMetaCompanion extends UpdateCompanion<LocalSyncMetaData> {
  final Value<int> id;
  final Value<int> lastContentVersion;
  final Value<DateTime?> lastSyncAt;
  final Value<String?> lastError;
  final Value<int> lastRowCount;
  const LocalSyncMetaCompanion({
    this.id = const Value.absent(),
    this.lastContentVersion = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastRowCount = const Value.absent(),
  });
  LocalSyncMetaCompanion.insert({
    this.id = const Value.absent(),
    this.lastContentVersion = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastRowCount = const Value.absent(),
  });
  static Insertable<LocalSyncMetaData> custom({
    Expression<int>? id,
    Expression<int>? lastContentVersion,
    Expression<DateTime>? lastSyncAt,
    Expression<String>? lastError,
    Expression<int>? lastRowCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastContentVersion != null)
        'last_content_version': lastContentVersion,
      if (lastSyncAt != null) 'last_sync_at': lastSyncAt,
      if (lastError != null) 'last_error': lastError,
      if (lastRowCount != null) 'last_row_count': lastRowCount,
    });
  }

  LocalSyncMetaCompanion copyWith({
    Value<int>? id,
    Value<int>? lastContentVersion,
    Value<DateTime?>? lastSyncAt,
    Value<String?>? lastError,
    Value<int>? lastRowCount,
  }) {
    return LocalSyncMetaCompanion(
      id: id ?? this.id,
      lastContentVersion: lastContentVersion ?? this.lastContentVersion,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      lastError: lastError ?? this.lastError,
      lastRowCount: lastRowCount ?? this.lastRowCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastContentVersion.present) {
      map['last_content_version'] = Variable<int>(lastContentVersion.value);
    }
    if (lastSyncAt.present) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastRowCount.present) {
      map['last_row_count'] = Variable<int>(lastRowCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSyncMetaCompanion(')
          ..write('id: $id, ')
          ..write('lastContentVersion: $lastContentVersion, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('lastError: $lastError, ')
          ..write('lastRowCount: $lastRowCount')
          ..write(')'))
        .toString();
  }
}

class $LocalTrainingSessionsTable extends LocalTrainingSessions
    with TableInfo<$LocalTrainingSessionsTable, LocalTrainingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalTrainingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingRemoteSyncMeta = const VerificationMeta(
    'pendingRemoteSync',
  );
  @override
  late final GeneratedColumn<bool> pendingRemoteSync = GeneratedColumn<bool>(
    'pending_remote_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_remote_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pendingRemoteDeleteMeta =
      const VerificationMeta('pendingRemoteDelete');
  @override
  late final GeneratedColumn<bool> pendingRemoteDelete = GeneratedColumn<bool>(
    'pending_remote_delete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_remote_delete" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    startedAt,
    endedAt,
    notes,
    remoteId,
    pendingRemoteSync,
    pendingRemoteDelete,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_training_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalTrainingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('pending_remote_sync')) {
      context.handle(
        _pendingRemoteSyncMeta,
        pendingRemoteSync.isAcceptableOrUnknown(
          data['pending_remote_sync']!,
          _pendingRemoteSyncMeta,
        ),
      );
    }
    if (data.containsKey('pending_remote_delete')) {
      context.handle(
        _pendingRemoteDeleteMeta,
        pendingRemoteDelete.isAcceptableOrUnknown(
          data['pending_remote_delete']!,
          _pendingRemoteDeleteMeta,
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalTrainingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalTrainingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      pendingRemoteSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_remote_sync'],
      )!,
      pendingRemoteDelete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_remote_delete'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalTrainingSessionsTable createAlias(String alias) {
    return $LocalTrainingSessionsTable(attachedDatabase, alias);
  }
}

class LocalTrainingSession extends DataClass
    implements Insertable<LocalTrainingSession> {
  final String id;
  final String title;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? notes;
  final String? remoteId;
  final bool pendingRemoteSync;
  final bool pendingRemoteDelete;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalTrainingSession({
    required this.id,
    required this.title,
    required this.startedAt,
    this.endedAt,
    this.notes,
    this.remoteId,
    required this.pendingRemoteSync,
    required this.pendingRemoteDelete,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync);
    map['pending_remote_delete'] = Variable<bool>(pendingRemoteDelete);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalTrainingSessionsCompanion toCompanion(bool nullToAbsent) {
    return LocalTrainingSessionsCompanion(
      id: Value(id),
      title: Value(title),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      pendingRemoteSync: Value(pendingRemoteSync),
      pendingRemoteDelete: Value(pendingRemoteDelete),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalTrainingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalTrainingSession(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      pendingRemoteSync: serializer.fromJson<bool>(json['pendingRemoteSync']),
      pendingRemoteDelete: serializer.fromJson<bool>(
        json['pendingRemoteDelete'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'notes': serializer.toJson<String?>(notes),
      'remoteId': serializer.toJson<String?>(remoteId),
      'pendingRemoteSync': serializer.toJson<bool>(pendingRemoteSync),
      'pendingRemoteDelete': serializer.toJson<bool>(pendingRemoteDelete),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalTrainingSession copyWith({
    String? id,
    String? title,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    bool? pendingRemoteSync,
    bool? pendingRemoteDelete,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalTrainingSession(
    id: id ?? this.id,
    title: title ?? this.title,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    notes: notes.present ? notes.value : this.notes,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
    pendingRemoteDelete: pendingRemoteDelete ?? this.pendingRemoteDelete,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalTrainingSession copyWithCompanion(LocalTrainingSessionsCompanion data) {
    return LocalTrainingSession(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      pendingRemoteSync: data.pendingRemoteSync.present
          ? data.pendingRemoteSync.value
          : this.pendingRemoteSync,
      pendingRemoteDelete: data.pendingRemoteDelete.present
          ? data.pendingRemoteDelete.value
          : this.pendingRemoteDelete,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalTrainingSession(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('remoteId: $remoteId, ')
          ..write('pendingRemoteSync: $pendingRemoteSync, ')
          ..write('pendingRemoteDelete: $pendingRemoteDelete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    startedAt,
    endedAt,
    notes,
    remoteId,
    pendingRemoteSync,
    pendingRemoteDelete,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalTrainingSession &&
          other.id == this.id &&
          other.title == this.title &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.notes == this.notes &&
          other.remoteId == this.remoteId &&
          other.pendingRemoteSync == this.pendingRemoteSync &&
          other.pendingRemoteDelete == this.pendingRemoteDelete &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalTrainingSessionsCompanion
    extends UpdateCompanion<LocalTrainingSession> {
  final Value<String> id;
  final Value<String> title;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> notes;
  final Value<String?> remoteId;
  final Value<bool> pendingRemoteSync;
  final Value<bool> pendingRemoteDelete;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalTrainingSessionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.pendingRemoteSync = const Value.absent(),
    this.pendingRemoteDelete = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalTrainingSessionsCompanion.insert({
    required String id,
    required String title,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.pendingRemoteSync = const Value.absent(),
    this.pendingRemoteDelete = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       startedAt = Value(startedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalTrainingSession> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? notes,
    Expression<String>? remoteId,
    Expression<bool>? pendingRemoteSync,
    Expression<bool>? pendingRemoteDelete,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (notes != null) 'notes': notes,
      if (remoteId != null) 'remote_id': remoteId,
      if (pendingRemoteSync != null) 'pending_remote_sync': pendingRemoteSync,
      if (pendingRemoteDelete != null)
        'pending_remote_delete': pendingRemoteDelete,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalTrainingSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? notes,
    Value<String?>? remoteId,
    Value<bool>? pendingRemoteSync,
    Value<bool>? pendingRemoteDelete,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalTrainingSessionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      notes: notes ?? this.notes,
      remoteId: remoteId ?? this.remoteId,
      pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
      pendingRemoteDelete: pendingRemoteDelete ?? this.pendingRemoteDelete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (pendingRemoteSync.present) {
      map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync.value);
    }
    if (pendingRemoteDelete.present) {
      map['pending_remote_delete'] = Variable<bool>(pendingRemoteDelete.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalTrainingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('remoteId: $remoteId, ')
          ..write('pendingRemoteSync: $pendingRemoteSync, ')
          ..write('pendingRemoteDelete: $pendingRemoteDelete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSessionEntriesTable extends LocalSessionEntries
    with TableInfo<$LocalSessionEntriesTable, LocalSessionEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSessionEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drillIdMeta = const VerificationMeta(
    'drillId',
  );
  @override
  late final GeneratedColumn<String> drillId = GeneratedColumn<String>(
    'drill_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _techniqueIdMeta = const VerificationMeta(
    'techniqueId',
  );
  @override
  late final GeneratedColumn<String> techniqueId = GeneratedColumn<String>(
    'technique_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pendingRemoteSyncMeta = const VerificationMeta(
    'pendingRemoteSync',
  );
  @override
  late final GeneratedColumn<bool> pendingRemoteSync = GeneratedColumn<bool>(
    'pending_remote_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_remote_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pendingRemoteDeleteMeta =
      const VerificationMeta('pendingRemoteDelete');
  @override
  late final GeneratedColumn<bool> pendingRemoteDelete = GeneratedColumn<bool>(
    'pending_remote_delete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_remote_delete" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    drillId,
    techniqueId,
    durationSeconds,
    notes,
    sortOrder,
    pendingRemoteSync,
    pendingRemoteDelete,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_session_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSessionEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('drill_id')) {
      context.handle(
        _drillIdMeta,
        drillId.isAcceptableOrUnknown(data['drill_id']!, _drillIdMeta),
      );
    }
    if (data.containsKey('technique_id')) {
      context.handle(
        _techniqueIdMeta,
        techniqueId.isAcceptableOrUnknown(
          data['technique_id']!,
          _techniqueIdMeta,
        ),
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
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('pending_remote_sync')) {
      context.handle(
        _pendingRemoteSyncMeta,
        pendingRemoteSync.isAcceptableOrUnknown(
          data['pending_remote_sync']!,
          _pendingRemoteSyncMeta,
        ),
      );
    }
    if (data.containsKey('pending_remote_delete')) {
      context.handle(
        _pendingRemoteDeleteMeta,
        pendingRemoteDelete.isAcceptableOrUnknown(
          data['pending_remote_delete']!,
          _pendingRemoteDeleteMeta,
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalSessionEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSessionEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      drillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_id'],
      ),
      techniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}technique_id'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      pendingRemoteSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_remote_sync'],
      )!,
      pendingRemoteDelete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_remote_delete'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalSessionEntriesTable createAlias(String alias) {
    return $LocalSessionEntriesTable(attachedDatabase, alias);
  }
}

class LocalSessionEntry extends DataClass
    implements Insertable<LocalSessionEntry> {
  final String id;
  final String sessionId;
  final String? drillId;
  final String? techniqueId;
  final int? durationSeconds;
  final String? notes;
  final int sortOrder;
  final bool pendingRemoteSync;
  final bool pendingRemoteDelete;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalSessionEntry({
    required this.id,
    required this.sessionId,
    this.drillId,
    this.techniqueId,
    this.durationSeconds,
    this.notes,
    required this.sortOrder,
    required this.pendingRemoteSync,
    required this.pendingRemoteDelete,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    if (!nullToAbsent || drillId != null) {
      map['drill_id'] = Variable<String>(drillId);
    }
    if (!nullToAbsent || techniqueId != null) {
      map['technique_id'] = Variable<String>(techniqueId);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync);
    map['pending_remote_delete'] = Variable<bool>(pendingRemoteDelete);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalSessionEntriesCompanion toCompanion(bool nullToAbsent) {
    return LocalSessionEntriesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      drillId: drillId == null && nullToAbsent
          ? const Value.absent()
          : Value(drillId),
      techniqueId: techniqueId == null && nullToAbsent
          ? const Value.absent()
          : Value(techniqueId),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sortOrder: Value(sortOrder),
      pendingRemoteSync: Value(pendingRemoteSync),
      pendingRemoteDelete: Value(pendingRemoteDelete),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalSessionEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSessionEntry(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      drillId: serializer.fromJson<String?>(json['drillId']),
      techniqueId: serializer.fromJson<String?>(json['techniqueId']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      notes: serializer.fromJson<String?>(json['notes']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      pendingRemoteSync: serializer.fromJson<bool>(json['pendingRemoteSync']),
      pendingRemoteDelete: serializer.fromJson<bool>(
        json['pendingRemoteDelete'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'drillId': serializer.toJson<String?>(drillId),
      'techniqueId': serializer.toJson<String?>(techniqueId),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'notes': serializer.toJson<String?>(notes),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'pendingRemoteSync': serializer.toJson<bool>(pendingRemoteSync),
      'pendingRemoteDelete': serializer.toJson<bool>(pendingRemoteDelete),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalSessionEntry copyWith({
    String? id,
    String? sessionId,
    Value<String?> drillId = const Value.absent(),
    Value<String?> techniqueId = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    int? sortOrder,
    bool? pendingRemoteSync,
    bool? pendingRemoteDelete,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalSessionEntry(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    drillId: drillId.present ? drillId.value : this.drillId,
    techniqueId: techniqueId.present ? techniqueId.value : this.techniqueId,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    notes: notes.present ? notes.value : this.notes,
    sortOrder: sortOrder ?? this.sortOrder,
    pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
    pendingRemoteDelete: pendingRemoteDelete ?? this.pendingRemoteDelete,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalSessionEntry copyWithCompanion(LocalSessionEntriesCompanion data) {
    return LocalSessionEntry(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      drillId: data.drillId.present ? data.drillId.value : this.drillId,
      techniqueId: data.techniqueId.present
          ? data.techniqueId.value
          : this.techniqueId,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      notes: data.notes.present ? data.notes.value : this.notes,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      pendingRemoteSync: data.pendingRemoteSync.present
          ? data.pendingRemoteSync.value
          : this.pendingRemoteSync,
      pendingRemoteDelete: data.pendingRemoteDelete.present
          ? data.pendingRemoteDelete.value
          : this.pendingRemoteDelete,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSessionEntry(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('drillId: $drillId, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('pendingRemoteSync: $pendingRemoteSync, ')
          ..write('pendingRemoteDelete: $pendingRemoteDelete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    drillId,
    techniqueId,
    durationSeconds,
    notes,
    sortOrder,
    pendingRemoteSync,
    pendingRemoteDelete,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSessionEntry &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.drillId == this.drillId &&
          other.techniqueId == this.techniqueId &&
          other.durationSeconds == this.durationSeconds &&
          other.notes == this.notes &&
          other.sortOrder == this.sortOrder &&
          other.pendingRemoteSync == this.pendingRemoteSync &&
          other.pendingRemoteDelete == this.pendingRemoteDelete &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalSessionEntriesCompanion extends UpdateCompanion<LocalSessionEntry> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String?> drillId;
  final Value<String?> techniqueId;
  final Value<int?> durationSeconds;
  final Value<String?> notes;
  final Value<int> sortOrder;
  final Value<bool> pendingRemoteSync;
  final Value<bool> pendingRemoteDelete;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalSessionEntriesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.drillId = const Value.absent(),
    this.techniqueId = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.pendingRemoteSync = const Value.absent(),
    this.pendingRemoteDelete = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSessionEntriesCompanion.insert({
    required String id,
    required String sessionId,
    this.drillId = const Value.absent(),
    this.techniqueId = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.pendingRemoteSync = const Value.absent(),
    this.pendingRemoteDelete = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalSessionEntry> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? drillId,
    Expression<String>? techniqueId,
    Expression<int>? durationSeconds,
    Expression<String>? notes,
    Expression<int>? sortOrder,
    Expression<bool>? pendingRemoteSync,
    Expression<bool>? pendingRemoteDelete,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (drillId != null) 'drill_id': drillId,
      if (techniqueId != null) 'technique_id': techniqueId,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (notes != null) 'notes': notes,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (pendingRemoteSync != null) 'pending_remote_sync': pendingRemoteSync,
      if (pendingRemoteDelete != null)
        'pending_remote_delete': pendingRemoteDelete,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSessionEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String?>? drillId,
    Value<String?>? techniqueId,
    Value<int?>? durationSeconds,
    Value<String?>? notes,
    Value<int>? sortOrder,
    Value<bool>? pendingRemoteSync,
    Value<bool>? pendingRemoteDelete,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalSessionEntriesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      drillId: drillId ?? this.drillId,
      techniqueId: techniqueId ?? this.techniqueId,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      notes: notes ?? this.notes,
      sortOrder: sortOrder ?? this.sortOrder,
      pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
      pendingRemoteDelete: pendingRemoteDelete ?? this.pendingRemoteDelete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (drillId.present) {
      map['drill_id'] = Variable<String>(drillId.value);
    }
    if (techniqueId.present) {
      map['technique_id'] = Variable<String>(techniqueId.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (pendingRemoteSync.present) {
      map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync.value);
    }
    if (pendingRemoteDelete.present) {
      map['pending_remote_delete'] = Variable<bool>(pendingRemoteDelete.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSessionEntriesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('drillId: $drillId, ')
          ..write('techniqueId: $techniqueId, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('pendingRemoteSync: $pendingRemoteSync, ')
          ..write('pendingRemoteDelete: $pendingRemoteDelete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalNotesTable extends LocalNotes
    with TableInfo<$LocalNotesTable, LocalNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [targetType, targetId, body, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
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
  Set<GeneratedColumn> get $primaryKey => {targetType, targetId};
  @override
  LocalNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalNote(
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalNotesTable createAlias(String alias) {
    return $LocalNotesTable(attachedDatabase, alias);
  }
}

class LocalNote extends DataClass implements Insertable<LocalNote> {
  final String targetType;
  final String targetId;
  final String body;
  final DateTime updatedAt;
  const LocalNote({
    required this.targetType,
    required this.targetId,
    required this.body,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['body'] = Variable<String>(body);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalNotesCompanion toCompanion(bool nullToAbsent) {
    return LocalNotesCompanion(
      targetType: Value(targetType),
      targetId: Value(targetId),
      body: Value(body),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalNote(
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      body: serializer.fromJson<String>(json['body']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'body': serializer.toJson<String>(body),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalNote copyWith({
    String? targetType,
    String? targetId,
    String? body,
    DateTime? updatedAt,
  }) => LocalNote(
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    body: body ?? this.body,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalNote copyWithCompanion(LocalNotesCompanion data) {
    return LocalNote(
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      body: data.body.present ? data.body.value : this.body,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalNote(')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('body: $body, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(targetType, targetId, body, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalNote &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.body == this.body &&
          other.updatedAt == this.updatedAt);
}

class LocalNotesCompanion extends UpdateCompanion<LocalNote> {
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<String> body;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalNotesCompanion({
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.body = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalNotesCompanion.insert({
    required String targetType,
    required String targetId,
    this.body = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : targetType = Value(targetType),
       targetId = Value(targetId),
       updatedAt = Value(updatedAt);
  static Insertable<LocalNote> custom({
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? body,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (body != null) 'body': body,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalNotesCompanion copyWith({
    Value<String>? targetType,
    Value<String>? targetId,
    Value<String>? body,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalNotesCompanion(
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      body: body ?? this.body,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalNotesCompanion(')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('body: $body, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalNoteImagesTable extends LocalNoteImages
    with TableInfo<$LocalNoteImagesTable, LocalNoteImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalNoteImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('image/jpeg'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  List<GeneratedColumn> get $columns => [
    id,
    targetType,
    targetId,
    localPath,
    bytes,
    mimeType,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_note_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalNoteImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalNoteImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalNoteImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalNoteImagesTable createAlias(String alias) {
    return $LocalNoteImagesTable(attachedDatabase, alias);
  }
}

class LocalNoteImage extends DataClass implements Insertable<LocalNoteImage> {
  final String id;
  final String targetType;
  final String targetId;
  final String? localPath;
  final Uint8List bytes;
  final String mimeType;
  final int sortOrder;
  final DateTime createdAt;
  const LocalNoteImage({
    required this.id,
    required this.targetType,
    required this.targetId,
    this.localPath,
    required this.bytes,
    required this.mimeType,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['bytes'] = Variable<Uint8List>(bytes);
    map['mime_type'] = Variable<String>(mimeType);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalNoteImagesCompanion toCompanion(bool nullToAbsent) {
    return LocalNoteImagesCompanion(
      id: Value(id),
      targetType: Value(targetType),
      targetId: Value(targetId),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      bytes: Value(bytes),
      mimeType: Value(mimeType),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory LocalNoteImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalNoteImage(
      id: serializer.fromJson<String>(json['id']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'localPath': serializer.toJson<String?>(localPath),
      'bytes': serializer.toJson<Uint8List>(bytes),
      'mimeType': serializer.toJson<String>(mimeType),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalNoteImage copyWith({
    String? id,
    String? targetType,
    String? targetId,
    Value<String?> localPath = const Value.absent(),
    Uint8List? bytes,
    String? mimeType,
    int? sortOrder,
    DateTime? createdAt,
  }) => LocalNoteImage(
    id: id ?? this.id,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    localPath: localPath.present ? localPath.value : this.localPath,
    bytes: bytes ?? this.bytes,
    mimeType: mimeType ?? this.mimeType,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalNoteImage copyWithCompanion(LocalNoteImagesCompanion data) {
    return LocalNoteImage(
      id: data.id.present ? data.id.value : this.id,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalNoteImage(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('localPath: $localPath, ')
          ..write('bytes: $bytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetType,
    targetId,
    localPath,
    $driftBlobEquality.hash(bytes),
    mimeType,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalNoteImage &&
          other.id == this.id &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.localPath == this.localPath &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          other.mimeType == this.mimeType &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class LocalNoteImagesCompanion extends UpdateCompanion<LocalNoteImage> {
  final Value<String> id;
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<String?> localPath;
  final Value<Uint8List> bytes;
  final Value<String> mimeType;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LocalNoteImagesCompanion({
    this.id = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.localPath = const Value.absent(),
    this.bytes = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalNoteImagesCompanion.insert({
    required String id,
    required String targetType,
    required String targetId,
    this.localPath = const Value.absent(),
    required Uint8List bytes,
    this.mimeType = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       targetType = Value(targetType),
       targetId = Value(targetId),
       bytes = Value(bytes),
       createdAt = Value(createdAt);
  static Insertable<LocalNoteImage> custom({
    Expression<String>? id,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? localPath,
    Expression<Uint8List>? bytes,
    Expression<String>? mimeType,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (localPath != null) 'local_path': localPath,
      if (bytes != null) 'bytes': bytes,
      if (mimeType != null) 'mime_type': mimeType,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalNoteImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? targetType,
    Value<String>? targetId,
    Value<String?>? localPath,
    Value<Uint8List>? bytes,
    Value<String>? mimeType,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalNoteImagesCompanion(
      id: id ?? this.id,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      localPath: localPath ?? this.localPath,
      bytes: bytes ?? this.bytes,
      mimeType: mimeType ?? this.mimeType,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalNoteImagesCompanion(')
          ..write('id: $id, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('localPath: $localPath, ')
          ..write('bytes: $bytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserMastersTable extends UserMasters
    with TableInfo<$UserMastersTable, UserMaster> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserMastersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, bio, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_masters';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserMaster> instance, {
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
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserMaster map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserMaster(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserMastersTable createAlias(String alias) {
    return $UserMastersTable(attachedDatabase, alias);
  }
}

class UserMaster extends DataClass implements Insertable<UserMaster> {
  final String id;
  final String name;
  final String? bio;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserMaster({
    required this.id,
    required this.name,
    this.bio,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserMastersCompanion toCompanion(bool nullToAbsent) {
    return UserMastersCompanion(
      id: Value(id),
      name: Value(name),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserMaster.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserMaster(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      bio: serializer.fromJson<String?>(json['bio']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'bio': serializer.toJson<String?>(bio),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserMaster copyWith({
    String? id,
    String? name,
    Value<String?> bio = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserMaster(
    id: id ?? this.id,
    name: name ?? this.name,
    bio: bio.present ? bio.value : this.bio,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserMaster copyWithCompanion(UserMastersCompanion data) {
    return UserMaster(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      bio: data.bio.present ? data.bio.value : this.bio,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserMaster(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('bio: $bio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, bio, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserMaster &&
          other.id == this.id &&
          other.name == this.name &&
          other.bio == this.bio &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserMastersCompanion extends UpdateCompanion<UserMaster> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> bio;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserMastersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.bio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserMastersCompanion.insert({
    required String id,
    required String name,
    this.bio = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserMaster> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? bio,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (bio != null) 'bio': bio,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserMastersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? bio,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserMastersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserMastersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('bio: $bio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserChaptersTable extends UserChapters
    with TableInfo<$UserChaptersTable, UserChapter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserChaptersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _masterIdMeta = const VerificationMeta(
    'masterId',
  );
  @override
  late final GeneratedColumn<String> masterId = GeneratedColumn<String>(
    'master_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _originalTextMeta = const VerificationMeta(
    'originalText',
  );
  @override
  late final GeneratedColumn<String> originalText = GeneratedColumn<String>(
    'original_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptionMeta = const VerificationMeta(
    'transcription',
  );
  @override
  late final GeneratedColumn<String> transcription = GeneratedColumn<String>(
    'transcription',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    masterId,
    parentId,
    sortOrder,
    title,
    originalText,
    transcription,
    translation,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_chapters';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserChapter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('master_id')) {
      context.handle(
        _masterIdMeta,
        masterId.isAcceptableOrUnknown(data['master_id']!, _masterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_masterIdMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('original_text')) {
      context.handle(
        _originalTextMeta,
        originalText.isAcceptableOrUnknown(
          data['original_text']!,
          _originalTextMeta,
        ),
      );
    }
    if (data.containsKey('transcription')) {
      context.handle(
        _transcriptionMeta,
        transcription.isAcceptableOrUnknown(
          data['transcription']!,
          _transcriptionMeta,
        ),
      );
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserChapter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserChapter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      masterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}master_id'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      originalText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_text'],
      ),
      transcription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcription'],
      ),
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserChaptersTable createAlias(String alias) {
    return $UserChaptersTable(attachedDatabase, alias);
  }
}

class UserChapter extends DataClass implements Insertable<UserChapter> {
  final String id;
  final String masterId;
  final String? parentId;
  final int sortOrder;
  final String title;
  final String? originalText;
  final String? transcription;
  final String? translation;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserChapter({
    required this.id,
    required this.masterId,
    this.parentId,
    required this.sortOrder,
    required this.title,
    this.originalText,
    this.transcription,
    this.translation,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['master_id'] = Variable<String>(masterId);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || originalText != null) {
      map['original_text'] = Variable<String>(originalText);
    }
    if (!nullToAbsent || transcription != null) {
      map['transcription'] = Variable<String>(transcription);
    }
    if (!nullToAbsent || translation != null) {
      map['translation'] = Variable<String>(translation);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserChaptersCompanion toCompanion(bool nullToAbsent) {
    return UserChaptersCompanion(
      id: Value(id),
      masterId: Value(masterId),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      sortOrder: Value(sortOrder),
      title: Value(title),
      originalText: originalText == null && nullToAbsent
          ? const Value.absent()
          : Value(originalText),
      transcription: transcription == null && nullToAbsent
          ? const Value.absent()
          : Value(transcription),
      translation: translation == null && nullToAbsent
          ? const Value.absent()
          : Value(translation),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserChapter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserChapter(
      id: serializer.fromJson<String>(json['id']),
      masterId: serializer.fromJson<String>(json['masterId']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      title: serializer.fromJson<String>(json['title']),
      originalText: serializer.fromJson<String?>(json['originalText']),
      transcription: serializer.fromJson<String?>(json['transcription']),
      translation: serializer.fromJson<String?>(json['translation']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'masterId': serializer.toJson<String>(masterId),
      'parentId': serializer.toJson<String?>(parentId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'title': serializer.toJson<String>(title),
      'originalText': serializer.toJson<String?>(originalText),
      'transcription': serializer.toJson<String?>(transcription),
      'translation': serializer.toJson<String?>(translation),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserChapter copyWith({
    String? id,
    String? masterId,
    Value<String?> parentId = const Value.absent(),
    int? sortOrder,
    String? title,
    Value<String?> originalText = const Value.absent(),
    Value<String?> transcription = const Value.absent(),
    Value<String?> translation = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserChapter(
    id: id ?? this.id,
    masterId: masterId ?? this.masterId,
    parentId: parentId.present ? parentId.value : this.parentId,
    sortOrder: sortOrder ?? this.sortOrder,
    title: title ?? this.title,
    originalText: originalText.present ? originalText.value : this.originalText,
    transcription: transcription.present
        ? transcription.value
        : this.transcription,
    translation: translation.present ? translation.value : this.translation,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserChapter copyWithCompanion(UserChaptersCompanion data) {
    return UserChapter(
      id: data.id.present ? data.id.value : this.id,
      masterId: data.masterId.present ? data.masterId.value : this.masterId,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      title: data.title.present ? data.title.value : this.title,
      originalText: data.originalText.present
          ? data.originalText.value
          : this.originalText,
      transcription: data.transcription.present
          ? data.transcription.value
          : this.transcription,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserChapter(')
          ..write('id: $id, ')
          ..write('masterId: $masterId, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('originalText: $originalText, ')
          ..write('transcription: $transcription, ')
          ..write('translation: $translation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    masterId,
    parentId,
    sortOrder,
    title,
    originalText,
    transcription,
    translation,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserChapter &&
          other.id == this.id &&
          other.masterId == this.masterId &&
          other.parentId == this.parentId &&
          other.sortOrder == this.sortOrder &&
          other.title == this.title &&
          other.originalText == this.originalText &&
          other.transcription == this.transcription &&
          other.translation == this.translation &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserChaptersCompanion extends UpdateCompanion<UserChapter> {
  final Value<String> id;
  final Value<String> masterId;
  final Value<String?> parentId;
  final Value<int> sortOrder;
  final Value<String> title;
  final Value<String?> originalText;
  final Value<String?> transcription;
  final Value<String?> translation;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserChaptersCompanion({
    this.id = const Value.absent(),
    this.masterId = const Value.absent(),
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.title = const Value.absent(),
    this.originalText = const Value.absent(),
    this.transcription = const Value.absent(),
    this.translation = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserChaptersCompanion.insert({
    required String id,
    required String masterId,
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required String title,
    this.originalText = const Value.absent(),
    this.transcription = const Value.absent(),
    this.translation = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       masterId = Value(masterId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserChapter> custom({
    Expression<String>? id,
    Expression<String>? masterId,
    Expression<String>? parentId,
    Expression<int>? sortOrder,
    Expression<String>? title,
    Expression<String>? originalText,
    Expression<String>? transcription,
    Expression<String>? translation,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (masterId != null) 'master_id': masterId,
      if (parentId != null) 'parent_id': parentId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (title != null) 'title': title,
      if (originalText != null) 'original_text': originalText,
      if (transcription != null) 'transcription': transcription,
      if (translation != null) 'translation': translation,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserChaptersCompanion copyWith({
    Value<String>? id,
    Value<String>? masterId,
    Value<String?>? parentId,
    Value<int>? sortOrder,
    Value<String>? title,
    Value<String?>? originalText,
    Value<String?>? transcription,
    Value<String?>? translation,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserChaptersCompanion(
      id: id ?? this.id,
      masterId: masterId ?? this.masterId,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      title: title ?? this.title,
      originalText: originalText ?? this.originalText,
      transcription: transcription ?? this.transcription,
      translation: translation ?? this.translation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (masterId.present) {
      map['master_id'] = Variable<String>(masterId.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (originalText.present) {
      map['original_text'] = Variable<String>(originalText.value);
    }
    if (transcription.present) {
      map['transcription'] = Variable<String>(transcription.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserChaptersCompanion(')
          ..write('id: $id, ')
          ..write('masterId: $masterId, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('originalText: $originalText, ')
          ..write('transcription: $transcription, ')
          ..write('translation: $translation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserChapterImagesTable extends UserChapterImages
    with TableInfo<$UserChapterImagesTable, UserChapterImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserChapterImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('image/jpeg'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  List<GeneratedColumn> get $columns => [
    id,
    chapterId,
    bytes,
    mimeType,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_chapter_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserChapterImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserChapterImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserChapterImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserChapterImagesTable createAlias(String alias) {
    return $UserChapterImagesTable(attachedDatabase, alias);
  }
}

class UserChapterImage extends DataClass
    implements Insertable<UserChapterImage> {
  final String id;
  final String chapterId;
  final Uint8List bytes;
  final String mimeType;
  final int sortOrder;
  final DateTime createdAt;
  const UserChapterImage({
    required this.id,
    required this.chapterId,
    required this.bytes,
    required this.mimeType,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['chapter_id'] = Variable<String>(chapterId);
    map['bytes'] = Variable<Uint8List>(bytes);
    map['mime_type'] = Variable<String>(mimeType);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserChapterImagesCompanion toCompanion(bool nullToAbsent) {
    return UserChapterImagesCompanion(
      id: Value(id),
      chapterId: Value(chapterId),
      bytes: Value(bytes),
      mimeType: Value(mimeType),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory UserChapterImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserChapterImage(
      id: serializer.fromJson<String>(json['id']),
      chapterId: serializer.fromJson<String>(json['chapterId']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'chapterId': serializer.toJson<String>(chapterId),
      'bytes': serializer.toJson<Uint8List>(bytes),
      'mimeType': serializer.toJson<String>(mimeType),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserChapterImage copyWith({
    String? id,
    String? chapterId,
    Uint8List? bytes,
    String? mimeType,
    int? sortOrder,
    DateTime? createdAt,
  }) => UserChapterImage(
    id: id ?? this.id,
    chapterId: chapterId ?? this.chapterId,
    bytes: bytes ?? this.bytes,
    mimeType: mimeType ?? this.mimeType,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  UserChapterImage copyWithCompanion(UserChapterImagesCompanion data) {
    return UserChapterImage(
      id: data.id.present ? data.id.value : this.id,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserChapterImage(')
          ..write('id: $id, ')
          ..write('chapterId: $chapterId, ')
          ..write('bytes: $bytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chapterId,
    $driftBlobEquality.hash(bytes),
    mimeType,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserChapterImage &&
          other.id == this.id &&
          other.chapterId == this.chapterId &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          other.mimeType == this.mimeType &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class UserChapterImagesCompanion extends UpdateCompanion<UserChapterImage> {
  final Value<String> id;
  final Value<String> chapterId;
  final Value<Uint8List> bytes;
  final Value<String> mimeType;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const UserChapterImagesCompanion({
    this.id = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.bytes = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserChapterImagesCompanion.insert({
    required String id,
    required String chapterId,
    required Uint8List bytes,
    this.mimeType = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       chapterId = Value(chapterId),
       bytes = Value(bytes),
       createdAt = Value(createdAt);
  static Insertable<UserChapterImage> custom({
    Expression<String>? id,
    Expression<String>? chapterId,
    Expression<Uint8List>? bytes,
    Expression<String>? mimeType,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chapterId != null) 'chapter_id': chapterId,
      if (bytes != null) 'bytes': bytes,
      if (mimeType != null) 'mime_type': mimeType,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserChapterImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? chapterId,
    Value<Uint8List>? bytes,
    Value<String>? mimeType,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return UserChapterImagesCompanion(
      id: id ?? this.id,
      chapterId: chapterId ?? this.chapterId,
      bytes: bytes ?? this.bytes,
      mimeType: mimeType ?? this.mimeType,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserChapterImagesCompanion(')
          ..write('id: $id, ')
          ..write('chapterId: $chapterId, ')
          ..write('bytes: $bytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalFavoritesTable extends LocalFavorites
    with TableInfo<$LocalFavoritesTable, LocalFavorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalFavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pendingRemoteSyncMeta = const VerificationMeta(
    'pendingRemoteSync',
  );
  @override
  late final GeneratedColumn<bool> pendingRemoteSync = GeneratedColumn<bool>(
    'pending_remote_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_remote_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    targetType,
    targetId,
    isFavorite,
    updatedAt,
    pendingRemoteSync,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalFavorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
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
    if (data.containsKey('pending_remote_sync')) {
      context.handle(
        _pendingRemoteSyncMeta,
        pendingRemoteSync.isAcceptableOrUnknown(
          data['pending_remote_sync']!,
          _pendingRemoteSyncMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {targetType, targetId};
  @override
  LocalFavorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalFavorite(
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      pendingRemoteSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_remote_sync'],
      )!,
    );
  }

  @override
  $LocalFavoritesTable createAlias(String alias) {
    return $LocalFavoritesTable(attachedDatabase, alias);
  }
}

class LocalFavorite extends DataClass implements Insertable<LocalFavorite> {
  /// `master` (catalog or own master) or `technique`.
  final String targetType;
  final String targetId;
  final bool isFavorite;
  final DateTime updatedAt;
  final bool pendingRemoteSync;
  const LocalFavorite({
    required this.targetType,
    required this.targetId,
    required this.isFavorite,
    required this.updatedAt,
    required this.pendingRemoteSync,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync);
    return map;
  }

  LocalFavoritesCompanion toCompanion(bool nullToAbsent) {
    return LocalFavoritesCompanion(
      targetType: Value(targetType),
      targetId: Value(targetId),
      isFavorite: Value(isFavorite),
      updatedAt: Value(updatedAt),
      pendingRemoteSync: Value(pendingRemoteSync),
    );
  }

  factory LocalFavorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalFavorite(
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      pendingRemoteSync: serializer.fromJson<bool>(json['pendingRemoteSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'pendingRemoteSync': serializer.toJson<bool>(pendingRemoteSync),
    };
  }

  LocalFavorite copyWith({
    String? targetType,
    String? targetId,
    bool? isFavorite,
    DateTime? updatedAt,
    bool? pendingRemoteSync,
  }) => LocalFavorite(
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    isFavorite: isFavorite ?? this.isFavorite,
    updatedAt: updatedAt ?? this.updatedAt,
    pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
  );
  LocalFavorite copyWithCompanion(LocalFavoritesCompanion data) {
    return LocalFavorite(
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      pendingRemoteSync: data.pendingRemoteSync.present
          ? data.pendingRemoteSync.value
          : this.pendingRemoteSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalFavorite(')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('pendingRemoteSync: $pendingRemoteSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    targetType,
    targetId,
    isFavorite,
    updatedAt,
    pendingRemoteSync,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalFavorite &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.isFavorite == this.isFavorite &&
          other.updatedAt == this.updatedAt &&
          other.pendingRemoteSync == this.pendingRemoteSync);
}

class LocalFavoritesCompanion extends UpdateCompanion<LocalFavorite> {
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<bool> isFavorite;
  final Value<DateTime> updatedAt;
  final Value<bool> pendingRemoteSync;
  final Value<int> rowid;
  const LocalFavoritesCompanion({
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.pendingRemoteSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalFavoritesCompanion.insert({
    required String targetType,
    required String targetId,
    this.isFavorite = const Value.absent(),
    required DateTime updatedAt,
    this.pendingRemoteSync = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : targetType = Value(targetType),
       targetId = Value(targetId),
       updatedAt = Value(updatedAt);
  static Insertable<LocalFavorite> custom({
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<bool>? isFavorite,
    Expression<DateTime>? updatedAt,
    Expression<bool>? pendingRemoteSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (pendingRemoteSync != null) 'pending_remote_sync': pendingRemoteSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalFavoritesCompanion copyWith({
    Value<String>? targetType,
    Value<String>? targetId,
    Value<bool>? isFavorite,
    Value<DateTime>? updatedAt,
    Value<bool>? pendingRemoteSync,
    Value<int>? rowid,
  }) {
    return LocalFavoritesCompanion(
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      isFavorite: isFavorite ?? this.isFavorite,
      updatedAt: updatedAt ?? this.updatedAt,
      pendingRemoteSync: pendingRemoteSync ?? this.pendingRemoteSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (pendingRemoteSync.present) {
      map['pending_remote_sync'] = Variable<bool>(pendingRemoteSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalFavoritesCompanion(')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('pendingRemoteSync: $pendingRemoteSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$HemaDatabase extends GeneratedDatabase {
  _$HemaDatabase(QueryExecutor e) : super(e);
  $HemaDatabaseManager get managers => $HemaDatabaseManager(this);
  late final $AttributionsTable attributions = $AttributionsTable(this);
  late final $ArchivesTable archives = $ArchivesTable(this);
  late final $TraditionsTable traditions = $TraditionsTable(this);
  late final $TraditionTranslationsTable traditionTranslations =
      $TraditionTranslationsTable(this);
  late final $WeaponsTable weapons = $WeaponsTable(this);
  late final $WeaponTranslationsTable weaponTranslations =
      $WeaponTranslationsTable(this);
  late final $MastersTable masters = $MastersTable(this);
  late final $MasterTranslationsTable masterTranslations =
      $MasterTranslationsTable(this);
  late final $ManuscriptsTable manuscripts = $ManuscriptsTable(this);
  late final $ManuscriptTranslationsTable manuscriptTranslations =
      $ManuscriptTranslationsTable(this);
  late final $ChaptersTable chapters = $ChaptersTable(this);
  late final $ChapterTranslationsTable chapterTranslations =
      $ChapterTranslationsTable(this);
  late final $TextPassagesTable textPassages = $TextPassagesTable(this);
  late final $PassageTranslationsTable passageTranslations =
      $PassageTranslationsTable(this);
  late final $DigitalExemplarsTable digitalExemplars = $DigitalExemplarsTable(
    this,
  );
  late final $TechniquesTable techniques = $TechniquesTable(this);
  late final $TechniqueTranslationsTable techniqueTranslations =
      $TechniqueTranslationsTable(this);
  late final $TechniqueSourcesTable techniqueSources = $TechniqueSourcesTable(
    this,
  );
  late final $GlossaryTermsTable glossaryTerms = $GlossaryTermsTable(this);
  late final $GlossaryTranslationsTable glossaryTranslations =
      $GlossaryTranslationsTable(this);
  late final $ImagesTable images = $ImagesTable(this);
  late final $PassageImagesTable passageImages = $PassageImagesTable(this);
  late final $LocalSyncMetaTable localSyncMeta = $LocalSyncMetaTable(this);
  late final $LocalTrainingSessionsTable localTrainingSessions =
      $LocalTrainingSessionsTable(this);
  late final $LocalSessionEntriesTable localSessionEntries =
      $LocalSessionEntriesTable(this);
  late final $LocalNotesTable localNotes = $LocalNotesTable(this);
  late final $LocalNoteImagesTable localNoteImages = $LocalNoteImagesTable(
    this,
  );
  late final $UserMastersTable userMasters = $UserMastersTable(this);
  late final $UserChaptersTable userChapters = $UserChaptersTable(this);
  late final $UserChapterImagesTable userChapterImages =
      $UserChapterImagesTable(this);
  late final $LocalFavoritesTable localFavorites = $LocalFavoritesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    attributions,
    archives,
    traditions,
    traditionTranslations,
    weapons,
    weaponTranslations,
    masters,
    masterTranslations,
    manuscripts,
    manuscriptTranslations,
    chapters,
    chapterTranslations,
    textPassages,
    passageTranslations,
    digitalExemplars,
    techniques,
    techniqueTranslations,
    techniqueSources,
    glossaryTerms,
    glossaryTranslations,
    images,
    passageImages,
    localSyncMeta,
    localTrainingSessions,
    localSessionEntries,
    localNotes,
    localNoteImages,
    userMasters,
    userChapters,
    userChapterImages,
    localFavorites,
  ];
}

typedef $$AttributionsTableCreateCompanionBuilder =
    AttributionsCompanion Function({
      required String id,
      required String sourceName,
      Value<String?> sourceUrl,
      Value<String?> author,
      required String licenseCode,
      Value<String?> licenseUrl,
      Value<DateTime?> retrievedAt,
      Value<String?> attributionText,
      Value<String?> modifications,
      required String approvalStatus,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$AttributionsTableUpdateCompanionBuilder =
    AttributionsCompanion Function({
      Value<String> id,
      Value<String> sourceName,
      Value<String?> sourceUrl,
      Value<String?> author,
      Value<String> licenseCode,
      Value<String?> licenseUrl,
      Value<DateTime?> retrievedAt,
      Value<String?> attributionText,
      Value<String?> modifications,
      Value<String> approvalStatus,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$AttributionsTableFilterComposer
    extends Composer<_$HemaDatabase, $AttributionsTable> {
  $$AttributionsTableFilterComposer({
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

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionText => $composableBuilder(
    column: $table.attributionText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modifications => $composableBuilder(
    column: $table.modifications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttributionsTableOrderingComposer
    extends Composer<_$HemaDatabase, $AttributionsTable> {
  $$AttributionsTableOrderingComposer({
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

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionText => $composableBuilder(
    column: $table.attributionText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modifications => $composableBuilder(
    column: $table.modifications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttributionsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $AttributionsTable> {
  $$AttributionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionText => $composableBuilder(
    column: $table.attributionText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modifications => $composableBuilder(
    column: $table.modifications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$AttributionsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $AttributionsTable,
          Attribution,
          $$AttributionsTableFilterComposer,
          $$AttributionsTableOrderingComposer,
          $$AttributionsTableAnnotationComposer,
          $$AttributionsTableCreateCompanionBuilder,
          $$AttributionsTableUpdateCompanionBuilder,
          (
            Attribution,
            BaseReferences<_$HemaDatabase, $AttributionsTable, Attribution>,
          ),
          Attribution,
          PrefetchHooks Function()
        > {
  $$AttributionsTableTableManager(_$HemaDatabase db, $AttributionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttributionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttributionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttributionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String> licenseCode = const Value.absent(),
                Value<String?> licenseUrl = const Value.absent(),
                Value<DateTime?> retrievedAt = const Value.absent(),
                Value<String?> attributionText = const Value.absent(),
                Value<String?> modifications = const Value.absent(),
                Value<String> approvalStatus = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttributionsCompanion(
                id: id,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                author: author,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                retrievedAt: retrievedAt,
                attributionText: attributionText,
                modifications: modifications,
                approvalStatus: approvalStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceName,
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> author = const Value.absent(),
                required String licenseCode,
                Value<String?> licenseUrl = const Value.absent(),
                Value<DateTime?> retrievedAt = const Value.absent(),
                Value<String?> attributionText = const Value.absent(),
                Value<String?> modifications = const Value.absent(),
                required String approvalStatus,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => AttributionsCompanion.insert(
                id: id,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                author: author,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                retrievedAt: retrievedAt,
                attributionText: attributionText,
                modifications: modifications,
                approvalStatus: approvalStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttributionsTable, Attribution>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $AttributionsTable,
                    Attribution
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttributionsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $AttributionsTable,
      Attribution,
      $$AttributionsTableFilterComposer,
      $$AttributionsTableOrderingComposer,
      $$AttributionsTableAnnotationComposer,
      $$AttributionsTableCreateCompanionBuilder,
      $$AttributionsTableUpdateCompanionBuilder,
      (
        Attribution,
        BaseReferences<_$HemaDatabase, $AttributionsTable, Attribution>,
      ),
      Attribution,
      PrefetchHooks Function()
    >;
typedef $$ArchivesTableCreateCompanionBuilder = ArchivesCompanion Function({
  required String id,
  required String name,
  Value<String?> city,
  Value<String?> country,
  Value<String?> website,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$ArchivesTableUpdateCompanionBuilder = ArchivesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> city,
  Value<String?> country,
  Value<String?> website,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$ArchivesTableFilterComposer
    extends Composer<_$HemaDatabase, $ArchivesTable> {
  $$ArchivesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArchivesTableOrderingComposer
    extends Composer<_$HemaDatabase, $ArchivesTable> {
  $$ArchivesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArchivesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ArchivesTable> {
  $$ArchivesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ArchivesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ArchivesTable,
          Archive,
          $$ArchivesTableFilterComposer,
          $$ArchivesTableOrderingComposer,
          $$ArchivesTableAnnotationComposer,
          $$ArchivesTableCreateCompanionBuilder,
          $$ArchivesTableUpdateCompanionBuilder,
          (Archive, BaseReferences<_$HemaDatabase, $ArchivesTable, Archive>),
          Archive,
          PrefetchHooks Function()
        > {
  $$ArchivesTableTableManager(_$HemaDatabase db, $ArchivesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArchivesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArchivesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArchivesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArchivesCompanion(
                id: id,
                name: name,
                city: city,
                country: country,
                website: website,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> city = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ArchivesCompanion.insert(
                id: id,
                name: name,
                city: city,
                country: country,
                website: website,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ArchivesTable, Archive>(table),
                  BaseReferences<_$HemaDatabase, $ArchivesTable, Archive>(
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

typedef $$ArchivesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ArchivesTable,
      Archive,
      $$ArchivesTableFilterComposer,
      $$ArchivesTableOrderingComposer,
      $$ArchivesTableAnnotationComposer,
      $$ArchivesTableCreateCompanionBuilder,
      $$ArchivesTableUpdateCompanionBuilder,
      (Archive, BaseReferences<_$HemaDatabase, $ArchivesTable, Archive>),
      Archive,
      PrefetchHooks Function()
    >;
typedef $$TraditionsTableCreateCompanionBuilder = TraditionsCompanion Function({
  required String id,
  required String slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$TraditionsTableUpdateCompanionBuilder = TraditionsCompanion Function({
  Value<String> id,
  Value<String> slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$TraditionsTableFilterComposer
    extends Composer<_$HemaDatabase, $TraditionsTable> {
  $$TraditionsTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TraditionsTableOrderingComposer
    extends Composer<_$HemaDatabase, $TraditionsTable> {
  $$TraditionsTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TraditionsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TraditionsTable> {
  $$TraditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$TraditionsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TraditionsTable,
          Tradition,
          $$TraditionsTableFilterComposer,
          $$TraditionsTableOrderingComposer,
          $$TraditionsTableAnnotationComposer,
          $$TraditionsTableCreateCompanionBuilder,
          $$TraditionsTableUpdateCompanionBuilder,
          (
            Tradition,
            BaseReferences<_$HemaDatabase, $TraditionsTable, Tradition>,
          ),
          Tradition,
          PrefetchHooks Function()
        > {
  $$TraditionsTableTableManager(_$HemaDatabase db, $TraditionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TraditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TraditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TraditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TraditionsCompanion(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => TraditionsCompanion.insert(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TraditionsTable, Tradition>(table),
                  BaseReferences<_$HemaDatabase, $TraditionsTable, Tradition>(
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

typedef $$TraditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TraditionsTable,
      Tradition,
      $$TraditionsTableFilterComposer,
      $$TraditionsTableOrderingComposer,
      $$TraditionsTableAnnotationComposer,
      $$TraditionsTableCreateCompanionBuilder,
      $$TraditionsTableUpdateCompanionBuilder,
      (Tradition, BaseReferences<_$HemaDatabase, $TraditionsTable, Tradition>),
      Tradition,
      PrefetchHooks Function()
    >;
typedef $$TraditionTranslationsTableCreateCompanionBuilder =
    TraditionTranslationsCompanion Function({
      required String id,
      required String traditionId,
      required String lang,
      required String name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$TraditionTranslationsTableUpdateCompanionBuilder =
    TraditionTranslationsCompanion Function({
      Value<String> id,
      Value<String> traditionId,
      Value<String> lang,
      Value<String> name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$TraditionTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $TraditionTranslationsTable> {
  $$TraditionTranslationsTableFilterComposer({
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

  ColumnFilters<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TraditionTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $TraditionTranslationsTable> {
  $$TraditionTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TraditionTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TraditionTranslationsTable> {
  $$TraditionTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$TraditionTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TraditionTranslationsTable,
          TraditionTranslation,
          $$TraditionTranslationsTableFilterComposer,
          $$TraditionTranslationsTableOrderingComposer,
          $$TraditionTranslationsTableAnnotationComposer,
          $$TraditionTranslationsTableCreateCompanionBuilder,
          $$TraditionTranslationsTableUpdateCompanionBuilder,
          (
            TraditionTranslation,
            BaseReferences<
              _$HemaDatabase,
              $TraditionTranslationsTable,
              TraditionTranslation
            >,
          ),
          TraditionTranslation,
          PrefetchHooks Function()
        > {
  $$TraditionTranslationsTableTableManager(
    _$HemaDatabase db,
    $TraditionTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TraditionTranslationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TraditionTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TraditionTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> traditionId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TraditionTranslationsCompanion(
                id: id,
                traditionId: traditionId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String traditionId,
                required String lang,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => TraditionTranslationsCompanion.insert(
                id: id,
                traditionId: traditionId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TraditionTranslationsTable,
                    TraditionTranslation
                  >(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $TraditionTranslationsTable,
                    TraditionTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TraditionTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TraditionTranslationsTable,
      TraditionTranslation,
      $$TraditionTranslationsTableFilterComposer,
      $$TraditionTranslationsTableOrderingComposer,
      $$TraditionTranslationsTableAnnotationComposer,
      $$TraditionTranslationsTableCreateCompanionBuilder,
      $$TraditionTranslationsTableUpdateCompanionBuilder,
      (
        TraditionTranslation,
        BaseReferences<
          _$HemaDatabase,
          $TraditionTranslationsTable,
          TraditionTranslation
        >,
      ),
      TraditionTranslation,
      PrefetchHooks Function()
    >;
typedef $$WeaponsTableCreateCompanionBuilder = WeaponsCompanion Function({
  required String id,
  required String slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$WeaponsTableUpdateCompanionBuilder = WeaponsCompanion Function({
  Value<String> id,
  Value<String> slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$WeaponsTableFilterComposer
    extends Composer<_$HemaDatabase, $WeaponsTable> {
  $$WeaponsTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeaponsTableOrderingComposer
    extends Composer<_$HemaDatabase, $WeaponsTable> {
  $$WeaponsTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeaponsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $WeaponsTable> {
  $$WeaponsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$WeaponsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $WeaponsTable,
          Weapon,
          $$WeaponsTableFilterComposer,
          $$WeaponsTableOrderingComposer,
          $$WeaponsTableAnnotationComposer,
          $$WeaponsTableCreateCompanionBuilder,
          $$WeaponsTableUpdateCompanionBuilder,
          (Weapon, BaseReferences<_$HemaDatabase, $WeaponsTable, Weapon>),
          Weapon,
          PrefetchHooks Function()
        > {
  $$WeaponsTableTableManager(_$HemaDatabase db, $WeaponsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeaponsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeaponsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeaponsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeaponsCompanion(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => WeaponsCompanion.insert(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeaponsTable, Weapon>(table),
                  BaseReferences<_$HemaDatabase, $WeaponsTable, Weapon>(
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

typedef $$WeaponsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $WeaponsTable,
      Weapon,
      $$WeaponsTableFilterComposer,
      $$WeaponsTableOrderingComposer,
      $$WeaponsTableAnnotationComposer,
      $$WeaponsTableCreateCompanionBuilder,
      $$WeaponsTableUpdateCompanionBuilder,
      (Weapon, BaseReferences<_$HemaDatabase, $WeaponsTable, Weapon>),
      Weapon,
      PrefetchHooks Function()
    >;
typedef $$WeaponTranslationsTableCreateCompanionBuilder =
    WeaponTranslationsCompanion Function({
      required String id,
      required String weaponId,
      required String lang,
      required String name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$WeaponTranslationsTableUpdateCompanionBuilder =
    WeaponTranslationsCompanion Function({
      Value<String> id,
      Value<String> weaponId,
      Value<String> lang,
      Value<String> name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$WeaponTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $WeaponTranslationsTable> {
  $$WeaponTranslationsTableFilterComposer({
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

  ColumnFilters<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeaponTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $WeaponTranslationsTable> {
  $$WeaponTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeaponTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $WeaponTranslationsTable> {
  $$WeaponTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get weaponId =>
      $composableBuilder(column: $table.weaponId, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$WeaponTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $WeaponTranslationsTable,
          WeaponTranslation,
          $$WeaponTranslationsTableFilterComposer,
          $$WeaponTranslationsTableOrderingComposer,
          $$WeaponTranslationsTableAnnotationComposer,
          $$WeaponTranslationsTableCreateCompanionBuilder,
          $$WeaponTranslationsTableUpdateCompanionBuilder,
          (
            WeaponTranslation,
            BaseReferences<
              _$HemaDatabase,
              $WeaponTranslationsTable,
              WeaponTranslation
            >,
          ),
          WeaponTranslation,
          PrefetchHooks Function()
        > {
  $$WeaponTranslationsTableTableManager(
    _$HemaDatabase db,
    $WeaponTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeaponTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeaponTranslationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeaponTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> weaponId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeaponTranslationsCompanion(
                id: id,
                weaponId: weaponId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String weaponId,
                required String lang,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => WeaponTranslationsCompanion.insert(
                id: id,
                weaponId: weaponId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeaponTranslationsTable, WeaponTranslation>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $WeaponTranslationsTable,
                    WeaponTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeaponTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $WeaponTranslationsTable,
      WeaponTranslation,
      $$WeaponTranslationsTableFilterComposer,
      $$WeaponTranslationsTableOrderingComposer,
      $$WeaponTranslationsTableAnnotationComposer,
      $$WeaponTranslationsTableCreateCompanionBuilder,
      $$WeaponTranslationsTableUpdateCompanionBuilder,
      (
        WeaponTranslation,
        BaseReferences<
          _$HemaDatabase,
          $WeaponTranslationsTable,
          WeaponTranslation
        >,
      ),
      WeaponTranslation,
      PrefetchHooks Function()
    >;
typedef $$MastersTableCreateCompanionBuilder = MastersCompanion Function({
  required String id,
  required String name,
  Value<String?> nameVariants,
  Value<String?> birth,
  Value<String?> death,
  Value<String?> traditionId,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$MastersTableUpdateCompanionBuilder = MastersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> nameVariants,
  Value<String?> birth,
  Value<String?> death,
  Value<String?> traditionId,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$MastersTableFilterComposer
    extends Composer<_$HemaDatabase, $MastersTable> {
  $$MastersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birth => $composableBuilder(
    column: $table.birth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get death => $composableBuilder(
    column: $table.death,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MastersTableOrderingComposer
    extends Composer<_$HemaDatabase, $MastersTable> {
  $$MastersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birth => $composableBuilder(
    column: $table.birth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get death => $composableBuilder(
    column: $table.death,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MastersTableAnnotationComposer
    extends Composer<_$HemaDatabase, $MastersTable> {
  $$MastersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => column,
  );

  GeneratedColumn<String> get birth =>
      $composableBuilder(column: $table.birth, builder: (column) => column);

  GeneratedColumn<String> get death =>
      $composableBuilder(column: $table.death, builder: (column) => column);

  GeneratedColumn<String> get traditionId => $composableBuilder(
    column: $table.traditionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$MastersTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $MastersTable,
          Master,
          $$MastersTableFilterComposer,
          $$MastersTableOrderingComposer,
          $$MastersTableAnnotationComposer,
          $$MastersTableCreateCompanionBuilder,
          $$MastersTableUpdateCompanionBuilder,
          (Master, BaseReferences<_$HemaDatabase, $MastersTable, Master>),
          Master,
          PrefetchHooks Function()
        > {
  $$MastersTableTableManager(_$HemaDatabase db, $MastersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MastersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MastersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MastersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> nameVariants = const Value.absent(),
                Value<String?> birth = const Value.absent(),
                Value<String?> death = const Value.absent(),
                Value<String?> traditionId = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MastersCompanion(
                id: id,
                name: name,
                nameVariants: nameVariants,
                birth: birth,
                death: death,
                traditionId: traditionId,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> nameVariants = const Value.absent(),
                Value<String?> birth = const Value.absent(),
                Value<String?> death = const Value.absent(),
                Value<String?> traditionId = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => MastersCompanion.insert(
                id: id,
                name: name,
                nameVariants: nameVariants,
                birth: birth,
                death: death,
                traditionId: traditionId,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MastersTable, Master>(table),
                  BaseReferences<_$HemaDatabase, $MastersTable, Master>(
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

typedef $$MastersTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $MastersTable,
      Master,
      $$MastersTableFilterComposer,
      $$MastersTableOrderingComposer,
      $$MastersTableAnnotationComposer,
      $$MastersTableCreateCompanionBuilder,
      $$MastersTableUpdateCompanionBuilder,
      (Master, BaseReferences<_$HemaDatabase, $MastersTable, Master>),
      Master,
      PrefetchHooks Function()
    >;
typedef $$MasterTranslationsTableCreateCompanionBuilder =
    MasterTranslationsCompanion Function({
      required String id,
      required String masterId,
      required String lang,
      Value<String?> bio,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$MasterTranslationsTableUpdateCompanionBuilder =
    MasterTranslationsCompanion Function({
      Value<String> id,
      Value<String> masterId,
      Value<String> lang,
      Value<String?> bio,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$MasterTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $MasterTranslationsTable> {
  $$MasterTranslationsTableFilterComposer({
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

  ColumnFilters<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MasterTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $MasterTranslationsTable> {
  $$MasterTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasterTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $MasterTranslationsTable> {
  $$MasterTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get masterId =>
      $composableBuilder(column: $table.masterId, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$MasterTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $MasterTranslationsTable,
          MasterTranslation,
          $$MasterTranslationsTableFilterComposer,
          $$MasterTranslationsTableOrderingComposer,
          $$MasterTranslationsTableAnnotationComposer,
          $$MasterTranslationsTableCreateCompanionBuilder,
          $$MasterTranslationsTableUpdateCompanionBuilder,
          (
            MasterTranslation,
            BaseReferences<
              _$HemaDatabase,
              $MasterTranslationsTable,
              MasterTranslation
            >,
          ),
          MasterTranslation,
          PrefetchHooks Function()
        > {
  $$MasterTranslationsTableTableManager(
    _$HemaDatabase db,
    $MasterTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasterTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MasterTranslationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MasterTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> masterId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MasterTranslationsCompanion(
                id: id,
                masterId: masterId,
                lang: lang,
                bio: bio,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String masterId,
                required String lang,
                Value<String?> bio = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => MasterTranslationsCompanion.insert(
                id: id,
                masterId: masterId,
                lang: lang,
                bio: bio,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MasterTranslationsTable, MasterTranslation>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $MasterTranslationsTable,
                    MasterTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MasterTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $MasterTranslationsTable,
      MasterTranslation,
      $$MasterTranslationsTableFilterComposer,
      $$MasterTranslationsTableOrderingComposer,
      $$MasterTranslationsTableAnnotationComposer,
      $$MasterTranslationsTableCreateCompanionBuilder,
      $$MasterTranslationsTableUpdateCompanionBuilder,
      (
        MasterTranslation,
        BaseReferences<
          _$HemaDatabase,
          $MasterTranslationsTable,
          MasterTranslation
        >,
      ),
      MasterTranslation,
      PrefetchHooks Function()
    >;
typedef $$ManuscriptsTableCreateCompanionBuilder =
    ManuscriptsCompanion Function({
      required String id,
      required String title,
      Value<String?> shelfmark,
      Value<String?> archiveId,
      Value<String?> dating,
      Value<String?> originalLanguage,
      Value<String?> masterId,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$ManuscriptsTableUpdateCompanionBuilder =
    ManuscriptsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> shelfmark,
      Value<String?> archiveId,
      Value<String?> dating,
      Value<String?> originalLanguage,
      Value<String?> masterId,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$ManuscriptsTableFilterComposer
    extends Composer<_$HemaDatabase, $ManuscriptsTable> {
  $$ManuscriptsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dating => $composableBuilder(
    column: $table.dating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ManuscriptsTableOrderingComposer
    extends Composer<_$HemaDatabase, $ManuscriptsTable> {
  $$ManuscriptsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dating => $composableBuilder(
    column: $table.dating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManuscriptsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ManuscriptsTable> {
  $$ManuscriptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get shelfmark =>
      $composableBuilder(column: $table.shelfmark, builder: (column) => column);

  GeneratedColumn<String> get archiveId =>
      $composableBuilder(column: $table.archiveId, builder: (column) => column);

  GeneratedColumn<String> get dating =>
      $composableBuilder(column: $table.dating, builder: (column) => column);

  GeneratedColumn<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get masterId =>
      $composableBuilder(column: $table.masterId, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ManuscriptsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ManuscriptsTable,
          Manuscript,
          $$ManuscriptsTableFilterComposer,
          $$ManuscriptsTableOrderingComposer,
          $$ManuscriptsTableAnnotationComposer,
          $$ManuscriptsTableCreateCompanionBuilder,
          $$ManuscriptsTableUpdateCompanionBuilder,
          (
            Manuscript,
            BaseReferences<_$HemaDatabase, $ManuscriptsTable, Manuscript>,
          ),
          Manuscript,
          PrefetchHooks Function()
        > {
  $$ManuscriptsTableTableManager(_$HemaDatabase db, $ManuscriptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ManuscriptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ManuscriptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ManuscriptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> shelfmark = const Value.absent(),
                Value<String?> archiveId = const Value.absent(),
                Value<String?> dating = const Value.absent(),
                Value<String?> originalLanguage = const Value.absent(),
                Value<String?> masterId = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ManuscriptsCompanion(
                id: id,
                title: title,
                shelfmark: shelfmark,
                archiveId: archiveId,
                dating: dating,
                originalLanguage: originalLanguage,
                masterId: masterId,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> shelfmark = const Value.absent(),
                Value<String?> archiveId = const Value.absent(),
                Value<String?> dating = const Value.absent(),
                Value<String?> originalLanguage = const Value.absent(),
                Value<String?> masterId = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ManuscriptsCompanion.insert(
                id: id,
                title: title,
                shelfmark: shelfmark,
                archiveId: archiveId,
                dating: dating,
                originalLanguage: originalLanguage,
                masterId: masterId,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ManuscriptsTable, Manuscript>(table),
                  BaseReferences<_$HemaDatabase, $ManuscriptsTable, Manuscript>(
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

typedef $$ManuscriptsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ManuscriptsTable,
      Manuscript,
      $$ManuscriptsTableFilterComposer,
      $$ManuscriptsTableOrderingComposer,
      $$ManuscriptsTableAnnotationComposer,
      $$ManuscriptsTableCreateCompanionBuilder,
      $$ManuscriptsTableUpdateCompanionBuilder,
      (
        Manuscript,
        BaseReferences<_$HemaDatabase, $ManuscriptsTable, Manuscript>,
      ),
      Manuscript,
      PrefetchHooks Function()
    >;
typedef $$ManuscriptTranslationsTableCreateCompanionBuilder =
    ManuscriptTranslationsCompanion Function({
      required String id,
      required String manuscriptId,
      required String lang,
      Value<String?> title,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$ManuscriptTranslationsTableUpdateCompanionBuilder =
    ManuscriptTranslationsCompanion Function({
      Value<String> id,
      Value<String> manuscriptId,
      Value<String> lang,
      Value<String?> title,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$ManuscriptTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $ManuscriptTranslationsTable> {
  $$ManuscriptTranslationsTableFilterComposer({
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

  ColumnFilters<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ManuscriptTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $ManuscriptTranslationsTable> {
  $$ManuscriptTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManuscriptTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ManuscriptTranslationsTable> {
  $$ManuscriptTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ManuscriptTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ManuscriptTranslationsTable,
          ManuscriptTranslation,
          $$ManuscriptTranslationsTableFilterComposer,
          $$ManuscriptTranslationsTableOrderingComposer,
          $$ManuscriptTranslationsTableAnnotationComposer,
          $$ManuscriptTranslationsTableCreateCompanionBuilder,
          $$ManuscriptTranslationsTableUpdateCompanionBuilder,
          (
            ManuscriptTranslation,
            BaseReferences<
              _$HemaDatabase,
              $ManuscriptTranslationsTable,
              ManuscriptTranslation
            >,
          ),
          ManuscriptTranslation,
          PrefetchHooks Function()
        > {
  $$ManuscriptTranslationsTableTableManager(
    _$HemaDatabase db,
    $ManuscriptTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ManuscriptTranslationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ManuscriptTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ManuscriptTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manuscriptId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ManuscriptTranslationsCompanion(
                id: id,
                manuscriptId: manuscriptId,
                lang: lang,
                title: title,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manuscriptId,
                required String lang,
                Value<String?> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ManuscriptTranslationsCompanion.insert(
                id: id,
                manuscriptId: manuscriptId,
                lang: lang,
                title: title,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ManuscriptTranslationsTable,
                    ManuscriptTranslation
                  >(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $ManuscriptTranslationsTable,
                    ManuscriptTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ManuscriptTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ManuscriptTranslationsTable,
      ManuscriptTranslation,
      $$ManuscriptTranslationsTableFilterComposer,
      $$ManuscriptTranslationsTableOrderingComposer,
      $$ManuscriptTranslationsTableAnnotationComposer,
      $$ManuscriptTranslationsTableCreateCompanionBuilder,
      $$ManuscriptTranslationsTableUpdateCompanionBuilder,
      (
        ManuscriptTranslation,
        BaseReferences<
          _$HemaDatabase,
          $ManuscriptTranslationsTable,
          ManuscriptTranslation
        >,
      ),
      ManuscriptTranslation,
      PrefetchHooks Function()
    >;
typedef $$ChaptersTableCreateCompanionBuilder = ChaptersCompanion Function({
  required String id,
  required String manuscriptId,
  Value<String?> parentId,
  required int sortOrder,
  required String slug,
  Value<String?> titleSource,
  required String origin,
  required String attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$ChaptersTableUpdateCompanionBuilder = ChaptersCompanion Function({
  Value<String> id,
  Value<String> manuscriptId,
  Value<String?> parentId,
  Value<int> sortOrder,
  Value<String> slug,
  Value<String?> titleSource,
  Value<String> origin,
  Value<String> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$ChaptersTableFilterComposer
    extends Composer<_$HemaDatabase, $ChaptersTable> {
  $$ChaptersTableFilterComposer({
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

  ColumnFilters<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleSource => $composableBuilder(
    column: $table.titleSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChaptersTableOrderingComposer
    extends Composer<_$HemaDatabase, $ChaptersTable> {
  $$ChaptersTableOrderingComposer({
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

  ColumnOrderings<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleSource => $composableBuilder(
    column: $table.titleSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChaptersTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ChaptersTable> {
  $$ChaptersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get titleSource => $composableBuilder(
    column: $table.titleSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ChaptersTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ChaptersTable,
          Chapter,
          $$ChaptersTableFilterComposer,
          $$ChaptersTableOrderingComposer,
          $$ChaptersTableAnnotationComposer,
          $$ChaptersTableCreateCompanionBuilder,
          $$ChaptersTableUpdateCompanionBuilder,
          (Chapter, BaseReferences<_$HemaDatabase, $ChaptersTable, Chapter>),
          Chapter,
          PrefetchHooks Function()
        > {
  $$ChaptersTableTableManager(_$HemaDatabase db, $ChaptersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChaptersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChaptersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChaptersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manuscriptId = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String?> titleSource = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChaptersCompanion(
                id: id,
                manuscriptId: manuscriptId,
                parentId: parentId,
                sortOrder: sortOrder,
                slug: slug,
                titleSource: titleSource,
                origin: origin,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manuscriptId,
                Value<String?> parentId = const Value.absent(),
                required int sortOrder,
                required String slug,
                Value<String?> titleSource = const Value.absent(),
                required String origin,
                required String attributionId,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ChaptersCompanion.insert(
                id: id,
                manuscriptId: manuscriptId,
                parentId: parentId,
                sortOrder: sortOrder,
                slug: slug,
                titleSource: titleSource,
                origin: origin,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChaptersTable, Chapter>(table),
                  BaseReferences<_$HemaDatabase, $ChaptersTable, Chapter>(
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

typedef $$ChaptersTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ChaptersTable,
      Chapter,
      $$ChaptersTableFilterComposer,
      $$ChaptersTableOrderingComposer,
      $$ChaptersTableAnnotationComposer,
      $$ChaptersTableCreateCompanionBuilder,
      $$ChaptersTableUpdateCompanionBuilder,
      (Chapter, BaseReferences<_$HemaDatabase, $ChaptersTable, Chapter>),
      Chapter,
      PrefetchHooks Function()
    >;
typedef $$ChapterTranslationsTableCreateCompanionBuilder =
    ChapterTranslationsCompanion Function({
      required String id,
      required String chapterId,
      required String lang,
      required String title,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$ChapterTranslationsTableUpdateCompanionBuilder =
    ChapterTranslationsCompanion Function({
      Value<String> id,
      Value<String> chapterId,
      Value<String> lang,
      Value<String> title,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$ChapterTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $ChapterTranslationsTable> {
  $$ChapterTranslationsTableFilterComposer({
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

  ColumnFilters<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChapterTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $ChapterTranslationsTable> {
  $$ChapterTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChapterTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ChapterTranslationsTable> {
  $$ChapterTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ChapterTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ChapterTranslationsTable,
          ChapterTranslation,
          $$ChapterTranslationsTableFilterComposer,
          $$ChapterTranslationsTableOrderingComposer,
          $$ChapterTranslationsTableAnnotationComposer,
          $$ChapterTranslationsTableCreateCompanionBuilder,
          $$ChapterTranslationsTableUpdateCompanionBuilder,
          (
            ChapterTranslation,
            BaseReferences<
              _$HemaDatabase,
              $ChapterTranslationsTable,
              ChapterTranslation
            >,
          ),
          ChapterTranslation,
          PrefetchHooks Function()
        > {
  $$ChapterTranslationsTableTableManager(
    _$HemaDatabase db,
    $ChapterTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChapterTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChapterTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ChapterTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> chapterId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChapterTranslationsCompanion(
                id: id,
                chapterId: chapterId,
                lang: lang,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String chapterId,
                required String lang,
                required String title,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ChapterTranslationsCompanion.insert(
                id: id,
                chapterId: chapterId,
                lang: lang,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChapterTranslationsTable, ChapterTranslation>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $ChapterTranslationsTable,
                    ChapterTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChapterTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ChapterTranslationsTable,
      ChapterTranslation,
      $$ChapterTranslationsTableFilterComposer,
      $$ChapterTranslationsTableOrderingComposer,
      $$ChapterTranslationsTableAnnotationComposer,
      $$ChapterTranslationsTableCreateCompanionBuilder,
      $$ChapterTranslationsTableUpdateCompanionBuilder,
      (
        ChapterTranslation,
        BaseReferences<
          _$HemaDatabase,
          $ChapterTranslationsTable,
          ChapterTranslation
        >,
      ),
      ChapterTranslation,
      PrefetchHooks Function()
    >;
typedef $$TextPassagesTableCreateCompanionBuilder =
    TextPassagesCompanion Function({
      required String id,
      required String manuscriptId,
      Value<String?> folioStart,
      Value<String?> folioEnd,
      Value<String?> chapterId,
      required int sortOrder,
      Value<String?> originalText,
      Value<String?> transcription,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$TextPassagesTableUpdateCompanionBuilder =
    TextPassagesCompanion Function({
      Value<String> id,
      Value<String> manuscriptId,
      Value<String?> folioStart,
      Value<String?> folioEnd,
      Value<String?> chapterId,
      Value<int> sortOrder,
      Value<String?> originalText,
      Value<String?> transcription,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$TextPassagesTableFilterComposer
    extends Composer<_$HemaDatabase, $TextPassagesTable> {
  $$TextPassagesTableFilterComposer({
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

  ColumnFilters<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folioStart => $composableBuilder(
    column: $table.folioStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folioEnd => $composableBuilder(
    column: $table.folioEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TextPassagesTableOrderingComposer
    extends Composer<_$HemaDatabase, $TextPassagesTable> {
  $$TextPassagesTableOrderingComposer({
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

  ColumnOrderings<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folioStart => $composableBuilder(
    column: $table.folioStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folioEnd => $composableBuilder(
    column: $table.folioEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TextPassagesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TextPassagesTable> {
  $$TextPassagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get folioStart => $composableBuilder(
    column: $table.folioStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get folioEnd =>
      $composableBuilder(column: $table.folioEnd, builder: (column) => column);

  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$TextPassagesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TextPassagesTable,
          TextPassage,
          $$TextPassagesTableFilterComposer,
          $$TextPassagesTableOrderingComposer,
          $$TextPassagesTableAnnotationComposer,
          $$TextPassagesTableCreateCompanionBuilder,
          $$TextPassagesTableUpdateCompanionBuilder,
          (
            TextPassage,
            BaseReferences<_$HemaDatabase, $TextPassagesTable, TextPassage>,
          ),
          TextPassage,
          PrefetchHooks Function()
        > {
  $$TextPassagesTableTableManager(_$HemaDatabase db, $TextPassagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TextPassagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TextPassagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TextPassagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manuscriptId = const Value.absent(),
                Value<String?> folioStart = const Value.absent(),
                Value<String?> folioEnd = const Value.absent(),
                Value<String?> chapterId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> originalText = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TextPassagesCompanion(
                id: id,
                manuscriptId: manuscriptId,
                folioStart: folioStart,
                folioEnd: folioEnd,
                chapterId: chapterId,
                sortOrder: sortOrder,
                originalText: originalText,
                transcription: transcription,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manuscriptId,
                Value<String?> folioStart = const Value.absent(),
                Value<String?> folioEnd = const Value.absent(),
                Value<String?> chapterId = const Value.absent(),
                required int sortOrder,
                Value<String?> originalText = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => TextPassagesCompanion.insert(
                id: id,
                manuscriptId: manuscriptId,
                folioStart: folioStart,
                folioEnd: folioEnd,
                chapterId: chapterId,
                sortOrder: sortOrder,
                originalText: originalText,
                transcription: transcription,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TextPassagesTable, TextPassage>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $TextPassagesTable,
                    TextPassage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TextPassagesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TextPassagesTable,
      TextPassage,
      $$TextPassagesTableFilterComposer,
      $$TextPassagesTableOrderingComposer,
      $$TextPassagesTableAnnotationComposer,
      $$TextPassagesTableCreateCompanionBuilder,
      $$TextPassagesTableUpdateCompanionBuilder,
      (
        TextPassage,
        BaseReferences<_$HemaDatabase, $TextPassagesTable, TextPassage>,
      ),
      TextPassage,
      PrefetchHooks Function()
    >;
typedef $$PassageTranslationsTableCreateCompanionBuilder =
    PassageTranslationsCompanion Function({
      required String id,
      required String passageId,
      required String lang,
      required String translatedText,
      Value<String?> translator,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<bool> isAiGenerated,
      Value<String> reviewStatus,
      Value<String?> generator,
      Value<int> rowid,
    });
typedef $$PassageTranslationsTableUpdateCompanionBuilder =
    PassageTranslationsCompanion Function({
      Value<String> id,
      Value<String> passageId,
      Value<String> lang,
      Value<String> translatedText,
      Value<String?> translator,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<bool> isAiGenerated,
      Value<String> reviewStatus,
      Value<String?> generator,
      Value<int> rowid,
    });

class $$PassageTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $PassageTranslationsTable> {
  $$PassageTranslationsTableFilterComposer({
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

  ColumnFilters<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translatedText => $composableBuilder(
    column: $table.translatedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translator => $composableBuilder(
    column: $table.translator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PassageTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $PassageTranslationsTable> {
  $$PassageTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translatedText => $composableBuilder(
    column: $table.translatedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translator => $composableBuilder(
    column: $table.translator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PassageTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $PassageTranslationsTable> {
  $$PassageTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get passageId =>
      $composableBuilder(column: $table.passageId, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get translatedText => $composableBuilder(
    column: $table.translatedText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translator => $composableBuilder(
    column: $table.translator,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generator =>
      $composableBuilder(column: $table.generator, builder: (column) => column);
}

class $$PassageTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $PassageTranslationsTable,
          PassageTranslation,
          $$PassageTranslationsTableFilterComposer,
          $$PassageTranslationsTableOrderingComposer,
          $$PassageTranslationsTableAnnotationComposer,
          $$PassageTranslationsTableCreateCompanionBuilder,
          $$PassageTranslationsTableUpdateCompanionBuilder,
          (
            PassageTranslation,
            BaseReferences<
              _$HemaDatabase,
              $PassageTranslationsTable,
              PassageTranslation
            >,
          ),
          PassageTranslation,
          PrefetchHooks Function()
        > {
  $$PassageTranslationsTableTableManager(
    _$HemaDatabase db,
    $PassageTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PassageTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PassageTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PassageTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> passageId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> translatedText = const Value.absent(),
                Value<String?> translator = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PassageTranslationsCompanion(
                id: id,
                passageId: passageId,
                lang: lang,
                translatedText: translatedText,
                translator: translator,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String passageId,
                required String lang,
                required String translatedText,
                Value<String?> translator = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PassageTranslationsCompanion.insert(
                id: id,
                passageId: passageId,
                lang: lang,
                translatedText: translatedText,
                translator: translator,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PassageTranslationsTable, PassageTranslation>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $PassageTranslationsTable,
                    PassageTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PassageTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $PassageTranslationsTable,
      PassageTranslation,
      $$PassageTranslationsTableFilterComposer,
      $$PassageTranslationsTableOrderingComposer,
      $$PassageTranslationsTableAnnotationComposer,
      $$PassageTranslationsTableCreateCompanionBuilder,
      $$PassageTranslationsTableUpdateCompanionBuilder,
      (
        PassageTranslation,
        BaseReferences<
          _$HemaDatabase,
          $PassageTranslationsTable,
          PassageTranslation
        >,
      ),
      PassageTranslation,
      PrefetchHooks Function()
    >;
typedef $$DigitalExemplarsTableCreateCompanionBuilder =
    DigitalExemplarsCompanion Function({
      required String id,
      required String manuscriptId,
      Value<String?> archiveId,
      Value<String?> shelfmark,
      required String archiveOriginalUrl,
      Value<String?> iiifManifestUrl,
      Value<String?> licenseCode,
      Value<String?> licenseUrl,
      Value<bool> isPrimary,
      Value<String?> notes,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$DigitalExemplarsTableUpdateCompanionBuilder =
    DigitalExemplarsCompanion Function({
      Value<String> id,
      Value<String> manuscriptId,
      Value<String?> archiveId,
      Value<String?> shelfmark,
      Value<String> archiveOriginalUrl,
      Value<String?> iiifManifestUrl,
      Value<String?> licenseCode,
      Value<String?> licenseUrl,
      Value<bool> isPrimary,
      Value<String?> notes,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$DigitalExemplarsTableFilterComposer
    extends Composer<_$HemaDatabase, $DigitalExemplarsTable> {
  $$DigitalExemplarsTableFilterComposer({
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

  ColumnFilters<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archiveOriginalUrl => $composableBuilder(
    column: $table.archiveOriginalUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iiifManifestUrl => $composableBuilder(
    column: $table.iiifManifestUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DigitalExemplarsTableOrderingComposer
    extends Composer<_$HemaDatabase, $DigitalExemplarsTable> {
  $$DigitalExemplarsTableOrderingComposer({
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

  ColumnOrderings<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archiveOriginalUrl => $composableBuilder(
    column: $table.archiveOriginalUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iiifManifestUrl => $composableBuilder(
    column: $table.iiifManifestUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DigitalExemplarsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $DigitalExemplarsTable> {
  $$DigitalExemplarsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get archiveId =>
      $composableBuilder(column: $table.archiveId, builder: (column) => column);

  GeneratedColumn<String> get shelfmark =>
      $composableBuilder(column: $table.shelfmark, builder: (column) => column);

  GeneratedColumn<String> get archiveOriginalUrl => $composableBuilder(
    column: $table.archiveOriginalUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iiifManifestUrl => $composableBuilder(
    column: $table.iiifManifestUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$DigitalExemplarsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $DigitalExemplarsTable,
          DigitalExemplar,
          $$DigitalExemplarsTableFilterComposer,
          $$DigitalExemplarsTableOrderingComposer,
          $$DigitalExemplarsTableAnnotationComposer,
          $$DigitalExemplarsTableCreateCompanionBuilder,
          $$DigitalExemplarsTableUpdateCompanionBuilder,
          (
            DigitalExemplar,
            BaseReferences<
              _$HemaDatabase,
              $DigitalExemplarsTable,
              DigitalExemplar
            >,
          ),
          DigitalExemplar,
          PrefetchHooks Function()
        > {
  $$DigitalExemplarsTableTableManager(
    _$HemaDatabase db,
    $DigitalExemplarsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DigitalExemplarsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DigitalExemplarsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DigitalExemplarsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manuscriptId = const Value.absent(),
                Value<String?> archiveId = const Value.absent(),
                Value<String?> shelfmark = const Value.absent(),
                Value<String> archiveOriginalUrl = const Value.absent(),
                Value<String?> iiifManifestUrl = const Value.absent(),
                Value<String?> licenseCode = const Value.absent(),
                Value<String?> licenseUrl = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DigitalExemplarsCompanion(
                id: id,
                manuscriptId: manuscriptId,
                archiveId: archiveId,
                shelfmark: shelfmark,
                archiveOriginalUrl: archiveOriginalUrl,
                iiifManifestUrl: iiifManifestUrl,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                isPrimary: isPrimary,
                notes: notes,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manuscriptId,
                Value<String?> archiveId = const Value.absent(),
                Value<String?> shelfmark = const Value.absent(),
                required String archiveOriginalUrl,
                Value<String?> iiifManifestUrl = const Value.absent(),
                Value<String?> licenseCode = const Value.absent(),
                Value<String?> licenseUrl = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => DigitalExemplarsCompanion.insert(
                id: id,
                manuscriptId: manuscriptId,
                archiveId: archiveId,
                shelfmark: shelfmark,
                archiveOriginalUrl: archiveOriginalUrl,
                iiifManifestUrl: iiifManifestUrl,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                isPrimary: isPrimary,
                notes: notes,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DigitalExemplarsTable, DigitalExemplar>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $DigitalExemplarsTable,
                    DigitalExemplar
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DigitalExemplarsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $DigitalExemplarsTable,
      DigitalExemplar,
      $$DigitalExemplarsTableFilterComposer,
      $$DigitalExemplarsTableOrderingComposer,
      $$DigitalExemplarsTableAnnotationComposer,
      $$DigitalExemplarsTableCreateCompanionBuilder,
      $$DigitalExemplarsTableUpdateCompanionBuilder,
      (
        DigitalExemplar,
        BaseReferences<_$HemaDatabase, $DigitalExemplarsTable, DigitalExemplar>,
      ),
      DigitalExemplar,
      PrefetchHooks Function()
    >;
typedef $$TechniquesTableCreateCompanionBuilder = TechniquesCompanion Function({
  required String id,
  Value<String?> weaponId,
  required String category,
  required String slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<String?> originalName,
  Value<String?> nameVariants,
  Value<String?> reviewStatus,
  Value<int> rowid,
});
typedef $$TechniquesTableUpdateCompanionBuilder = TechniquesCompanion Function({
  Value<String> id,
  Value<String?> weaponId,
  Value<String> category,
  Value<String> slug,
  Value<String?> attributionId,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<String?> originalName,
  Value<String?> nameVariants,
  Value<String?> reviewStatus,
  Value<int> rowid,
});

class $$TechniquesTableFilterComposer
    extends Composer<_$HemaDatabase, $TechniquesTable> {
  $$TechniquesTableFilterComposer({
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

  ColumnFilters<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TechniquesTableOrderingComposer
    extends Composer<_$HemaDatabase, $TechniquesTable> {
  $$TechniquesTableOrderingComposer({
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

  ColumnOrderings<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TechniquesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TechniquesTable> {
  $$TechniquesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get weaponId =>
      $composableBuilder(column: $table.weaponId, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameVariants => $composableBuilder(
    column: $table.nameVariants,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );
}

class $$TechniquesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TechniquesTable,
          Technique,
          $$TechniquesTableFilterComposer,
          $$TechniquesTableOrderingComposer,
          $$TechniquesTableAnnotationComposer,
          $$TechniquesTableCreateCompanionBuilder,
          $$TechniquesTableUpdateCompanionBuilder,
          (
            Technique,
            BaseReferences<_$HemaDatabase, $TechniquesTable, Technique>,
          ),
          Technique,
          PrefetchHooks Function()
        > {
  $$TechniquesTableTableManager(_$HemaDatabase db, $TechniquesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TechniquesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TechniquesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TechniquesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> weaponId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<String?> originalName = const Value.absent(),
                Value<String?> nameVariants = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniquesCompanion(
                id: id,
                weaponId: weaponId,
                category: category,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                originalName: originalName,
                nameVariants: nameVariants,
                reviewStatus: reviewStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> weaponId = const Value.absent(),
                required String category,
                required String slug,
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<String?> originalName = const Value.absent(),
                Value<String?> nameVariants = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniquesCompanion.insert(
                id: id,
                weaponId: weaponId,
                category: category,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                originalName: originalName,
                nameVariants: nameVariants,
                reviewStatus: reviewStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TechniquesTable, Technique>(table),
                  BaseReferences<_$HemaDatabase, $TechniquesTable, Technique>(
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

typedef $$TechniquesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TechniquesTable,
      Technique,
      $$TechniquesTableFilterComposer,
      $$TechniquesTableOrderingComposer,
      $$TechniquesTableAnnotationComposer,
      $$TechniquesTableCreateCompanionBuilder,
      $$TechniquesTableUpdateCompanionBuilder,
      (Technique, BaseReferences<_$HemaDatabase, $TechniquesTable, Technique>),
      Technique,
      PrefetchHooks Function()
    >;
typedef $$TechniqueTranslationsTableCreateCompanionBuilder =
    TechniqueTranslationsCompanion Function({
      required String id,
      required String techniqueId,
      required String lang,
      required String name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<bool> isAiGenerated,
      Value<String?> reviewStatus,
      Value<String?> generator,
      Value<String?> label,
      Value<int> rowid,
    });
typedef $$TechniqueTranslationsTableUpdateCompanionBuilder =
    TechniqueTranslationsCompanion Function({
      Value<String> id,
      Value<String> techniqueId,
      Value<String> lang,
      Value<String> name,
      Value<String?> description,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<bool> isAiGenerated,
      Value<String?> reviewStatus,
      Value<String?> generator,
      Value<String?> label,
      Value<int> rowid,
    });

class $$TechniqueTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $TechniqueTranslationsTable> {
  $$TechniqueTranslationsTableFilterComposer({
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

  ColumnFilters<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TechniqueTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $TechniqueTranslationsTable> {
  $$TechniqueTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TechniqueTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TechniqueTranslationsTable> {
  $$TechniqueTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generator =>
      $composableBuilder(column: $table.generator, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);
}

class $$TechniqueTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TechniqueTranslationsTable,
          TechniqueTranslation,
          $$TechniqueTranslationsTableFilterComposer,
          $$TechniqueTranslationsTableOrderingComposer,
          $$TechniqueTranslationsTableAnnotationComposer,
          $$TechniqueTranslationsTableCreateCompanionBuilder,
          $$TechniqueTranslationsTableUpdateCompanionBuilder,
          (
            TechniqueTranslation,
            BaseReferences<
              _$HemaDatabase,
              $TechniqueTranslationsTable,
              TechniqueTranslation
            >,
          ),
          TechniqueTranslation,
          PrefetchHooks Function()
        > {
  $$TechniqueTranslationsTableTableManager(
    _$HemaDatabase db,
    $TechniqueTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TechniqueTranslationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TechniqueTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TechniqueTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> techniqueId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniqueTranslationsCompanion(
                id: id,
                techniqueId: techniqueId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                label: label,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String techniqueId,
                required String lang,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniqueTranslationsCompanion.insert(
                id: id,
                techniqueId: techniqueId,
                lang: lang,
                name: name,
                description: description,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                label: label,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TechniqueTranslationsTable,
                    TechniqueTranslation
                  >(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $TechniqueTranslationsTable,
                    TechniqueTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TechniqueTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TechniqueTranslationsTable,
      TechniqueTranslation,
      $$TechniqueTranslationsTableFilterComposer,
      $$TechniqueTranslationsTableOrderingComposer,
      $$TechniqueTranslationsTableAnnotationComposer,
      $$TechniqueTranslationsTableCreateCompanionBuilder,
      $$TechniqueTranslationsTableUpdateCompanionBuilder,
      (
        TechniqueTranslation,
        BaseReferences<
          _$HemaDatabase,
          $TechniqueTranslationsTable,
          TechniqueTranslation
        >,
      ),
      TechniqueTranslation,
      PrefetchHooks Function()
    >;
typedef $$TechniqueSourcesTableCreateCompanionBuilder =
    TechniqueSourcesCompanion Function({
      required String id,
      required String techniqueId,
      Value<String?> passageId,
      Value<String?> pageId,
      Value<String?> note,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<String?> role,
      Value<int> rowid,
    });
typedef $$TechniqueSourcesTableUpdateCompanionBuilder =
    TechniqueSourcesCompanion Function({
      Value<String> id,
      Value<String> techniqueId,
      Value<String?> passageId,
      Value<String?> pageId,
      Value<String?> note,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<String?> role,
      Value<int> rowid,
    });

class $$TechniqueSourcesTableFilterComposer
    extends Composer<_$HemaDatabase, $TechniqueSourcesTable> {
  $$TechniqueSourcesTableFilterComposer({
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

  ColumnFilters<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pageId => $composableBuilder(
    column: $table.pageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TechniqueSourcesTableOrderingComposer
    extends Composer<_$HemaDatabase, $TechniqueSourcesTable> {
  $$TechniqueSourcesTableOrderingComposer({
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

  ColumnOrderings<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pageId => $composableBuilder(
    column: $table.pageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TechniqueSourcesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $TechniqueSourcesTable> {
  $$TechniqueSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passageId =>
      $composableBuilder(column: $table.passageId, builder: (column) => column);

  GeneratedColumn<String> get pageId =>
      $composableBuilder(column: $table.pageId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);
}

class $$TechniqueSourcesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $TechniqueSourcesTable,
          TechniqueSource,
          $$TechniqueSourcesTableFilterComposer,
          $$TechniqueSourcesTableOrderingComposer,
          $$TechniqueSourcesTableAnnotationComposer,
          $$TechniqueSourcesTableCreateCompanionBuilder,
          $$TechniqueSourcesTableUpdateCompanionBuilder,
          (
            TechniqueSource,
            BaseReferences<
              _$HemaDatabase,
              $TechniqueSourcesTable,
              TechniqueSource
            >,
          ),
          TechniqueSource,
          PrefetchHooks Function()
        > {
  $$TechniqueSourcesTableTableManager(
    _$HemaDatabase db,
    $TechniqueSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TechniqueSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TechniqueSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TechniqueSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> techniqueId = const Value.absent(),
                Value<String?> passageId = const Value.absent(),
                Value<String?> pageId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<String?> role = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniqueSourcesCompanion(
                id: id,
                techniqueId: techniqueId,
                passageId: passageId,
                pageId: pageId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                role: role,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String techniqueId,
                Value<String?> passageId = const Value.absent(),
                Value<String?> pageId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<String?> role = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TechniqueSourcesCompanion.insert(
                id: id,
                techniqueId: techniqueId,
                passageId: passageId,
                pageId: pageId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                role: role,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TechniqueSourcesTable, TechniqueSource>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $TechniqueSourcesTable,
                    TechniqueSource
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TechniqueSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $TechniqueSourcesTable,
      TechniqueSource,
      $$TechniqueSourcesTableFilterComposer,
      $$TechniqueSourcesTableOrderingComposer,
      $$TechniqueSourcesTableAnnotationComposer,
      $$TechniqueSourcesTableCreateCompanionBuilder,
      $$TechniqueSourcesTableUpdateCompanionBuilder,
      (
        TechniqueSource,
        BaseReferences<_$HemaDatabase, $TechniqueSourcesTable, TechniqueSource>,
      ),
      TechniqueSource,
      PrefetchHooks Function()
    >;
typedef $$GlossaryTermsTableCreateCompanionBuilder =
    GlossaryTermsCompanion Function({
      required String id,
      required String slug,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<String?> originalName,
      Value<String?> reviewStatus,
      Value<int> rowid,
    });
typedef $$GlossaryTermsTableUpdateCompanionBuilder =
    GlossaryTermsCompanion Function({
      Value<String> id,
      Value<String> slug,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<String?> originalName,
      Value<String?> reviewStatus,
      Value<int> rowid,
    });

class $$GlossaryTermsTableFilterComposer
    extends Composer<_$HemaDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GlossaryTermsTableOrderingComposer
    extends Composer<_$HemaDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GlossaryTermsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );
}

class $$GlossaryTermsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $GlossaryTermsTable,
          GlossaryTerm,
          $$GlossaryTermsTableFilterComposer,
          $$GlossaryTermsTableOrderingComposer,
          $$GlossaryTermsTableAnnotationComposer,
          $$GlossaryTermsTableCreateCompanionBuilder,
          $$GlossaryTermsTableUpdateCompanionBuilder,
          (
            GlossaryTerm,
            BaseReferences<_$HemaDatabase, $GlossaryTermsTable, GlossaryTerm>,
          ),
          GlossaryTerm,
          PrefetchHooks Function()
        > {
  $$GlossaryTermsTableTableManager(_$HemaDatabase db, $GlossaryTermsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossaryTermsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossaryTermsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlossaryTermsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<String?> originalName = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossaryTermsCompanion(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                originalName: originalName,
                reviewStatus: reviewStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<String?> originalName = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossaryTermsCompanion.insert(
                id: id,
                slug: slug,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                originalName: originalName,
                reviewStatus: reviewStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GlossaryTermsTable, GlossaryTerm>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $GlossaryTermsTable,
                    GlossaryTerm
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GlossaryTermsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $GlossaryTermsTable,
      GlossaryTerm,
      $$GlossaryTermsTableFilterComposer,
      $$GlossaryTermsTableOrderingComposer,
      $$GlossaryTermsTableAnnotationComposer,
      $$GlossaryTermsTableCreateCompanionBuilder,
      $$GlossaryTermsTableUpdateCompanionBuilder,
      (
        GlossaryTerm,
        BaseReferences<_$HemaDatabase, $GlossaryTermsTable, GlossaryTerm>,
      ),
      GlossaryTerm,
      PrefetchHooks Function()
    >;
typedef $$GlossaryTranslationsTableCreateCompanionBuilder =
    GlossaryTranslationsCompanion Function({
      required String id,
      required String termId,
      required String lang,
      required String term,
      Value<String?> definition,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<bool> isAiGenerated,
      Value<String?> reviewStatus,
      Value<String?> generator,
      Value<String?> label,
      Value<int> rowid,
    });
typedef $$GlossaryTranslationsTableUpdateCompanionBuilder =
    GlossaryTranslationsCompanion Function({
      Value<String> id,
      Value<String> termId,
      Value<String> lang,
      Value<String> term,
      Value<String?> definition,
      Value<String?> attributionId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<bool> isAiGenerated,
      Value<String?> reviewStatus,
      Value<String?> generator,
      Value<String?> label,
      Value<int> rowid,
    });

class $$GlossaryTranslationsTableFilterComposer
    extends Composer<_$HemaDatabase, $GlossaryTranslationsTable> {
  $$GlossaryTranslationsTableFilterComposer({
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

  ColumnFilters<String> get termId => $composableBuilder(
    column: $table.termId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get term => $composableBuilder(
    column: $table.term,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GlossaryTranslationsTableOrderingComposer
    extends Composer<_$HemaDatabase, $GlossaryTranslationsTable> {
  $$GlossaryTranslationsTableOrderingComposer({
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

  ColumnOrderings<String> get termId => $composableBuilder(
    column: $table.termId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get term => $composableBuilder(
    column: $table.term,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generator => $composableBuilder(
    column: $table.generator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GlossaryTranslationsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $GlossaryTranslationsTable> {
  $$GlossaryTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get termId =>
      $composableBuilder(column: $table.termId, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get term =>
      $composableBuilder(column: $table.term, builder: (column) => column);

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAiGenerated => $composableBuilder(
    column: $table.isAiGenerated,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generator =>
      $composableBuilder(column: $table.generator, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);
}

class $$GlossaryTranslationsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $GlossaryTranslationsTable,
          GlossaryTranslation,
          $$GlossaryTranslationsTableFilterComposer,
          $$GlossaryTranslationsTableOrderingComposer,
          $$GlossaryTranslationsTableAnnotationComposer,
          $$GlossaryTranslationsTableCreateCompanionBuilder,
          $$GlossaryTranslationsTableUpdateCompanionBuilder,
          (
            GlossaryTranslation,
            BaseReferences<
              _$HemaDatabase,
              $GlossaryTranslationsTable,
              GlossaryTranslation
            >,
          ),
          GlossaryTranslation,
          PrefetchHooks Function()
        > {
  $$GlossaryTranslationsTableTableManager(
    _$HemaDatabase db,
    $GlossaryTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossaryTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossaryTranslationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GlossaryTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> termId = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> term = const Value.absent(),
                Value<String?> definition = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossaryTranslationsCompanion(
                id: id,
                termId: termId,
                lang: lang,
                term: term,
                definition: definition,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                label: label,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String termId,
                required String lang,
                required String term,
                Value<String?> definition = const Value.absent(),
                Value<String?> attributionId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<bool> isAiGenerated = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<String?> generator = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlossaryTranslationsCompanion.insert(
                id: id,
                termId: termId,
                lang: lang,
                term: term,
                definition: definition,
                attributionId: attributionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                isAiGenerated: isAiGenerated,
                reviewStatus: reviewStatus,
                generator: generator,
                label: label,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GlossaryTranslationsTable, GlossaryTranslation>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $GlossaryTranslationsTable,
                    GlossaryTranslation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GlossaryTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $GlossaryTranslationsTable,
      GlossaryTranslation,
      $$GlossaryTranslationsTableFilterComposer,
      $$GlossaryTranslationsTableOrderingComposer,
      $$GlossaryTranslationsTableAnnotationComposer,
      $$GlossaryTranslationsTableCreateCompanionBuilder,
      $$GlossaryTranslationsTableUpdateCompanionBuilder,
      (
        GlossaryTranslation,
        BaseReferences<
          _$HemaDatabase,
          $GlossaryTranslationsTable,
          GlossaryTranslation
        >,
      ),
      GlossaryTranslation,
      PrefetchHooks Function()
    >;
typedef $$ImagesTableCreateCompanionBuilder = ImagesCompanion Function({
  required String id,
  required String archiveId,
  Value<String?> manuscriptId,
  required String shelfmark,
  Value<String?> folio,
  Value<String?> label,
  required String iiifSourceUrl,
  Value<String?> viewerUrl,
  required String licenseCode,
  Value<String?> licenseUrl,
  required String attributionId,
  required String storagePath,
  Value<String?> publicUrl,
  Value<String?> mimeType,
  Value<int?> width,
  Value<int?> height,
  Value<int?> bytes,
  Value<String?> notes,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  required int contentVersion,
  Value<int> rowid,
});
typedef $$ImagesTableUpdateCompanionBuilder = ImagesCompanion Function({
  Value<String> id,
  Value<String> archiveId,
  Value<String?> manuscriptId,
  Value<String> shelfmark,
  Value<String?> folio,
  Value<String?> label,
  Value<String> iiifSourceUrl,
  Value<String?> viewerUrl,
  Value<String> licenseCode,
  Value<String?> licenseUrl,
  Value<String> attributionId,
  Value<String> storagePath,
  Value<String?> publicUrl,
  Value<String?> mimeType,
  Value<int?> width,
  Value<int?> height,
  Value<int?> bytes,
  Value<String?> notes,
  Value<DateTime?> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> contentVersion,
  Value<int> rowid,
});

class $$ImagesTableFilterComposer
    extends Composer<_$HemaDatabase, $ImagesTable> {
  $$ImagesTableFilterComposer({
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

  ColumnFilters<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folio => $composableBuilder(
    column: $table.folio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iiifSourceUrl => $composableBuilder(
    column: $table.iiifSourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get viewerUrl => $composableBuilder(
    column: $table.viewerUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publicUrl => $composableBuilder(
    column: $table.publicUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImagesTableOrderingComposer
    extends Composer<_$HemaDatabase, $ImagesTable> {
  $$ImagesTableOrderingComposer({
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

  ColumnOrderings<String> get archiveId => $composableBuilder(
    column: $table.archiveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shelfmark => $composableBuilder(
    column: $table.shelfmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folio => $composableBuilder(
    column: $table.folio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iiifSourceUrl => $composableBuilder(
    column: $table.iiifSourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viewerUrl => $composableBuilder(
    column: $table.viewerUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publicUrl => $composableBuilder(
    column: $table.publicUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImagesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $ImagesTable> {
  $$ImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get archiveId =>
      $composableBuilder(column: $table.archiveId, builder: (column) => column);

  GeneratedColumn<String> get manuscriptId => $composableBuilder(
    column: $table.manuscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shelfmark =>
      $composableBuilder(column: $table.shelfmark, builder: (column) => column);

  GeneratedColumn<String> get folio =>
      $composableBuilder(column: $table.folio, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get iiifSourceUrl => $composableBuilder(
    column: $table.iiifSourceUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get viewerUrl =>
      $composableBuilder(column: $table.viewerUrl, builder: (column) => column);

  GeneratedColumn<String> get licenseCode => $composableBuilder(
    column: $table.licenseCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseUrl => $composableBuilder(
    column: $table.licenseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionId => $composableBuilder(
    column: $table.attributionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get publicUrl =>
      $composableBuilder(column: $table.publicUrl, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$ImagesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $ImagesTable,
          Image,
          $$ImagesTableFilterComposer,
          $$ImagesTableOrderingComposer,
          $$ImagesTableAnnotationComposer,
          $$ImagesTableCreateCompanionBuilder,
          $$ImagesTableUpdateCompanionBuilder,
          (Image, BaseReferences<_$HemaDatabase, $ImagesTable, Image>),
          Image,
          PrefetchHooks Function()
        > {
  $$ImagesTableTableManager(_$HemaDatabase db, $ImagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> archiveId = const Value.absent(),
                Value<String?> manuscriptId = const Value.absent(),
                Value<String> shelfmark = const Value.absent(),
                Value<String?> folio = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<String> iiifSourceUrl = const Value.absent(),
                Value<String?> viewerUrl = const Value.absent(),
                Value<String> licenseCode = const Value.absent(),
                Value<String?> licenseUrl = const Value.absent(),
                Value<String> attributionId = const Value.absent(),
                Value<String> storagePath = const Value.absent(),
                Value<String?> publicUrl = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int?> bytes = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImagesCompanion(
                id: id,
                archiveId: archiveId,
                manuscriptId: manuscriptId,
                shelfmark: shelfmark,
                folio: folio,
                label: label,
                iiifSourceUrl: iiifSourceUrl,
                viewerUrl: viewerUrl,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                attributionId: attributionId,
                storagePath: storagePath,
                publicUrl: publicUrl,
                mimeType: mimeType,
                width: width,
                height: height,
                bytes: bytes,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String archiveId,
                Value<String?> manuscriptId = const Value.absent(),
                required String shelfmark,
                Value<String?> folio = const Value.absent(),
                Value<String?> label = const Value.absent(),
                required String iiifSourceUrl,
                Value<String?> viewerUrl = const Value.absent(),
                required String licenseCode,
                Value<String?> licenseUrl = const Value.absent(),
                required String attributionId,
                required String storagePath,
                Value<String?> publicUrl = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int?> bytes = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => ImagesCompanion.insert(
                id: id,
                archiveId: archiveId,
                manuscriptId: manuscriptId,
                shelfmark: shelfmark,
                folio: folio,
                label: label,
                iiifSourceUrl: iiifSourceUrl,
                viewerUrl: viewerUrl,
                licenseCode: licenseCode,
                licenseUrl: licenseUrl,
                attributionId: attributionId,
                storagePath: storagePath,
                publicUrl: publicUrl,
                mimeType: mimeType,
                width: width,
                height: height,
                bytes: bytes,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImagesTable, Image>(table),
                  BaseReferences<_$HemaDatabase, $ImagesTable, Image>(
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

typedef $$ImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $ImagesTable,
      Image,
      $$ImagesTableFilterComposer,
      $$ImagesTableOrderingComposer,
      $$ImagesTableAnnotationComposer,
      $$ImagesTableCreateCompanionBuilder,
      $$ImagesTableUpdateCompanionBuilder,
      (Image, BaseReferences<_$HemaDatabase, $ImagesTable, Image>),
      Image,
      PrefetchHooks Function()
    >;
typedef $$PassageImagesTableCreateCompanionBuilder =
    PassageImagesCompanion Function({
      required String id,
      required String passageId,
      required String imageId,
      Value<String?> figureLabel,
      Value<int> sortOrder,
      Value<String> assignmentConfidence,
      Value<String?> notes,
      Value<String?> reviewStatus,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      required int contentVersion,
      Value<int> rowid,
    });
typedef $$PassageImagesTableUpdateCompanionBuilder =
    PassageImagesCompanion Function({
      Value<String> id,
      Value<String> passageId,
      Value<String> imageId,
      Value<String?> figureLabel,
      Value<int> sortOrder,
      Value<String> assignmentConfidence,
      Value<String?> notes,
      Value<String?> reviewStatus,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> contentVersion,
      Value<int> rowid,
    });

class $$PassageImagesTableFilterComposer
    extends Composer<_$HemaDatabase, $PassageImagesTable> {
  $$PassageImagesTableFilterComposer({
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

  ColumnFilters<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageId => $composableBuilder(
    column: $table.imageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get figureLabel => $composableBuilder(
    column: $table.figureLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignmentConfidence => $composableBuilder(
    column: $table.assignmentConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PassageImagesTableOrderingComposer
    extends Composer<_$HemaDatabase, $PassageImagesTable> {
  $$PassageImagesTableOrderingComposer({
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

  ColumnOrderings<String> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageId => $composableBuilder(
    column: $table.imageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get figureLabel => $composableBuilder(
    column: $table.figureLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignmentConfidence => $composableBuilder(
    column: $table.assignmentConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PassageImagesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $PassageImagesTable> {
  $$PassageImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get passageId =>
      $composableBuilder(column: $table.passageId, builder: (column) => column);

  GeneratedColumn<String> get imageId =>
      $composableBuilder(column: $table.imageId, builder: (column) => column);

  GeneratedColumn<String> get figureLabel => $composableBuilder(
    column: $table.figureLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get assignmentConfidence => $composableBuilder(
    column: $table.assignmentConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );
}

class $$PassageImagesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $PassageImagesTable,
          PassageImage,
          $$PassageImagesTableFilterComposer,
          $$PassageImagesTableOrderingComposer,
          $$PassageImagesTableAnnotationComposer,
          $$PassageImagesTableCreateCompanionBuilder,
          $$PassageImagesTableUpdateCompanionBuilder,
          (
            PassageImage,
            BaseReferences<_$HemaDatabase, $PassageImagesTable, PassageImage>,
          ),
          PassageImage,
          PrefetchHooks Function()
        > {
  $$PassageImagesTableTableManager(_$HemaDatabase db, $PassageImagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PassageImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PassageImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PassageImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> passageId = const Value.absent(),
                Value<String> imageId = const Value.absent(),
                Value<String?> figureLabel = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> assignmentConfidence = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PassageImagesCompanion(
                id: id,
                passageId: passageId,
                imageId: imageId,
                figureLabel: figureLabel,
                sortOrder: sortOrder,
                assignmentConfidence: assignmentConfidence,
                notes: notes,
                reviewStatus: reviewStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String passageId,
                required String imageId,
                Value<String?> figureLabel = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> assignmentConfidence = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> reviewStatus = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                required int contentVersion,
                Value<int> rowid = const Value.absent(),
              }) => PassageImagesCompanion.insert(
                id: id,
                passageId: passageId,
                imageId: imageId,
                figureLabel: figureLabel,
                sortOrder: sortOrder,
                assignmentConfidence: assignmentConfidence,
                notes: notes,
                reviewStatus: reviewStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                contentVersion: contentVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PassageImagesTable, PassageImage>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $PassageImagesTable,
                    PassageImage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PassageImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $PassageImagesTable,
      PassageImage,
      $$PassageImagesTableFilterComposer,
      $$PassageImagesTableOrderingComposer,
      $$PassageImagesTableAnnotationComposer,
      $$PassageImagesTableCreateCompanionBuilder,
      $$PassageImagesTableUpdateCompanionBuilder,
      (
        PassageImage,
        BaseReferences<_$HemaDatabase, $PassageImagesTable, PassageImage>,
      ),
      PassageImage,
      PrefetchHooks Function()
    >;
typedef $$LocalSyncMetaTableCreateCompanionBuilder =
    LocalSyncMetaCompanion Function({
      Value<int> id,
      Value<int> lastContentVersion,
      Value<DateTime?> lastSyncAt,
      Value<String?> lastError,
      Value<int> lastRowCount,
    });
typedef $$LocalSyncMetaTableUpdateCompanionBuilder =
    LocalSyncMetaCompanion Function({
      Value<int> id,
      Value<int> lastContentVersion,
      Value<DateTime?> lastSyncAt,
      Value<String?> lastError,
      Value<int> lastRowCount,
    });

class $$LocalSyncMetaTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalSyncMetaTable> {
  $$LocalSyncMetaTableFilterComposer({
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

  ColumnFilters<int> get lastContentVersion => $composableBuilder(
    column: $table.lastContentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastRowCount => $composableBuilder(
    column: $table.lastRowCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSyncMetaTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalSyncMetaTable> {
  $$LocalSyncMetaTableOrderingComposer({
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

  ColumnOrderings<int> get lastContentVersion => $composableBuilder(
    column: $table.lastContentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastRowCount => $composableBuilder(
    column: $table.lastRowCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSyncMetaTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalSyncMetaTable> {
  $$LocalSyncMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lastContentVersion => $composableBuilder(
    column: $table.lastContentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get lastRowCount => $composableBuilder(
    column: $table.lastRowCount,
    builder: (column) => column,
  );
}

class $$LocalSyncMetaTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalSyncMetaTable,
          LocalSyncMetaData,
          $$LocalSyncMetaTableFilterComposer,
          $$LocalSyncMetaTableOrderingComposer,
          $$LocalSyncMetaTableAnnotationComposer,
          $$LocalSyncMetaTableCreateCompanionBuilder,
          $$LocalSyncMetaTableUpdateCompanionBuilder,
          (
            LocalSyncMetaData,
            BaseReferences<
              _$HemaDatabase,
              $LocalSyncMetaTable,
              LocalSyncMetaData
            >,
          ),
          LocalSyncMetaData,
          PrefetchHooks Function()
        > {
  $$LocalSyncMetaTableTableManager(_$HemaDatabase db, $LocalSyncMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSyncMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSyncMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSyncMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lastContentVersion = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> lastRowCount = const Value.absent(),
              }) => LocalSyncMetaCompanion(
                id: id,
                lastContentVersion: lastContentVersion,
                lastSyncAt: lastSyncAt,
                lastError: lastError,
                lastRowCount: lastRowCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lastContentVersion = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> lastRowCount = const Value.absent(),
              }) => LocalSyncMetaCompanion.insert(
                id: id,
                lastContentVersion: lastContentVersion,
                lastSyncAt: lastSyncAt,
                lastError: lastError,
                lastRowCount: lastRowCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSyncMetaTable, LocalSyncMetaData>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $LocalSyncMetaTable,
                    LocalSyncMetaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSyncMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalSyncMetaTable,
      LocalSyncMetaData,
      $$LocalSyncMetaTableFilterComposer,
      $$LocalSyncMetaTableOrderingComposer,
      $$LocalSyncMetaTableAnnotationComposer,
      $$LocalSyncMetaTableCreateCompanionBuilder,
      $$LocalSyncMetaTableUpdateCompanionBuilder,
      (
        LocalSyncMetaData,
        BaseReferences<_$HemaDatabase, $LocalSyncMetaTable, LocalSyncMetaData>,
      ),
      LocalSyncMetaData,
      PrefetchHooks Function()
    >;
typedef $$LocalTrainingSessionsTableCreateCompanionBuilder =
    LocalTrainingSessionsCompanion Function({
      required String id,
      required String title,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<String?> remoteId,
      Value<bool> pendingRemoteSync,
      Value<bool> pendingRemoteDelete,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$LocalTrainingSessionsTableUpdateCompanionBuilder =
    LocalTrainingSessionsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<String?> remoteId,
      Value<bool> pendingRemoteSync,
      Value<bool> pendingRemoteDelete,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalTrainingSessionsTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalTrainingSessionsTable> {
  $$LocalTrainingSessionsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalTrainingSessionsTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalTrainingSessionsTable> {
  $$LocalTrainingSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalTrainingSessionsTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalTrainingSessionsTable> {
  $$LocalTrainingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalTrainingSessionsTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalTrainingSessionsTable,
          LocalTrainingSession,
          $$LocalTrainingSessionsTableFilterComposer,
          $$LocalTrainingSessionsTableOrderingComposer,
          $$LocalTrainingSessionsTableAnnotationComposer,
          $$LocalTrainingSessionsTableCreateCompanionBuilder,
          $$LocalTrainingSessionsTableUpdateCompanionBuilder,
          (
            LocalTrainingSession,
            BaseReferences<
              _$HemaDatabase,
              $LocalTrainingSessionsTable,
              LocalTrainingSession
            >,
          ),
          LocalTrainingSession,
          PrefetchHooks Function()
        > {
  $$LocalTrainingSessionsTableTableManager(
    _$HemaDatabase db,
    $LocalTrainingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalTrainingSessionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalTrainingSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalTrainingSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<bool> pendingRemoteDelete = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTrainingSessionsCompanion(
                id: id,
                title: title,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                remoteId: remoteId,
                pendingRemoteSync: pendingRemoteSync,
                pendingRemoteDelete: pendingRemoteDelete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<bool> pendingRemoteDelete = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalTrainingSessionsCompanion.insert(
                id: id,
                title: title,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                remoteId: remoteId,
                pendingRemoteSync: pendingRemoteSync,
                pendingRemoteDelete: pendingRemoteDelete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalTrainingSessionsTable,
                    LocalTrainingSession
                  >(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $LocalTrainingSessionsTable,
                    LocalTrainingSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalTrainingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalTrainingSessionsTable,
      LocalTrainingSession,
      $$LocalTrainingSessionsTableFilterComposer,
      $$LocalTrainingSessionsTableOrderingComposer,
      $$LocalTrainingSessionsTableAnnotationComposer,
      $$LocalTrainingSessionsTableCreateCompanionBuilder,
      $$LocalTrainingSessionsTableUpdateCompanionBuilder,
      (
        LocalTrainingSession,
        BaseReferences<
          _$HemaDatabase,
          $LocalTrainingSessionsTable,
          LocalTrainingSession
        >,
      ),
      LocalTrainingSession,
      PrefetchHooks Function()
    >;
typedef $$LocalSessionEntriesTableCreateCompanionBuilder =
    LocalSessionEntriesCompanion Function({
      required String id,
      required String sessionId,
      Value<String?> drillId,
      Value<String?> techniqueId,
      Value<int?> durationSeconds,
      Value<String?> notes,
      Value<int> sortOrder,
      Value<bool> pendingRemoteSync,
      Value<bool> pendingRemoteDelete,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$LocalSessionEntriesTableUpdateCompanionBuilder =
    LocalSessionEntriesCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String?> drillId,
      Value<String?> techniqueId,
      Value<int?> durationSeconds,
      Value<String?> notes,
      Value<int> sortOrder,
      Value<bool> pendingRemoteSync,
      Value<bool> pendingRemoteDelete,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalSessionEntriesTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalSessionEntriesTable> {
  $$LocalSessionEntriesTableFilterComposer({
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

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSessionEntriesTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalSessionEntriesTable> {
  $$LocalSessionEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSessionEntriesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalSessionEntriesTable> {
  $$LocalSessionEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get drillId =>
      $composableBuilder(column: $table.drillId, builder: (column) => column);

  GeneratedColumn<String> get techniqueId => $composableBuilder(
    column: $table.techniqueId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pendingRemoteDelete => $composableBuilder(
    column: $table.pendingRemoteDelete,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalSessionEntriesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalSessionEntriesTable,
          LocalSessionEntry,
          $$LocalSessionEntriesTableFilterComposer,
          $$LocalSessionEntriesTableOrderingComposer,
          $$LocalSessionEntriesTableAnnotationComposer,
          $$LocalSessionEntriesTableCreateCompanionBuilder,
          $$LocalSessionEntriesTableUpdateCompanionBuilder,
          (
            LocalSessionEntry,
            BaseReferences<
              _$HemaDatabase,
              $LocalSessionEntriesTable,
              LocalSessionEntry
            >,
          ),
          LocalSessionEntry,
          PrefetchHooks Function()
        > {
  $$LocalSessionEntriesTableTableManager(
    _$HemaDatabase db,
    $LocalSessionEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSessionEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSessionEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalSessionEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String?> drillId = const Value.absent(),
                Value<String?> techniqueId = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<bool> pendingRemoteDelete = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalSessionEntriesCompanion(
                id: id,
                sessionId: sessionId,
                drillId: drillId,
                techniqueId: techniqueId,
                durationSeconds: durationSeconds,
                notes: notes,
                sortOrder: sortOrder,
                pendingRemoteSync: pendingRemoteSync,
                pendingRemoteDelete: pendingRemoteDelete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                Value<String?> drillId = const Value.absent(),
                Value<String?> techniqueId = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<bool> pendingRemoteDelete = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalSessionEntriesCompanion.insert(
                id: id,
                sessionId: sessionId,
                drillId: drillId,
                techniqueId: techniqueId,
                durationSeconds: durationSeconds,
                notes: notes,
                sortOrder: sortOrder,
                pendingRemoteSync: pendingRemoteSync,
                pendingRemoteDelete: pendingRemoteDelete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSessionEntriesTable, LocalSessionEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$HemaDatabase,
                    $LocalSessionEntriesTable,
                    LocalSessionEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSessionEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalSessionEntriesTable,
      LocalSessionEntry,
      $$LocalSessionEntriesTableFilterComposer,
      $$LocalSessionEntriesTableOrderingComposer,
      $$LocalSessionEntriesTableAnnotationComposer,
      $$LocalSessionEntriesTableCreateCompanionBuilder,
      $$LocalSessionEntriesTableUpdateCompanionBuilder,
      (
        LocalSessionEntry,
        BaseReferences<
          _$HemaDatabase,
          $LocalSessionEntriesTable,
          LocalSessionEntry
        >,
      ),
      LocalSessionEntry,
      PrefetchHooks Function()
    >;
typedef $$LocalNotesTableCreateCompanionBuilder = LocalNotesCompanion Function({
  required String targetType,
  required String targetId,
  Value<String> body,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$LocalNotesTableUpdateCompanionBuilder = LocalNotesCompanion Function({
  Value<String> targetType,
  Value<String> targetId,
  Value<String> body,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$LocalNotesTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalNotesTable> {
  $$LocalNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalNotesTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalNotesTable> {
  $$LocalNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalNotesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalNotesTable> {
  $$LocalNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalNotesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalNotesTable,
          LocalNote,
          $$LocalNotesTableFilterComposer,
          $$LocalNotesTableOrderingComposer,
          $$LocalNotesTableAnnotationComposer,
          $$LocalNotesTableCreateCompanionBuilder,
          $$LocalNotesTableUpdateCompanionBuilder,
          (
            LocalNote,
            BaseReferences<_$HemaDatabase, $LocalNotesTable, LocalNote>,
          ),
          LocalNote,
          PrefetchHooks Function()
        > {
  $$LocalNotesTableTableManager(_$HemaDatabase db, $LocalNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNotesCompanion(
                targetType: targetType,
                targetId: targetId,
                body: body,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String targetType,
                required String targetId,
                Value<String> body = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalNotesCompanion.insert(
                targetType: targetType,
                targetId: targetId,
                body: body,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalNotesTable, LocalNote>(table),
                  BaseReferences<_$HemaDatabase, $LocalNotesTable, LocalNote>(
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

typedef $$LocalNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalNotesTable,
      LocalNote,
      $$LocalNotesTableFilterComposer,
      $$LocalNotesTableOrderingComposer,
      $$LocalNotesTableAnnotationComposer,
      $$LocalNotesTableCreateCompanionBuilder,
      $$LocalNotesTableUpdateCompanionBuilder,
      (LocalNote, BaseReferences<_$HemaDatabase, $LocalNotesTable, LocalNote>),
      LocalNote,
      PrefetchHooks Function()
    >;
typedef $$LocalNoteImagesTableCreateCompanionBuilder =
    LocalNoteImagesCompanion Function({
      required String id,
      required String targetType,
      required String targetId,
      Value<String?> localPath,
      required Uint8List bytes,
      Value<String> mimeType,
      Value<int> sortOrder,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$LocalNoteImagesTableUpdateCompanionBuilder =
    LocalNoteImagesCompanion Function({
      Value<String> id,
      Value<String> targetType,
      Value<String> targetId,
      Value<String?> localPath,
      Value<Uint8List> bytes,
      Value<String> mimeType,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LocalNoteImagesTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalNoteImagesTable> {
  $$LocalNoteImagesTableFilterComposer({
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

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalNoteImagesTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalNoteImagesTable> {
  $$LocalNoteImagesTableOrderingComposer({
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

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalNoteImagesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalNoteImagesTable> {
  $$LocalNoteImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalNoteImagesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalNoteImagesTable,
          LocalNoteImage,
          $$LocalNoteImagesTableFilterComposer,
          $$LocalNoteImagesTableOrderingComposer,
          $$LocalNoteImagesTableAnnotationComposer,
          $$LocalNoteImagesTableCreateCompanionBuilder,
          $$LocalNoteImagesTableUpdateCompanionBuilder,
          (
            LocalNoteImage,
            BaseReferences<
              _$HemaDatabase,
              $LocalNoteImagesTable,
              LocalNoteImage
            >,
          ),
          LocalNoteImage,
          PrefetchHooks Function()
        > {
  $$LocalNoteImagesTableTableManager(
    _$HemaDatabase db,
    $LocalNoteImagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalNoteImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalNoteImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalNoteImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNoteImagesCompanion(
                id: id,
                targetType: targetType,
                targetId: targetId,
                localPath: localPath,
                bytes: bytes,
                mimeType: mimeType,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String targetType,
                required String targetId,
                Value<String?> localPath = const Value.absent(),
                required Uint8List bytes,
                Value<String> mimeType = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalNoteImagesCompanion.insert(
                id: id,
                targetType: targetType,
                targetId: targetId,
                localPath: localPath,
                bytes: bytes,
                mimeType: mimeType,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalNoteImagesTable, LocalNoteImage>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $LocalNoteImagesTable,
                    LocalNoteImage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalNoteImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalNoteImagesTable,
      LocalNoteImage,
      $$LocalNoteImagesTableFilterComposer,
      $$LocalNoteImagesTableOrderingComposer,
      $$LocalNoteImagesTableAnnotationComposer,
      $$LocalNoteImagesTableCreateCompanionBuilder,
      $$LocalNoteImagesTableUpdateCompanionBuilder,
      (
        LocalNoteImage,
        BaseReferences<_$HemaDatabase, $LocalNoteImagesTable, LocalNoteImage>,
      ),
      LocalNoteImage,
      PrefetchHooks Function()
    >;
typedef $$UserMastersTableCreateCompanionBuilder =
    UserMastersCompanion Function({
      required String id,
      required String name,
      Value<String?> bio,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserMastersTableUpdateCompanionBuilder =
    UserMastersCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> bio,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserMastersTableFilterComposer
    extends Composer<_$HemaDatabase, $UserMastersTable> {
  $$UserMastersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserMastersTableOrderingComposer
    extends Composer<_$HemaDatabase, $UserMastersTable> {
  $$UserMastersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserMastersTableAnnotationComposer
    extends Composer<_$HemaDatabase, $UserMastersTable> {
  $$UserMastersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserMastersTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $UserMastersTable,
          UserMaster,
          $$UserMastersTableFilterComposer,
          $$UserMastersTableOrderingComposer,
          $$UserMastersTableAnnotationComposer,
          $$UserMastersTableCreateCompanionBuilder,
          $$UserMastersTableUpdateCompanionBuilder,
          (
            UserMaster,
            BaseReferences<_$HemaDatabase, $UserMastersTable, UserMaster>,
          ),
          UserMaster,
          PrefetchHooks Function()
        > {
  $$UserMastersTableTableManager(_$HemaDatabase db, $UserMastersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserMastersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserMastersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserMastersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserMastersCompanion(
                id: id,
                name: name,
                bio: bio,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> bio = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserMastersCompanion.insert(
                id: id,
                name: name,
                bio: bio,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserMastersTable, UserMaster>(table),
                  BaseReferences<_$HemaDatabase, $UserMastersTable, UserMaster>(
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

typedef $$UserMastersTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $UserMastersTable,
      UserMaster,
      $$UserMastersTableFilterComposer,
      $$UserMastersTableOrderingComposer,
      $$UserMastersTableAnnotationComposer,
      $$UserMastersTableCreateCompanionBuilder,
      $$UserMastersTableUpdateCompanionBuilder,
      (
        UserMaster,
        BaseReferences<_$HemaDatabase, $UserMastersTable, UserMaster>,
      ),
      UserMaster,
      PrefetchHooks Function()
    >;
typedef $$UserChaptersTableCreateCompanionBuilder =
    UserChaptersCompanion Function({
      required String id,
      required String masterId,
      Value<String?> parentId,
      Value<int> sortOrder,
      required String title,
      Value<String?> originalText,
      Value<String?> transcription,
      Value<String?> translation,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserChaptersTableUpdateCompanionBuilder =
    UserChaptersCompanion Function({
      Value<String> id,
      Value<String> masterId,
      Value<String?> parentId,
      Value<int> sortOrder,
      Value<String> title,
      Value<String?> originalText,
      Value<String?> transcription,
      Value<String?> translation,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserChaptersTableFilterComposer
    extends Composer<_$HemaDatabase, $UserChaptersTable> {
  $$UserChaptersTableFilterComposer({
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

  ColumnFilters<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserChaptersTableOrderingComposer
    extends Composer<_$HemaDatabase, $UserChaptersTable> {
  $$UserChaptersTableOrderingComposer({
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

  ColumnOrderings<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserChaptersTableAnnotationComposer
    extends Composer<_$HemaDatabase, $UserChaptersTable> {
  $$UserChaptersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get masterId =>
      $composableBuilder(column: $table.masterId, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserChaptersTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $UserChaptersTable,
          UserChapter,
          $$UserChaptersTableFilterComposer,
          $$UserChaptersTableOrderingComposer,
          $$UserChaptersTableAnnotationComposer,
          $$UserChaptersTableCreateCompanionBuilder,
          $$UserChaptersTableUpdateCompanionBuilder,
          (
            UserChapter,
            BaseReferences<_$HemaDatabase, $UserChaptersTable, UserChapter>,
          ),
          UserChapter,
          PrefetchHooks Function()
        > {
  $$UserChaptersTableTableManager(_$HemaDatabase db, $UserChaptersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserChaptersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserChaptersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserChaptersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> masterId = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> originalText = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserChaptersCompanion(
                id: id,
                masterId: masterId,
                parentId: parentId,
                sortOrder: sortOrder,
                title: title,
                originalText: originalText,
                transcription: transcription,
                translation: translation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String masterId,
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required String title,
                Value<String?> originalText = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserChaptersCompanion.insert(
                id: id,
                masterId: masterId,
                parentId: parentId,
                sortOrder: sortOrder,
                title: title,
                originalText: originalText,
                transcription: transcription,
                translation: translation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserChaptersTable, UserChapter>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $UserChaptersTable,
                    UserChapter
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserChaptersTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $UserChaptersTable,
      UserChapter,
      $$UserChaptersTableFilterComposer,
      $$UserChaptersTableOrderingComposer,
      $$UserChaptersTableAnnotationComposer,
      $$UserChaptersTableCreateCompanionBuilder,
      $$UserChaptersTableUpdateCompanionBuilder,
      (
        UserChapter,
        BaseReferences<_$HemaDatabase, $UserChaptersTable, UserChapter>,
      ),
      UserChapter,
      PrefetchHooks Function()
    >;
typedef $$UserChapterImagesTableCreateCompanionBuilder =
    UserChapterImagesCompanion Function({
      required String id,
      required String chapterId,
      required Uint8List bytes,
      Value<String> mimeType,
      Value<int> sortOrder,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$UserChapterImagesTableUpdateCompanionBuilder =
    UserChapterImagesCompanion Function({
      Value<String> id,
      Value<String> chapterId,
      Value<Uint8List> bytes,
      Value<String> mimeType,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$UserChapterImagesTableFilterComposer
    extends Composer<_$HemaDatabase, $UserChapterImagesTable> {
  $$UserChapterImagesTableFilterComposer({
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

  ColumnFilters<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserChapterImagesTableOrderingComposer
    extends Composer<_$HemaDatabase, $UserChapterImagesTable> {
  $$UserChapterImagesTableOrderingComposer({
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

  ColumnOrderings<String> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserChapterImagesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $UserChapterImagesTable> {
  $$UserChapterImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserChapterImagesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $UserChapterImagesTable,
          UserChapterImage,
          $$UserChapterImagesTableFilterComposer,
          $$UserChapterImagesTableOrderingComposer,
          $$UserChapterImagesTableAnnotationComposer,
          $$UserChapterImagesTableCreateCompanionBuilder,
          $$UserChapterImagesTableUpdateCompanionBuilder,
          (
            UserChapterImage,
            BaseReferences<
              _$HemaDatabase,
              $UserChapterImagesTable,
              UserChapterImage
            >,
          ),
          UserChapterImage,
          PrefetchHooks Function()
        > {
  $$UserChapterImagesTableTableManager(
    _$HemaDatabase db,
    $UserChapterImagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserChapterImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserChapterImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserChapterImagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> chapterId = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserChapterImagesCompanion(
                id: id,
                chapterId: chapterId,
                bytes: bytes,
                mimeType: mimeType,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String chapterId,
                required Uint8List bytes,
                Value<String> mimeType = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => UserChapterImagesCompanion.insert(
                id: id,
                chapterId: chapterId,
                bytes: bytes,
                mimeType: mimeType,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserChapterImagesTable, UserChapterImage>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $UserChapterImagesTable,
                    UserChapterImage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserChapterImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $UserChapterImagesTable,
      UserChapterImage,
      $$UserChapterImagesTableFilterComposer,
      $$UserChapterImagesTableOrderingComposer,
      $$UserChapterImagesTableAnnotationComposer,
      $$UserChapterImagesTableCreateCompanionBuilder,
      $$UserChapterImagesTableUpdateCompanionBuilder,
      (
        UserChapterImage,
        BaseReferences<
          _$HemaDatabase,
          $UserChapterImagesTable,
          UserChapterImage
        >,
      ),
      UserChapterImage,
      PrefetchHooks Function()
    >;
typedef $$LocalFavoritesTableCreateCompanionBuilder =
    LocalFavoritesCompanion Function({
      required String targetType,
      required String targetId,
      Value<bool> isFavorite,
      required DateTime updatedAt,
      Value<bool> pendingRemoteSync,
      Value<int> rowid,
    });
typedef $$LocalFavoritesTableUpdateCompanionBuilder =
    LocalFavoritesCompanion Function({
      Value<String> targetType,
      Value<String> targetId,
      Value<bool> isFavorite,
      Value<DateTime> updatedAt,
      Value<bool> pendingRemoteSync,
      Value<int> rowid,
    });

class $$LocalFavoritesTableFilterComposer
    extends Composer<_$HemaDatabase, $LocalFavoritesTable> {
  $$LocalFavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalFavoritesTableOrderingComposer
    extends Composer<_$HemaDatabase, $LocalFavoritesTable> {
  $$LocalFavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalFavoritesTableAnnotationComposer
    extends Composer<_$HemaDatabase, $LocalFavoritesTable> {
  $$LocalFavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get pendingRemoteSync => $composableBuilder(
    column: $table.pendingRemoteSync,
    builder: (column) => column,
  );
}

class $$LocalFavoritesTableTableManager
    extends
        RootTableManager<
          _$HemaDatabase,
          $LocalFavoritesTable,
          LocalFavorite,
          $$LocalFavoritesTableFilterComposer,
          $$LocalFavoritesTableOrderingComposer,
          $$LocalFavoritesTableAnnotationComposer,
          $$LocalFavoritesTableCreateCompanionBuilder,
          $$LocalFavoritesTableUpdateCompanionBuilder,
          (
            LocalFavorite,
            BaseReferences<_$HemaDatabase, $LocalFavoritesTable, LocalFavorite>,
          ),
          LocalFavorite,
          PrefetchHooks Function()
        > {
  $$LocalFavoritesTableTableManager(
    _$HemaDatabase db,
    $LocalFavoritesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalFavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalFavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalFavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFavoritesCompanion(
                targetType: targetType,
                targetId: targetId,
                isFavorite: isFavorite,
                updatedAt: updatedAt,
                pendingRemoteSync: pendingRemoteSync,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String targetType,
                required String targetId,
                Value<bool> isFavorite = const Value.absent(),
                required DateTime updatedAt,
                Value<bool> pendingRemoteSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFavoritesCompanion.insert(
                targetType: targetType,
                targetId: targetId,
                isFavorite: isFavorite,
                updatedAt: updatedAt,
                pendingRemoteSync: pendingRemoteSync,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalFavoritesTable, LocalFavorite>(table),
                  BaseReferences<
                    _$HemaDatabase,
                    $LocalFavoritesTable,
                    LocalFavorite
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalFavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$HemaDatabase,
      $LocalFavoritesTable,
      LocalFavorite,
      $$LocalFavoritesTableFilterComposer,
      $$LocalFavoritesTableOrderingComposer,
      $$LocalFavoritesTableAnnotationComposer,
      $$LocalFavoritesTableCreateCompanionBuilder,
      $$LocalFavoritesTableUpdateCompanionBuilder,
      (
        LocalFavorite,
        BaseReferences<_$HemaDatabase, $LocalFavoritesTable, LocalFavorite>,
      ),
      LocalFavorite,
      PrefetchHooks Function()
    >;

class $HemaDatabaseManager {
  final _$HemaDatabase _db;
  $HemaDatabaseManager(this._db);
  $$AttributionsTableTableManager get attributions =>
      $$AttributionsTableTableManager(_db, _db.attributions);
  $$ArchivesTableTableManager get archives =>
      $$ArchivesTableTableManager(_db, _db.archives);
  $$TraditionsTableTableManager get traditions =>
      $$TraditionsTableTableManager(_db, _db.traditions);
  $$TraditionTranslationsTableTableManager get traditionTranslations =>
      $$TraditionTranslationsTableTableManager(_db, _db.traditionTranslations);
  $$WeaponsTableTableManager get weapons =>
      $$WeaponsTableTableManager(_db, _db.weapons);
  $$WeaponTranslationsTableTableManager get weaponTranslations =>
      $$WeaponTranslationsTableTableManager(_db, _db.weaponTranslations);
  $$MastersTableTableManager get masters =>
      $$MastersTableTableManager(_db, _db.masters);
  $$MasterTranslationsTableTableManager get masterTranslations =>
      $$MasterTranslationsTableTableManager(_db, _db.masterTranslations);
  $$ManuscriptsTableTableManager get manuscripts =>
      $$ManuscriptsTableTableManager(_db, _db.manuscripts);
  $$ManuscriptTranslationsTableTableManager get manuscriptTranslations =>
      $$ManuscriptTranslationsTableTableManager(
        _db,
        _db.manuscriptTranslations,
      );
  $$ChaptersTableTableManager get chapters =>
      $$ChaptersTableTableManager(_db, _db.chapters);
  $$ChapterTranslationsTableTableManager get chapterTranslations =>
      $$ChapterTranslationsTableTableManager(_db, _db.chapterTranslations);
  $$TextPassagesTableTableManager get textPassages =>
      $$TextPassagesTableTableManager(_db, _db.textPassages);
  $$PassageTranslationsTableTableManager get passageTranslations =>
      $$PassageTranslationsTableTableManager(_db, _db.passageTranslations);
  $$DigitalExemplarsTableTableManager get digitalExemplars =>
      $$DigitalExemplarsTableTableManager(_db, _db.digitalExemplars);
  $$TechniquesTableTableManager get techniques =>
      $$TechniquesTableTableManager(_db, _db.techniques);
  $$TechniqueTranslationsTableTableManager get techniqueTranslations =>
      $$TechniqueTranslationsTableTableManager(_db, _db.techniqueTranslations);
  $$TechniqueSourcesTableTableManager get techniqueSources =>
      $$TechniqueSourcesTableTableManager(_db, _db.techniqueSources);
  $$GlossaryTermsTableTableManager get glossaryTerms =>
      $$GlossaryTermsTableTableManager(_db, _db.glossaryTerms);
  $$GlossaryTranslationsTableTableManager get glossaryTranslations =>
      $$GlossaryTranslationsTableTableManager(_db, _db.glossaryTranslations);
  $$ImagesTableTableManager get images =>
      $$ImagesTableTableManager(_db, _db.images);
  $$PassageImagesTableTableManager get passageImages =>
      $$PassageImagesTableTableManager(_db, _db.passageImages);
  $$LocalSyncMetaTableTableManager get localSyncMeta =>
      $$LocalSyncMetaTableTableManager(_db, _db.localSyncMeta);
  $$LocalTrainingSessionsTableTableManager get localTrainingSessions =>
      $$LocalTrainingSessionsTableTableManager(_db, _db.localTrainingSessions);
  $$LocalSessionEntriesTableTableManager get localSessionEntries =>
      $$LocalSessionEntriesTableTableManager(_db, _db.localSessionEntries);
  $$LocalNotesTableTableManager get localNotes =>
      $$LocalNotesTableTableManager(_db, _db.localNotes);
  $$LocalNoteImagesTableTableManager get localNoteImages =>
      $$LocalNoteImagesTableTableManager(_db, _db.localNoteImages);
  $$UserMastersTableTableManager get userMasters =>
      $$UserMastersTableTableManager(_db, _db.userMasters);
  $$UserChaptersTableTableManager get userChapters =>
      $$UserChaptersTableTableManager(_db, _db.userChapters);
  $$UserChapterImagesTableTableManager get userChapterImages =>
      $$UserChapterImagesTableTableManager(_db, _db.userChapterImages);
  $$LocalFavoritesTableTableManager get localFavorites =>
      $$LocalFavoritesTableTableManager(_db, _db.localFavorites);
}
