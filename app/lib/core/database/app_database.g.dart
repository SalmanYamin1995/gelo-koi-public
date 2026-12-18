// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _initialBalancePaisaMeta =
      const VerificationMeta('initialBalancePaisa');
  @override
  late final GeneratedColumn<int> initialBalancePaisa = GeneratedColumn<int>(
      'initial_balance_paisa', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('wallet'));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0xFF0D9488));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        name,
        type,
        initialBalancePaisa,
        icon,
        colorHex,
        sortOrder,
        isArchived
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(Insertable<Account> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('initial_balance_paisa')) {
      context.handle(
          _initialBalancePaisaMeta,
          initialBalancePaisa.isAcceptableOrUnknown(
              data['initial_balance_paisa']!, _initialBalancePaisaMeta));
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      initialBalancePaisa: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}initial_balance_paisa'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_hex'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final String type;
  final int initialBalancePaisa;
  final String icon;
  final int colorHex;
  final int sortOrder;
  final bool isArchived;
  const Account(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      required this.type,
      required this.initialBalancePaisa,
      required this.icon,
      required this.colorHex,
      required this.sortOrder,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['initial_balance_paisa'] = Variable<int>(initialBalancePaisa);
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<int>(colorHex);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      type: Value(type),
      initialBalancePaisa: Value(initialBalancePaisa),
      icon: Value(icon),
      colorHex: Value(colorHex),
      sortOrder: Value(sortOrder),
      isArchived: Value(isArchived),
    );
  }

  factory Account.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      initialBalancePaisa:
          serializer.fromJson<int>(json['initialBalancePaisa']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'initialBalancePaisa': serializer.toJson<int>(initialBalancePaisa),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<int>(colorHex),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  Account copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          String? type,
          int? initialBalancePaisa,
          String? icon,
          int? colorHex,
          int? sortOrder,
          bool? isArchived}) =>
      Account(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        type: type ?? this.type,
        initialBalancePaisa: initialBalancePaisa ?? this.initialBalancePaisa,
        icon: icon ?? this.icon,
        colorHex: colorHex ?? this.colorHex,
        sortOrder: sortOrder ?? this.sortOrder,
        isArchived: isArchived ?? this.isArchived,
      );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      initialBalancePaisa: data.initialBalancePaisa.present
          ? data.initialBalancePaisa.value
          : this.initialBalancePaisa,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('initialBalancePaisa: $initialBalancePaisa, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, deletedAt, name,
      type, initialBalancePaisa, icon, colorHex, sortOrder, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.type == this.type &&
          other.initialBalancePaisa == this.initialBalancePaisa &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.sortOrder == this.sortOrder &&
          other.isArchived == this.isArchived);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<String> type;
  final Value<int> initialBalancePaisa;
  final Value<String> icon;
  final Value<int> colorHex;
  final Value<int> sortOrder;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.initialBalancePaisa = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    required String type,
    this.initialBalancePaisa = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name),
        type = Value(type);
  static Insertable<Account> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? initialBalancePaisa,
    Expression<String>? icon,
    Expression<int>? colorHex,
    Expression<int>? sortOrder,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (initialBalancePaisa != null)
        'initial_balance_paisa': initialBalancePaisa,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<String>? type,
      Value<int>? initialBalancePaisa,
      Value<String>? icon,
      Value<int>? colorHex,
      Value<int>? sortOrder,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return AccountsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      type: type ?? this.type,
      initialBalancePaisa: initialBalancePaisa ?? this.initialBalancePaisa,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (initialBalancePaisa.present) {
      map['initial_balance_paisa'] = Variable<int>(initialBalancePaisa.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('initialBalancePaisa: $initialBalancePaisa, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('category'));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0xFF2563EB));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isSystemMeta =
      const VerificationMeta('isSystem');
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
      'is_system', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_system" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _systemKeyMeta =
      const VerificationMeta('systemKey');
  @override
  late final GeneratedColumn<String> systemKey = GeneratedColumn<String>(
      'system_key', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        name,
        type,
        icon,
        colorHex,
        sortOrder,
        isSystem,
        systemKey,
        isArchived
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('is_system')) {
      context.handle(_isSystemMeta,
          isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta));
    }
    if (data.containsKey('system_key')) {
      context.handle(_systemKeyMeta,
          systemKey.isAcceptableOrUnknown(data['system_key']!, _systemKeyMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_hex'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      isSystem: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_system'])!,
      systemKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}system_key']),
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final String type;
  final String icon;
  final int colorHex;
  final int sortOrder;
  final bool isSystem;
  final String? systemKey;
  final bool isArchived;
  const Category(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      required this.type,
      required this.icon,
      required this.colorHex,
      required this.sortOrder,
      required this.isSystem,
      this.systemKey,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<int>(colorHex);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_system'] = Variable<bool>(isSystem);
    if (!nullToAbsent || systemKey != null) {
      map['system_key'] = Variable<String>(systemKey);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      type: Value(type),
      icon: Value(icon),
      colorHex: Value(colorHex),
      sortOrder: Value(sortOrder),
      isSystem: Value(isSystem),
      systemKey: systemKey == null && nullToAbsent
          ? const Value.absent()
          : Value(systemKey),
      isArchived: Value(isArchived),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      systemKey: serializer.fromJson<String?>(json['systemKey']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<int>(colorHex),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isSystem': serializer.toJson<bool>(isSystem),
      'systemKey': serializer.toJson<String?>(systemKey),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  Category copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          String? type,
          String? icon,
          int? colorHex,
          int? sortOrder,
          bool? isSystem,
          Value<String?> systemKey = const Value.absent(),
          bool? isArchived}) =>
      Category(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        type: type ?? this.type,
        icon: icon ?? this.icon,
        colorHex: colorHex ?? this.colorHex,
        sortOrder: sortOrder ?? this.sortOrder,
        isSystem: isSystem ?? this.isSystem,
        systemKey: systemKey.present ? systemKey.value : this.systemKey,
        isArchived: isArchived ?? this.isArchived,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      systemKey: data.systemKey.present ? data.systemKey.value : this.systemKey,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('systemKey: $systemKey, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, deletedAt, name,
      type, icon, colorHex, sortOrder, isSystem, systemKey, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.type == this.type &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.sortOrder == this.sortOrder &&
          other.isSystem == this.isSystem &&
          other.systemKey == this.systemKey &&
          other.isArchived == this.isArchived);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<String> type;
  final Value<String> icon;
  final Value<int> colorHex;
  final Value<int> sortOrder;
  final Value<bool> isSystem;
  final Value<String?> systemKey;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.systemKey = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    required String type,
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.systemKey = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name),
        type = Value(type);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? icon,
    Expression<int>? colorHex,
    Expression<int>? sortOrder,
    Expression<bool>? isSystem,
    Expression<String>? systemKey,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isSystem != null) 'is_system': isSystem,
      if (systemKey != null) 'system_key': systemKey,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<String>? type,
      Value<String>? icon,
      Value<int>? colorHex,
      Value<int>? sortOrder,
      Value<bool>? isSystem,
      Value<String?>? systemKey,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
      isSystem: isSystem ?? this.isSystem,
      systemKey: systemKey ?? this.systemKey,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (systemKey.present) {
      map['system_key'] = Variable<String>(systemKey.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('systemKey: $systemKey, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransportMethodsTable extends TransportMethods
    with TableInfo<$TransportMethodsTable, TransportMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransportMethodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('directions_bus'));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, deletedAt, name, icon, sortOrder, isArchived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transport_methods';
  @override
  VerificationContext validateIntegrity(Insertable<TransportMethod> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransportMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransportMethod(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $TransportMethodsTable createAlias(String alias) {
    return $TransportMethodsTable(attachedDatabase, alias);
  }
}

class TransportMethod extends DataClass implements Insertable<TransportMethod> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final String icon;
  final int sortOrder;
  final bool isArchived;
  const TransportMethod(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      required this.icon,
      required this.sortOrder,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  TransportMethodsCompanion toCompanion(bool nullToAbsent) {
    return TransportMethodsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
      isArchived: Value(isArchived),
    );
  }

  factory TransportMethod.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransportMethod(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  TransportMethod copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          String? icon,
          int? sortOrder,
          bool? isArchived}) =>
      TransportMethod(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        sortOrder: sortOrder ?? this.sortOrder,
        isArchived: isArchived ?? this.isArchived,
      );
  TransportMethod copyWithCompanion(TransportMethodsCompanion data) {
    return TransportMethod(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransportMethod(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, deletedAt, name, icon, sortOrder, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransportMethod &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder &&
          other.isArchived == this.isArchived);
}

class TransportMethodsCompanion extends UpdateCompanion<TransportMethod> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<String> icon;
  final Value<int> sortOrder;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const TransportMethodsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransportMethodsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name);
  static Insertable<TransportMethod> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? sortOrder,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransportMethodsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<String>? icon,
      Value<int>? sortOrder,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return TransportMethodsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransportMethodsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransportLocationsTable extends TransportLocations
    with TableInfo<$TransportLocationsTable, TransportLocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransportLocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, deletedAt, name, sortOrder, isArchived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transport_locations';
  @override
  VerificationContext validateIntegrity(Insertable<TransportLocation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransportLocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransportLocation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $TransportLocationsTable createAlias(String alias) {
    return $TransportLocationsTable(attachedDatabase, alias);
  }
}

class TransportLocation extends DataClass
    implements Insertable<TransportLocation> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final int sortOrder;
  final bool isArchived;
  const TransportLocation(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      required this.sortOrder,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  TransportLocationsCompanion toCompanion(bool nullToAbsent) {
    return TransportLocationsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      sortOrder: Value(sortOrder),
      isArchived: Value(isArchived),
    );
  }

  factory TransportLocation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransportLocation(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  TransportLocation copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          int? sortOrder,
          bool? isArchived}) =>
      TransportLocation(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        sortOrder: sortOrder ?? this.sortOrder,
        isArchived: isArchived ?? this.isArchived,
      );
  TransportLocation copyWithCompanion(TransportLocationsCompanion data) {
    return TransportLocation(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransportLocation(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, deletedAt, name, sortOrder, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransportLocation &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.isArchived == this.isArchived);
}

class TransportLocationsCompanion extends UpdateCompanion<TransportLocation> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const TransportLocationsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransportLocationsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    this.sortOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name);
  static Insertable<TransportLocation> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransportLocationsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<int>? sortOrder,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return TransportLocationsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransportLocationsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountPaisaMeta =
      const VerificationMeta('amountPaisa');
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
      'amount_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _feePaisaMeta =
      const VerificationMeta('feePaisa');
  @override
  late final GeneratedColumn<int> feePaisa = GeneratedColumn<int>(
      'fee_paisa', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toAccountIdMeta =
      const VerificationMeta('toAccountId');
  @override
  late final GeneratedColumn<String> toAccountId = GeneratedColumn<String>(
      'to_account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _dateTimeUtcMeta =
      const VerificationMeta('dateTimeUtc');
  @override
  late final GeneratedColumn<DateTime> dateTimeUtc = GeneratedColumn<DateTime>(
      'date_time_utc', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isAdjustmentMeta =
      const VerificationMeta('isAdjustment');
  @override
  late final GeneratedColumn<bool> isAdjustment = GeneratedColumn<bool>(
      'is_adjustment', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_adjustment" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _relatedTransactionIdMeta =
      const VerificationMeta('relatedTransactionId');
  @override
  late final GeneratedColumn<String> relatedTransactionId =
      GeneratedColumn<String>('related_transaction_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _subscriptionCycleIdMeta =
      const VerificationMeta('subscriptionCycleId');
  @override
  late final GeneratedColumn<String> subscriptionCycleId =
      GeneratedColumn<String>('subscription_cycle_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transportFromLocationIdMeta =
      const VerificationMeta('transportFromLocationId');
  @override
  late final GeneratedColumn<String> transportFromLocationId =
      GeneratedColumn<String>('transport_from_location_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transportToLocationIdMeta =
      const VerificationMeta('transportToLocationId');
  @override
  late final GeneratedColumn<String> transportToLocationId =
      GeneratedColumn<String>('transport_to_location_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transportMethodIdMeta =
      const VerificationMeta('transportMethodId');
  @override
  late final GeneratedColumn<String> transportMethodId =
      GeneratedColumn<String>('transport_method_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        type,
        amountPaisa,
        feePaisa,
        accountId,
        toAccountId,
        categoryId,
        description,
        dateTimeUtc,
        isAdjustment,
        relatedTransactionId,
        subscriptionCycleId,
        transportFromLocationId,
        transportToLocationId,
        transportMethodId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<Transaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
          _amountPaisaMeta,
          amountPaisa.isAcceptableOrUnknown(
              data['amount_paisa']!, _amountPaisaMeta));
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
    }
    if (data.containsKey('fee_paisa')) {
      context.handle(_feePaisaMeta,
          feePaisa.isAcceptableOrUnknown(data['fee_paisa']!, _feePaisaMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('to_account_id')) {
      context.handle(
          _toAccountIdMeta,
          toAccountId.isAcceptableOrUnknown(
              data['to_account_id']!, _toAccountIdMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('date_time_utc')) {
      context.handle(
          _dateTimeUtcMeta,
          dateTimeUtc.isAcceptableOrUnknown(
              data['date_time_utc']!, _dateTimeUtcMeta));
    } else if (isInserting) {
      context.missing(_dateTimeUtcMeta);
    }
    if (data.containsKey('is_adjustment')) {
      context.handle(
          _isAdjustmentMeta,
          isAdjustment.isAcceptableOrUnknown(
              data['is_adjustment']!, _isAdjustmentMeta));
    }
    if (data.containsKey('related_transaction_id')) {
      context.handle(
          _relatedTransactionIdMeta,
          relatedTransactionId.isAcceptableOrUnknown(
              data['related_transaction_id']!, _relatedTransactionIdMeta));
    }
    if (data.containsKey('subscription_cycle_id')) {
      context.handle(
          _subscriptionCycleIdMeta,
          subscriptionCycleId.isAcceptableOrUnknown(
              data['subscription_cycle_id']!, _subscriptionCycleIdMeta));
    }
    if (data.containsKey('transport_from_location_id')) {
      context.handle(
          _transportFromLocationIdMeta,
          transportFromLocationId.isAcceptableOrUnknown(
              data['transport_from_location_id']!,
              _transportFromLocationIdMeta));
    }
    if (data.containsKey('transport_to_location_id')) {
      context.handle(
          _transportToLocationIdMeta,
          transportToLocationId.isAcceptableOrUnknown(
              data['transport_to_location_id']!, _transportToLocationIdMeta));
    }
    if (data.containsKey('transport_method_id')) {
      context.handle(
          _transportMethodIdMeta,
          transportMethodId.isAcceptableOrUnknown(
              data['transport_method_id']!, _transportMethodIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      amountPaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paisa'])!,
      feePaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fee_paisa'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id'])!,
      toAccountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_account_id']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      dateTimeUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_time_utc'])!,
      isAdjustment: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_adjustment'])!,
      relatedTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}related_transaction_id']),
      subscriptionCycleId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}subscription_cycle_id']),
      transportFromLocationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}transport_from_location_id']),
      transportToLocationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}transport_to_location_id']),
      transportMethodId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transport_method_id']),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String type;
  final int amountPaisa;
  final int feePaisa;
  final String accountId;
  final String? toAccountId;
  final String? categoryId;
  final String description;
  final DateTime dateTimeUtc;
  final bool isAdjustment;
  final String? relatedTransactionId;
  final String? subscriptionCycleId;
  final String? transportFromLocationId;
  final String? transportToLocationId;
  final String? transportMethodId;
  const Transaction(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.type,
      required this.amountPaisa,
      required this.feePaisa,
      required this.accountId,
      this.toAccountId,
      this.categoryId,
      required this.description,
      required this.dateTimeUtc,
      required this.isAdjustment,
      this.relatedTransactionId,
      this.subscriptionCycleId,
      this.transportFromLocationId,
      this.transportToLocationId,
      this.transportMethodId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['type'] = Variable<String>(type);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    map['fee_paisa'] = Variable<int>(feePaisa);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || toAccountId != null) {
      map['to_account_id'] = Variable<String>(toAccountId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['description'] = Variable<String>(description);
    map['date_time_utc'] = Variable<DateTime>(dateTimeUtc);
    map['is_adjustment'] = Variable<bool>(isAdjustment);
    if (!nullToAbsent || relatedTransactionId != null) {
      map['related_transaction_id'] = Variable<String>(relatedTransactionId);
    }
    if (!nullToAbsent || subscriptionCycleId != null) {
      map['subscription_cycle_id'] = Variable<String>(subscriptionCycleId);
    }
    if (!nullToAbsent || transportFromLocationId != null) {
      map['transport_from_location_id'] =
          Variable<String>(transportFromLocationId);
    }
    if (!nullToAbsent || transportToLocationId != null) {
      map['transport_to_location_id'] = Variable<String>(transportToLocationId);
    }
    if (!nullToAbsent || transportMethodId != null) {
      map['transport_method_id'] = Variable<String>(transportMethodId);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      type: Value(type),
      amountPaisa: Value(amountPaisa),
      feePaisa: Value(feePaisa),
      accountId: Value(accountId),
      toAccountId: toAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(toAccountId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      description: Value(description),
      dateTimeUtc: Value(dateTimeUtc),
      isAdjustment: Value(isAdjustment),
      relatedTransactionId: relatedTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedTransactionId),
      subscriptionCycleId: subscriptionCycleId == null && nullToAbsent
          ? const Value.absent()
          : Value(subscriptionCycleId),
      transportFromLocationId: transportFromLocationId == null && nullToAbsent
          ? const Value.absent()
          : Value(transportFromLocationId),
      transportToLocationId: transportToLocationId == null && nullToAbsent
          ? const Value.absent()
          : Value(transportToLocationId),
      transportMethodId: transportMethodId == null && nullToAbsent
          ? const Value.absent()
          : Value(transportMethodId),
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      type: serializer.fromJson<String>(json['type']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      feePaisa: serializer.fromJson<int>(json['feePaisa']),
      accountId: serializer.fromJson<String>(json['accountId']),
      toAccountId: serializer.fromJson<String?>(json['toAccountId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      description: serializer.fromJson<String>(json['description']),
      dateTimeUtc: serializer.fromJson<DateTime>(json['dateTimeUtc']),
      isAdjustment: serializer.fromJson<bool>(json['isAdjustment']),
      relatedTransactionId:
          serializer.fromJson<String?>(json['relatedTransactionId']),
      subscriptionCycleId:
          serializer.fromJson<String?>(json['subscriptionCycleId']),
      transportFromLocationId:
          serializer.fromJson<String?>(json['transportFromLocationId']),
      transportToLocationId:
          serializer.fromJson<String?>(json['transportToLocationId']),
      transportMethodId:
          serializer.fromJson<String?>(json['transportMethodId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'type': serializer.toJson<String>(type),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'feePaisa': serializer.toJson<int>(feePaisa),
      'accountId': serializer.toJson<String>(accountId),
      'toAccountId': serializer.toJson<String?>(toAccountId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'description': serializer.toJson<String>(description),
      'dateTimeUtc': serializer.toJson<DateTime>(dateTimeUtc),
      'isAdjustment': serializer.toJson<bool>(isAdjustment),
      'relatedTransactionId': serializer.toJson<String?>(relatedTransactionId),
      'subscriptionCycleId': serializer.toJson<String?>(subscriptionCycleId),
      'transportFromLocationId':
          serializer.toJson<String?>(transportFromLocationId),
      'transportToLocationId':
          serializer.toJson<String?>(transportToLocationId),
      'transportMethodId': serializer.toJson<String?>(transportMethodId),
    };
  }

  Transaction copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? type,
          int? amountPaisa,
          int? feePaisa,
          String? accountId,
          Value<String?> toAccountId = const Value.absent(),
          Value<String?> categoryId = const Value.absent(),
          String? description,
          DateTime? dateTimeUtc,
          bool? isAdjustment,
          Value<String?> relatedTransactionId = const Value.absent(),
          Value<String?> subscriptionCycleId = const Value.absent(),
          Value<String?> transportFromLocationId = const Value.absent(),
          Value<String?> transportToLocationId = const Value.absent(),
          Value<String?> transportMethodId = const Value.absent()}) =>
      Transaction(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        type: type ?? this.type,
        amountPaisa: amountPaisa ?? this.amountPaisa,
        feePaisa: feePaisa ?? this.feePaisa,
        accountId: accountId ?? this.accountId,
        toAccountId: toAccountId.present ? toAccountId.value : this.toAccountId,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        description: description ?? this.description,
        dateTimeUtc: dateTimeUtc ?? this.dateTimeUtc,
        isAdjustment: isAdjustment ?? this.isAdjustment,
        relatedTransactionId: relatedTransactionId.present
            ? relatedTransactionId.value
            : this.relatedTransactionId,
        subscriptionCycleId: subscriptionCycleId.present
            ? subscriptionCycleId.value
            : this.subscriptionCycleId,
        transportFromLocationId: transportFromLocationId.present
            ? transportFromLocationId.value
            : this.transportFromLocationId,
        transportToLocationId: transportToLocationId.present
            ? transportToLocationId.value
            : this.transportToLocationId,
        transportMethodId: transportMethodId.present
            ? transportMethodId.value
            : this.transportMethodId,
      );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      type: data.type.present ? data.type.value : this.type,
      amountPaisa:
          data.amountPaisa.present ? data.amountPaisa.value : this.amountPaisa,
      feePaisa: data.feePaisa.present ? data.feePaisa.value : this.feePaisa,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      toAccountId:
          data.toAccountId.present ? data.toAccountId.value : this.toAccountId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      description:
          data.description.present ? data.description.value : this.description,
      dateTimeUtc:
          data.dateTimeUtc.present ? data.dateTimeUtc.value : this.dateTimeUtc,
      isAdjustment: data.isAdjustment.present
          ? data.isAdjustment.value
          : this.isAdjustment,
      relatedTransactionId: data.relatedTransactionId.present
          ? data.relatedTransactionId.value
          : this.relatedTransactionId,
      subscriptionCycleId: data.subscriptionCycleId.present
          ? data.subscriptionCycleId.value
          : this.subscriptionCycleId,
      transportFromLocationId: data.transportFromLocationId.present
          ? data.transportFromLocationId.value
          : this.transportFromLocationId,
      transportToLocationId: data.transportToLocationId.present
          ? data.transportToLocationId.value
          : this.transportToLocationId,
      transportMethodId: data.transportMethodId.present
          ? data.transportMethodId.value
          : this.transportMethodId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('type: $type, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('feePaisa: $feePaisa, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('description: $description, ')
          ..write('dateTimeUtc: $dateTimeUtc, ')
          ..write('isAdjustment: $isAdjustment, ')
          ..write('relatedTransactionId: $relatedTransactionId, ')
          ..write('subscriptionCycleId: $subscriptionCycleId, ')
          ..write('transportFromLocationId: $transportFromLocationId, ')
          ..write('transportToLocationId: $transportToLocationId, ')
          ..write('transportMethodId: $transportMethodId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      type,
      amountPaisa,
      feePaisa,
      accountId,
      toAccountId,
      categoryId,
      description,
      dateTimeUtc,
      isAdjustment,
      relatedTransactionId,
      subscriptionCycleId,
      transportFromLocationId,
      transportToLocationId,
      transportMethodId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.type == this.type &&
          other.amountPaisa == this.amountPaisa &&
          other.feePaisa == this.feePaisa &&
          other.accountId == this.accountId &&
          other.toAccountId == this.toAccountId &&
          other.categoryId == this.categoryId &&
          other.description == this.description &&
          other.dateTimeUtc == this.dateTimeUtc &&
          other.isAdjustment == this.isAdjustment &&
          other.relatedTransactionId == this.relatedTransactionId &&
          other.subscriptionCycleId == this.subscriptionCycleId &&
          other.transportFromLocationId == this.transportFromLocationId &&
          other.transportToLocationId == this.transportToLocationId &&
          other.transportMethodId == this.transportMethodId);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> type;
  final Value<int> amountPaisa;
  final Value<int> feePaisa;
  final Value<String> accountId;
  final Value<String?> toAccountId;
  final Value<String?> categoryId;
  final Value<String> description;
  final Value<DateTime> dateTimeUtc;
  final Value<bool> isAdjustment;
  final Value<String?> relatedTransactionId;
  final Value<String?> subscriptionCycleId;
  final Value<String?> transportFromLocationId;
  final Value<String?> transportToLocationId;
  final Value<String?> transportMethodId;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.type = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.feePaisa = const Value.absent(),
    this.accountId = const Value.absent(),
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.description = const Value.absent(),
    this.dateTimeUtc = const Value.absent(),
    this.isAdjustment = const Value.absent(),
    this.relatedTransactionId = const Value.absent(),
    this.subscriptionCycleId = const Value.absent(),
    this.transportFromLocationId = const Value.absent(),
    this.transportToLocationId = const Value.absent(),
    this.transportMethodId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String type,
    required int amountPaisa,
    this.feePaisa = const Value.absent(),
    required String accountId,
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.description = const Value.absent(),
    required DateTime dateTimeUtc,
    this.isAdjustment = const Value.absent(),
    this.relatedTransactionId = const Value.absent(),
    this.subscriptionCycleId = const Value.absent(),
    this.transportFromLocationId = const Value.absent(),
    this.transportToLocationId = const Value.absent(),
    this.transportMethodId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        type = Value(type),
        amountPaisa = Value(amountPaisa),
        accountId = Value(accountId),
        dateTimeUtc = Value(dateTimeUtc);
  static Insertable<Transaction> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? type,
    Expression<int>? amountPaisa,
    Expression<int>? feePaisa,
    Expression<String>? accountId,
    Expression<String>? toAccountId,
    Expression<String>? categoryId,
    Expression<String>? description,
    Expression<DateTime>? dateTimeUtc,
    Expression<bool>? isAdjustment,
    Expression<String>? relatedTransactionId,
    Expression<String>? subscriptionCycleId,
    Expression<String>? transportFromLocationId,
    Expression<String>? transportToLocationId,
    Expression<String>? transportMethodId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (type != null) 'type': type,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (feePaisa != null) 'fee_paisa': feePaisa,
      if (accountId != null) 'account_id': accountId,
      if (toAccountId != null) 'to_account_id': toAccountId,
      if (categoryId != null) 'category_id': categoryId,
      if (description != null) 'description': description,
      if (dateTimeUtc != null) 'date_time_utc': dateTimeUtc,
      if (isAdjustment != null) 'is_adjustment': isAdjustment,
      if (relatedTransactionId != null)
        'related_transaction_id': relatedTransactionId,
      if (subscriptionCycleId != null)
        'subscription_cycle_id': subscriptionCycleId,
      if (transportFromLocationId != null)
        'transport_from_location_id': transportFromLocationId,
      if (transportToLocationId != null)
        'transport_to_location_id': transportToLocationId,
      if (transportMethodId != null) 'transport_method_id': transportMethodId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? type,
      Value<int>? amountPaisa,
      Value<int>? feePaisa,
      Value<String>? accountId,
      Value<String?>? toAccountId,
      Value<String?>? categoryId,
      Value<String>? description,
      Value<DateTime>? dateTimeUtc,
      Value<bool>? isAdjustment,
      Value<String?>? relatedTransactionId,
      Value<String?>? subscriptionCycleId,
      Value<String?>? transportFromLocationId,
      Value<String?>? transportToLocationId,
      Value<String?>? transportMethodId,
      Value<int>? rowid}) {
    return TransactionsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      type: type ?? this.type,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      feePaisa: feePaisa ?? this.feePaisa,
      accountId: accountId ?? this.accountId,
      toAccountId: toAccountId ?? this.toAccountId,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      dateTimeUtc: dateTimeUtc ?? this.dateTimeUtc,
      isAdjustment: isAdjustment ?? this.isAdjustment,
      relatedTransactionId: relatedTransactionId ?? this.relatedTransactionId,
      subscriptionCycleId: subscriptionCycleId ?? this.subscriptionCycleId,
      transportFromLocationId:
          transportFromLocationId ?? this.transportFromLocationId,
      transportToLocationId:
          transportToLocationId ?? this.transportToLocationId,
      transportMethodId: transportMethodId ?? this.transportMethodId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (feePaisa.present) {
      map['fee_paisa'] = Variable<int>(feePaisa.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (toAccountId.present) {
      map['to_account_id'] = Variable<String>(toAccountId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dateTimeUtc.present) {
      map['date_time_utc'] = Variable<DateTime>(dateTimeUtc.value);
    }
    if (isAdjustment.present) {
      map['is_adjustment'] = Variable<bool>(isAdjustment.value);
    }
    if (relatedTransactionId.present) {
      map['related_transaction_id'] =
          Variable<String>(relatedTransactionId.value);
    }
    if (subscriptionCycleId.present) {
      map['subscription_cycle_id'] =
          Variable<String>(subscriptionCycleId.value);
    }
    if (transportFromLocationId.present) {
      map['transport_from_location_id'] =
          Variable<String>(transportFromLocationId.value);
    }
    if (transportToLocationId.present) {
      map['transport_to_location_id'] =
          Variable<String>(transportToLocationId.value);
    }
    if (transportMethodId.present) {
      map['transport_method_id'] = Variable<String>(transportMethodId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('type: $type, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('feePaisa: $feePaisa, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('description: $description, ')
          ..write('dateTimeUtc: $dateTimeUtc, ')
          ..write('isAdjustment: $isAdjustment, ')
          ..write('relatedTransactionId: $relatedTransactionId, ')
          ..write('subscriptionCycleId: $subscriptionCycleId, ')
          ..write('transportFromLocationId: $transportFromLocationId, ')
          ..write('transportToLocationId: $transportToLocationId, ')
          ..write('transportMethodId: $transportMethodId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeopleTable extends People with TableInfo<$PeopleTable, PeopleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeopleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, deletedAt, name, phone, note, isArchived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'people';
  @override
  VerificationContext validateIntegrity(Insertable<PeopleData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PeopleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeopleData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $PeopleTable createAlias(String alias) {
    return $PeopleTable(attachedDatabase, alias);
  }
}

class PeopleData extends DataClass implements Insertable<PeopleData> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final String? phone;
  final String? note;
  final bool isArchived;
  const PeopleData(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      this.phone,
      this.note,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  PeopleCompanion toCompanion(bool nullToAbsent) {
    return PeopleCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      isArchived: Value(isArchived),
    );
  }

  factory PeopleData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeopleData(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      note: serializer.fromJson<String?>(json['note']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'note': serializer.toJson<String?>(note),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  PeopleData copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          Value<String?> phone = const Value.absent(),
          Value<String?> note = const Value.absent(),
          bool? isArchived}) =>
      PeopleData(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        phone: phone.present ? phone.value : this.phone,
        note: note.present ? note.value : this.note,
        isArchived: isArchived ?? this.isArchived,
      );
  PeopleData copyWithCompanion(PeopleCompanion data) {
    return PeopleData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      note: data.note.present ? data.note.value : this.note,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeopleData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('note: $note, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, deletedAt, name, phone, note, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeopleData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.note == this.note &&
          other.isArchived == this.isArchived);
}

class PeopleCompanion extends UpdateCompanion<PeopleData> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<String?> phone;
  final Value<String?> note;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const PeopleCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.note = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeopleCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    this.phone = const Value.absent(),
    this.note = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name);
  static Insertable<PeopleData> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? note,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (note != null) 'note': note,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeopleCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<String?>? phone,
      Value<String?>? note,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return PeopleCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      note: note ?? this.note,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeopleCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('note: $note, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DebtEntriesTable extends DebtEntries
    with TableInfo<$DebtEntriesTable, DebtEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DebtEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _personIdMeta =
      const VerificationMeta('personId');
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
      'person_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountPaisaMeta =
      const VerificationMeta('amountPaisa');
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
      'amount_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dateTimeUtcMeta =
      const VerificationMeta('dateTimeUtc');
  @override
  late final GeneratedColumn<DateTime> dateTimeUtc = GeneratedColumn<DateTime>(
      'date_time_utc', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dueDateUtcMeta =
      const VerificationMeta('dueDateUtc');
  @override
  late final GeneratedColumn<DateTime> dueDateUtc = GeneratedColumn<DateTime>(
      'due_date_utc', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _reminderEnabledMeta =
      const VerificationMeta('reminderEnabled');
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
      'reminder_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("reminder_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _affectsBalanceMeta =
      const VerificationMeta('affectsBalance');
  @override
  late final GeneratedColumn<bool> affectsBalance = GeneratedColumn<bool>(
      'affects_balance', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("affects_balance" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        personId,
        accountId,
        type,
        amountPaisa,
        dateTimeUtc,
        dueDateUtc,
        reminderEnabled,
        affectsBalance,
        note
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debt_entries';
  @override
  VerificationContext validateIntegrity(Insertable<DebtEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(_personIdMeta,
          personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta));
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
          _amountPaisaMeta,
          amountPaisa.isAcceptableOrUnknown(
              data['amount_paisa']!, _amountPaisaMeta));
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
    }
    if (data.containsKey('date_time_utc')) {
      context.handle(
          _dateTimeUtcMeta,
          dateTimeUtc.isAcceptableOrUnknown(
              data['date_time_utc']!, _dateTimeUtcMeta));
    } else if (isInserting) {
      context.missing(_dateTimeUtcMeta);
    }
    if (data.containsKey('due_date_utc')) {
      context.handle(
          _dueDateUtcMeta,
          dueDateUtc.isAcceptableOrUnknown(
              data['due_date_utc']!, _dueDateUtcMeta));
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
          _reminderEnabledMeta,
          reminderEnabled.isAcceptableOrUnknown(
              data['reminder_enabled']!, _reminderEnabledMeta));
    }
    if (data.containsKey('affects_balance')) {
      context.handle(
          _affectsBalanceMeta,
          affectsBalance.isAcceptableOrUnknown(
              data['affects_balance']!, _affectsBalanceMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DebtEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DebtEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      personId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_id'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      amountPaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paisa'])!,
      dateTimeUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_time_utc'])!,
      dueDateUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date_utc']),
      reminderEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}reminder_enabled'])!,
      affectsBalance: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}affects_balance'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
    );
  }

  @override
  $DebtEntriesTable createAlias(String alias) {
    return $DebtEntriesTable(attachedDatabase, alias);
  }
}

class DebtEntry extends DataClass implements Insertable<DebtEntry> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String personId;
  final String accountId;
  final String type;
  final int amountPaisa;
  final DateTime dateTimeUtc;
  final DateTime? dueDateUtc;
  final bool reminderEnabled;
  final bool affectsBalance;
  final String? note;
  const DebtEntry(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.personId,
      required this.accountId,
      required this.type,
      required this.amountPaisa,
      required this.dateTimeUtc,
      this.dueDateUtc,
      required this.reminderEnabled,
      required this.affectsBalance,
      this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['person_id'] = Variable<String>(personId);
    map['account_id'] = Variable<String>(accountId);
    map['type'] = Variable<String>(type);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    map['date_time_utc'] = Variable<DateTime>(dateTimeUtc);
    if (!nullToAbsent || dueDateUtc != null) {
      map['due_date_utc'] = Variable<DateTime>(dueDateUtc);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['affects_balance'] = Variable<bool>(affectsBalance);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  DebtEntriesCompanion toCompanion(bool nullToAbsent) {
    return DebtEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      personId: Value(personId),
      accountId: Value(accountId),
      type: Value(type),
      amountPaisa: Value(amountPaisa),
      dateTimeUtc: Value(dateTimeUtc),
      dueDateUtc: dueDateUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDateUtc),
      reminderEnabled: Value(reminderEnabled),
      affectsBalance: Value(affectsBalance),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory DebtEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DebtEntry(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      personId: serializer.fromJson<String>(json['personId']),
      accountId: serializer.fromJson<String>(json['accountId']),
      type: serializer.fromJson<String>(json['type']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      dateTimeUtc: serializer.fromJson<DateTime>(json['dateTimeUtc']),
      dueDateUtc: serializer.fromJson<DateTime?>(json['dueDateUtc']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      affectsBalance: serializer.fromJson<bool>(json['affectsBalance']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'personId': serializer.toJson<String>(personId),
      'accountId': serializer.toJson<String>(accountId),
      'type': serializer.toJson<String>(type),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'dateTimeUtc': serializer.toJson<DateTime>(dateTimeUtc),
      'dueDateUtc': serializer.toJson<DateTime?>(dueDateUtc),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'affectsBalance': serializer.toJson<bool>(affectsBalance),
      'note': serializer.toJson<String?>(note),
    };
  }

  DebtEntry copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? personId,
          String? accountId,
          String? type,
          int? amountPaisa,
          DateTime? dateTimeUtc,
          Value<DateTime?> dueDateUtc = const Value.absent(),
          bool? reminderEnabled,
          bool? affectsBalance,
          Value<String?> note = const Value.absent()}) =>
      DebtEntry(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        personId: personId ?? this.personId,
        accountId: accountId ?? this.accountId,
        type: type ?? this.type,
        amountPaisa: amountPaisa ?? this.amountPaisa,
        dateTimeUtc: dateTimeUtc ?? this.dateTimeUtc,
        dueDateUtc: dueDateUtc.present ? dueDateUtc.value : this.dueDateUtc,
        reminderEnabled: reminderEnabled ?? this.reminderEnabled,
        affectsBalance: affectsBalance ?? this.affectsBalance,
        note: note.present ? note.value : this.note,
      );
  DebtEntry copyWithCompanion(DebtEntriesCompanion data) {
    return DebtEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      personId: data.personId.present ? data.personId.value : this.personId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      type: data.type.present ? data.type.value : this.type,
      amountPaisa:
          data.amountPaisa.present ? data.amountPaisa.value : this.amountPaisa,
      dateTimeUtc:
          data.dateTimeUtc.present ? data.dateTimeUtc.value : this.dateTimeUtc,
      dueDateUtc:
          data.dueDateUtc.present ? data.dueDateUtc.value : this.dueDateUtc,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      affectsBalance: data.affectsBalance.present
          ? data.affectsBalance.value
          : this.affectsBalance,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DebtEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('personId: $personId, ')
          ..write('accountId: $accountId, ')
          ..write('type: $type, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('dateTimeUtc: $dateTimeUtc, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('affectsBalance: $affectsBalance, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      personId,
      accountId,
      type,
      amountPaisa,
      dateTimeUtc,
      dueDateUtc,
      reminderEnabled,
      affectsBalance,
      note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DebtEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.personId == this.personId &&
          other.accountId == this.accountId &&
          other.type == this.type &&
          other.amountPaisa == this.amountPaisa &&
          other.dateTimeUtc == this.dateTimeUtc &&
          other.dueDateUtc == this.dueDateUtc &&
          other.reminderEnabled == this.reminderEnabled &&
          other.affectsBalance == this.affectsBalance &&
          other.note == this.note);
}

class DebtEntriesCompanion extends UpdateCompanion<DebtEntry> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> personId;
  final Value<String> accountId;
  final Value<String> type;
  final Value<int> amountPaisa;
  final Value<DateTime> dateTimeUtc;
  final Value<DateTime?> dueDateUtc;
  final Value<bool> reminderEnabled;
  final Value<bool> affectsBalance;
  final Value<String?> note;
  final Value<int> rowid;
  const DebtEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.personId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.type = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.dateTimeUtc = const Value.absent(),
    this.dueDateUtc = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.affectsBalance = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DebtEntriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String personId,
    required String accountId,
    required String type,
    required int amountPaisa,
    required DateTime dateTimeUtc,
    this.dueDateUtc = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.affectsBalance = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        personId = Value(personId),
        accountId = Value(accountId),
        type = Value(type),
        amountPaisa = Value(amountPaisa),
        dateTimeUtc = Value(dateTimeUtc);
  static Insertable<DebtEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? personId,
    Expression<String>? accountId,
    Expression<String>? type,
    Expression<int>? amountPaisa,
    Expression<DateTime>? dateTimeUtc,
    Expression<DateTime>? dueDateUtc,
    Expression<bool>? reminderEnabled,
    Expression<bool>? affectsBalance,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (personId != null) 'person_id': personId,
      if (accountId != null) 'account_id': accountId,
      if (type != null) 'type': type,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (dateTimeUtc != null) 'date_time_utc': dateTimeUtc,
      if (dueDateUtc != null) 'due_date_utc': dueDateUtc,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (affectsBalance != null) 'affects_balance': affectsBalance,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DebtEntriesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? personId,
      Value<String>? accountId,
      Value<String>? type,
      Value<int>? amountPaisa,
      Value<DateTime>? dateTimeUtc,
      Value<DateTime?>? dueDateUtc,
      Value<bool>? reminderEnabled,
      Value<bool>? affectsBalance,
      Value<String?>? note,
      Value<int>? rowid}) {
    return DebtEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      personId: personId ?? this.personId,
      accountId: accountId ?? this.accountId,
      type: type ?? this.type,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      dateTimeUtc: dateTimeUtc ?? this.dateTimeUtc,
      dueDateUtc: dueDateUtc ?? this.dueDateUtc,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      affectsBalance: affectsBalance ?? this.affectsBalance,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (dateTimeUtc.present) {
      map['date_time_utc'] = Variable<DateTime>(dateTimeUtc.value);
    }
    if (dueDateUtc.present) {
      map['due_date_utc'] = Variable<DateTime>(dueDateUtc.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (affectsBalance.present) {
      map['affects_balance'] = Variable<bool>(affectsBalance.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('personId: $personId, ')
          ..write('accountId: $accountId, ')
          ..write('type: $type, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('dateTimeUtc: $dateTimeUtc, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('affectsBalance: $affectsBalance, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionsTable extends Subscriptions
    with TableInfo<$SubscriptionsTable, Subscription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('subscriptions'));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0xFF7C3AED));
  static const VerificationMeta _totalAmountPaisaMeta =
      const VerificationMeta('totalAmountPaisa');
  @override
  late final GeneratedColumn<int> totalAmountPaisa = GeneratedColumn<int>(
      'total_amount_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startYearMeta =
      const VerificationMeta('startYear');
  @override
  late final GeneratedColumn<int> startYear = GeneratedColumn<int>(
      'start_year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startMonthMeta =
      const VerificationMeta('startMonth');
  @override
  late final GeneratedColumn<int> startMonth = GeneratedColumn<int>(
      'start_month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _billingDayMeta =
      const VerificationMeta('billingDay');
  @override
  late final GeneratedColumn<int> billingDay = GeneratedColumn<int>(
      'billing_day', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ownerTypeMeta =
      const VerificationMeta('ownerType');
  @override
  late final GeneratedColumn<String> ownerType = GeneratedColumn<String>(
      'owner_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ownerPersonIdMeta =
      const VerificationMeta('ownerPersonId');
  @override
  late final GeneratedColumn<String> ownerPersonId = GeneratedColumn<String>(
      'owner_person_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _defaultAccountIdMeta =
      const VerificationMeta('defaultAccountId');
  @override
  late final GeneratedColumn<String> defaultAccountId = GeneratedColumn<String>(
      'default_account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _endDateUtcMeta =
      const VerificationMeta('endDateUtc');
  @override
  late final GeneratedColumn<DateTime> endDateUtc = GeneratedColumn<DateTime>(
      'end_date_utc', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _reminderDaysBeforeMeta =
      const VerificationMeta('reminderDaysBefore');
  @override
  late final GeneratedColumn<int> reminderDaysBefore = GeneratedColumn<int>(
      'reminder_days_before', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(2));
  static const VerificationMeta _reminderEnabledMeta =
      const VerificationMeta('reminderEnabled');
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
      'reminder_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("reminder_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        name,
        icon,
        colorHex,
        totalAmountPaisa,
        startYear,
        startMonth,
        billingDay,
        ownerType,
        ownerPersonId,
        defaultAccountId,
        status,
        endDateUtc,
        note,
        reminderDaysBefore,
        reminderEnabled
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(Insertable<Subscription> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('total_amount_paisa')) {
      context.handle(
          _totalAmountPaisaMeta,
          totalAmountPaisa.isAcceptableOrUnknown(
              data['total_amount_paisa']!, _totalAmountPaisaMeta));
    } else if (isInserting) {
      context.missing(_totalAmountPaisaMeta);
    }
    if (data.containsKey('start_year')) {
      context.handle(_startYearMeta,
          startYear.isAcceptableOrUnknown(data['start_year']!, _startYearMeta));
    } else if (isInserting) {
      context.missing(_startYearMeta);
    }
    if (data.containsKey('start_month')) {
      context.handle(
          _startMonthMeta,
          startMonth.isAcceptableOrUnknown(
              data['start_month']!, _startMonthMeta));
    } else if (isInserting) {
      context.missing(_startMonthMeta);
    }
    if (data.containsKey('billing_day')) {
      context.handle(
          _billingDayMeta,
          billingDay.isAcceptableOrUnknown(
              data['billing_day']!, _billingDayMeta));
    } else if (isInserting) {
      context.missing(_billingDayMeta);
    }
    if (data.containsKey('owner_type')) {
      context.handle(_ownerTypeMeta,
          ownerType.isAcceptableOrUnknown(data['owner_type']!, _ownerTypeMeta));
    } else if (isInserting) {
      context.missing(_ownerTypeMeta);
    }
    if (data.containsKey('owner_person_id')) {
      context.handle(
          _ownerPersonIdMeta,
          ownerPersonId.isAcceptableOrUnknown(
              data['owner_person_id']!, _ownerPersonIdMeta));
    }
    if (data.containsKey('default_account_id')) {
      context.handle(
          _defaultAccountIdMeta,
          defaultAccountId.isAcceptableOrUnknown(
              data['default_account_id']!, _defaultAccountIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('end_date_utc')) {
      context.handle(
          _endDateUtcMeta,
          endDateUtc.isAcceptableOrUnknown(
              data['end_date_utc']!, _endDateUtcMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('reminder_days_before')) {
      context.handle(
          _reminderDaysBeforeMeta,
          reminderDaysBefore.isAcceptableOrUnknown(
              data['reminder_days_before']!, _reminderDaysBeforeMeta));
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
          _reminderEnabledMeta,
          reminderEnabled.isAcceptableOrUnknown(
              data['reminder_enabled']!, _reminderEnabledMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Subscription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subscription(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_hex'])!,
      totalAmountPaisa: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_paisa'])!,
      startYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}start_year'])!,
      startMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}start_month'])!,
      billingDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}billing_day'])!,
      ownerType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner_type'])!,
      ownerPersonId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner_person_id']),
      defaultAccountId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}default_account_id']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      endDateUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date_utc']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      reminderDaysBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reminder_days_before'])!,
      reminderEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}reminder_enabled'])!,
    );
  }

  @override
  $SubscriptionsTable createAlias(String alias) {
    return $SubscriptionsTable(attachedDatabase, alias);
  }
}

class Subscription extends DataClass implements Insertable<Subscription> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final String icon;
  final int colorHex;
  final int totalAmountPaisa;
  final int startYear;
  final int startMonth;
  final int billingDay;
  final String ownerType;
  final String? ownerPersonId;
  final String? defaultAccountId;
  final String status;
  final DateTime? endDateUtc;
  final String? note;
  final int reminderDaysBefore;
  final bool reminderEnabled;
  const Subscription(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.name,
      required this.icon,
      required this.colorHex,
      required this.totalAmountPaisa,
      required this.startYear,
      required this.startMonth,
      required this.billingDay,
      required this.ownerType,
      this.ownerPersonId,
      this.defaultAccountId,
      required this.status,
      this.endDateUtc,
      this.note,
      required this.reminderDaysBefore,
      required this.reminderEnabled});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<int>(colorHex);
    map['total_amount_paisa'] = Variable<int>(totalAmountPaisa);
    map['start_year'] = Variable<int>(startYear);
    map['start_month'] = Variable<int>(startMonth);
    map['billing_day'] = Variable<int>(billingDay);
    map['owner_type'] = Variable<String>(ownerType);
    if (!nullToAbsent || ownerPersonId != null) {
      map['owner_person_id'] = Variable<String>(ownerPersonId);
    }
    if (!nullToAbsent || defaultAccountId != null) {
      map['default_account_id'] = Variable<String>(defaultAccountId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || endDateUtc != null) {
      map['end_date_utc'] = Variable<DateTime>(endDateUtc);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['reminder_days_before'] = Variable<int>(reminderDaysBefore);
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    return map;
  }

  SubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      icon: Value(icon),
      colorHex: Value(colorHex),
      totalAmountPaisa: Value(totalAmountPaisa),
      startYear: Value(startYear),
      startMonth: Value(startMonth),
      billingDay: Value(billingDay),
      ownerType: Value(ownerType),
      ownerPersonId: ownerPersonId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerPersonId),
      defaultAccountId: defaultAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultAccountId),
      status: Value(status),
      endDateUtc: endDateUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(endDateUtc),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      reminderDaysBefore: Value(reminderDaysBefore),
      reminderEnabled: Value(reminderEnabled),
    );
  }

  factory Subscription.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subscription(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      totalAmountPaisa: serializer.fromJson<int>(json['totalAmountPaisa']),
      startYear: serializer.fromJson<int>(json['startYear']),
      startMonth: serializer.fromJson<int>(json['startMonth']),
      billingDay: serializer.fromJson<int>(json['billingDay']),
      ownerType: serializer.fromJson<String>(json['ownerType']),
      ownerPersonId: serializer.fromJson<String?>(json['ownerPersonId']),
      defaultAccountId: serializer.fromJson<String?>(json['defaultAccountId']),
      status: serializer.fromJson<String>(json['status']),
      endDateUtc: serializer.fromJson<DateTime?>(json['endDateUtc']),
      note: serializer.fromJson<String?>(json['note']),
      reminderDaysBefore: serializer.fromJson<int>(json['reminderDaysBefore']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<int>(colorHex),
      'totalAmountPaisa': serializer.toJson<int>(totalAmountPaisa),
      'startYear': serializer.toJson<int>(startYear),
      'startMonth': serializer.toJson<int>(startMonth),
      'billingDay': serializer.toJson<int>(billingDay),
      'ownerType': serializer.toJson<String>(ownerType),
      'ownerPersonId': serializer.toJson<String?>(ownerPersonId),
      'defaultAccountId': serializer.toJson<String?>(defaultAccountId),
      'status': serializer.toJson<String>(status),
      'endDateUtc': serializer.toJson<DateTime?>(endDateUtc),
      'note': serializer.toJson<String?>(note),
      'reminderDaysBefore': serializer.toJson<int>(reminderDaysBefore),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
    };
  }

  Subscription copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? name,
          String? icon,
          int? colorHex,
          int? totalAmountPaisa,
          int? startYear,
          int? startMonth,
          int? billingDay,
          String? ownerType,
          Value<String?> ownerPersonId = const Value.absent(),
          Value<String?> defaultAccountId = const Value.absent(),
          String? status,
          Value<DateTime?> endDateUtc = const Value.absent(),
          Value<String?> note = const Value.absent(),
          int? reminderDaysBefore,
          bool? reminderEnabled}) =>
      Subscription(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        colorHex: colorHex ?? this.colorHex,
        totalAmountPaisa: totalAmountPaisa ?? this.totalAmountPaisa,
        startYear: startYear ?? this.startYear,
        startMonth: startMonth ?? this.startMonth,
        billingDay: billingDay ?? this.billingDay,
        ownerType: ownerType ?? this.ownerType,
        ownerPersonId:
            ownerPersonId.present ? ownerPersonId.value : this.ownerPersonId,
        defaultAccountId: defaultAccountId.present
            ? defaultAccountId.value
            : this.defaultAccountId,
        status: status ?? this.status,
        endDateUtc: endDateUtc.present ? endDateUtc.value : this.endDateUtc,
        note: note.present ? note.value : this.note,
        reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
        reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      );
  Subscription copyWithCompanion(SubscriptionsCompanion data) {
    return Subscription(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      totalAmountPaisa: data.totalAmountPaisa.present
          ? data.totalAmountPaisa.value
          : this.totalAmountPaisa,
      startYear: data.startYear.present ? data.startYear.value : this.startYear,
      startMonth:
          data.startMonth.present ? data.startMonth.value : this.startMonth,
      billingDay:
          data.billingDay.present ? data.billingDay.value : this.billingDay,
      ownerType: data.ownerType.present ? data.ownerType.value : this.ownerType,
      ownerPersonId: data.ownerPersonId.present
          ? data.ownerPersonId.value
          : this.ownerPersonId,
      defaultAccountId: data.defaultAccountId.present
          ? data.defaultAccountId.value
          : this.defaultAccountId,
      status: data.status.present ? data.status.value : this.status,
      endDateUtc:
          data.endDateUtc.present ? data.endDateUtc.value : this.endDateUtc,
      note: data.note.present ? data.note.value : this.note,
      reminderDaysBefore: data.reminderDaysBefore.present
          ? data.reminderDaysBefore.value
          : this.reminderDaysBefore,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subscription(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('totalAmountPaisa: $totalAmountPaisa, ')
          ..write('startYear: $startYear, ')
          ..write('startMonth: $startMonth, ')
          ..write('billingDay: $billingDay, ')
          ..write('ownerType: $ownerType, ')
          ..write('ownerPersonId: $ownerPersonId, ')
          ..write('defaultAccountId: $defaultAccountId, ')
          ..write('status: $status, ')
          ..write('endDateUtc: $endDateUtc, ')
          ..write('note: $note, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('reminderEnabled: $reminderEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      name,
      icon,
      colorHex,
      totalAmountPaisa,
      startYear,
      startMonth,
      billingDay,
      ownerType,
      ownerPersonId,
      defaultAccountId,
      status,
      endDateUtc,
      note,
      reminderDaysBefore,
      reminderEnabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subscription &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.totalAmountPaisa == this.totalAmountPaisa &&
          other.startYear == this.startYear &&
          other.startMonth == this.startMonth &&
          other.billingDay == this.billingDay &&
          other.ownerType == this.ownerType &&
          other.ownerPersonId == this.ownerPersonId &&
          other.defaultAccountId == this.defaultAccountId &&
          other.status == this.status &&
          other.endDateUtc == this.endDateUtc &&
          other.note == this.note &&
          other.reminderDaysBefore == this.reminderDaysBefore &&
          other.reminderEnabled == this.reminderEnabled);
}

class SubscriptionsCompanion extends UpdateCompanion<Subscription> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<String> icon;
  final Value<int> colorHex;
  final Value<int> totalAmountPaisa;
  final Value<int> startYear;
  final Value<int> startMonth;
  final Value<int> billingDay;
  final Value<String> ownerType;
  final Value<String?> ownerPersonId;
  final Value<String?> defaultAccountId;
  final Value<String> status;
  final Value<DateTime?> endDateUtc;
  final Value<String?> note;
  final Value<int> reminderDaysBefore;
  final Value<bool> reminderEnabled;
  final Value<int> rowid;
  const SubscriptionsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.totalAmountPaisa = const Value.absent(),
    this.startYear = const Value.absent(),
    this.startMonth = const Value.absent(),
    this.billingDay = const Value.absent(),
    this.ownerType = const Value.absent(),
    this.ownerPersonId = const Value.absent(),
    this.defaultAccountId = const Value.absent(),
    this.status = const Value.absent(),
    this.endDateUtc = const Value.absent(),
    this.note = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    required int totalAmountPaisa,
    required int startYear,
    required int startMonth,
    required int billingDay,
    required String ownerType,
    this.ownerPersonId = const Value.absent(),
    this.defaultAccountId = const Value.absent(),
    this.status = const Value.absent(),
    this.endDateUtc = const Value.absent(),
    this.note = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        name = Value(name),
        totalAmountPaisa = Value(totalAmountPaisa),
        startYear = Value(startYear),
        startMonth = Value(startMonth),
        billingDay = Value(billingDay),
        ownerType = Value(ownerType);
  static Insertable<Subscription> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? colorHex,
    Expression<int>? totalAmountPaisa,
    Expression<int>? startYear,
    Expression<int>? startMonth,
    Expression<int>? billingDay,
    Expression<String>? ownerType,
    Expression<String>? ownerPersonId,
    Expression<String>? defaultAccountId,
    Expression<String>? status,
    Expression<DateTime>? endDateUtc,
    Expression<String>? note,
    Expression<int>? reminderDaysBefore,
    Expression<bool>? reminderEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (totalAmountPaisa != null) 'total_amount_paisa': totalAmountPaisa,
      if (startYear != null) 'start_year': startYear,
      if (startMonth != null) 'start_month': startMonth,
      if (billingDay != null) 'billing_day': billingDay,
      if (ownerType != null) 'owner_type': ownerType,
      if (ownerPersonId != null) 'owner_person_id': ownerPersonId,
      if (defaultAccountId != null) 'default_account_id': defaultAccountId,
      if (status != null) 'status': status,
      if (endDateUtc != null) 'end_date_utc': endDateUtc,
      if (note != null) 'note': note,
      if (reminderDaysBefore != null)
        'reminder_days_before': reminderDaysBefore,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? name,
      Value<String>? icon,
      Value<int>? colorHex,
      Value<int>? totalAmountPaisa,
      Value<int>? startYear,
      Value<int>? startMonth,
      Value<int>? billingDay,
      Value<String>? ownerType,
      Value<String?>? ownerPersonId,
      Value<String?>? defaultAccountId,
      Value<String>? status,
      Value<DateTime?>? endDateUtc,
      Value<String?>? note,
      Value<int>? reminderDaysBefore,
      Value<bool>? reminderEnabled,
      Value<int>? rowid}) {
    return SubscriptionsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      totalAmountPaisa: totalAmountPaisa ?? this.totalAmountPaisa,
      startYear: startYear ?? this.startYear,
      startMonth: startMonth ?? this.startMonth,
      billingDay: billingDay ?? this.billingDay,
      ownerType: ownerType ?? this.ownerType,
      ownerPersonId: ownerPersonId ?? this.ownerPersonId,
      defaultAccountId: defaultAccountId ?? this.defaultAccountId,
      status: status ?? this.status,
      endDateUtc: endDateUtc ?? this.endDateUtc,
      note: note ?? this.note,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (totalAmountPaisa.present) {
      map['total_amount_paisa'] = Variable<int>(totalAmountPaisa.value);
    }
    if (startYear.present) {
      map['start_year'] = Variable<int>(startYear.value);
    }
    if (startMonth.present) {
      map['start_month'] = Variable<int>(startMonth.value);
    }
    if (billingDay.present) {
      map['billing_day'] = Variable<int>(billingDay.value);
    }
    if (ownerType.present) {
      map['owner_type'] = Variable<String>(ownerType.value);
    }
    if (ownerPersonId.present) {
      map['owner_person_id'] = Variable<String>(ownerPersonId.value);
    }
    if (defaultAccountId.present) {
      map['default_account_id'] = Variable<String>(defaultAccountId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (endDateUtc.present) {
      map['end_date_utc'] = Variable<DateTime>(endDateUtc.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (reminderDaysBefore.present) {
      map['reminder_days_before'] = Variable<int>(reminderDaysBefore.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('totalAmountPaisa: $totalAmountPaisa, ')
          ..write('startYear: $startYear, ')
          ..write('startMonth: $startMonth, ')
          ..write('billingDay: $billingDay, ')
          ..write('ownerType: $ownerType, ')
          ..write('ownerPersonId: $ownerPersonId, ')
          ..write('defaultAccountId: $defaultAccountId, ')
          ..write('status: $status, ')
          ..write('endDateUtc: $endDateUtc, ')
          ..write('note: $note, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionMembersTable extends SubscriptionMembers
    with TableInfo<$SubscriptionMembersTable, SubscriptionMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _subscriptionIdMeta =
      const VerificationMeta('subscriptionId');
  @override
  late final GeneratedColumn<String> subscriptionId = GeneratedColumn<String>(
      'subscription_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isMeMeta = const VerificationMeta('isMe');
  @override
  late final GeneratedColumn<bool> isMe = GeneratedColumn<bool>(
      'is_me', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_me" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _personIdMeta =
      const VerificationMeta('personId');
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
      'person_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sharePaisaMeta =
      const VerificationMeta('sharePaisa');
  @override
  late final GeneratedColumn<int> sharePaisa = GeneratedColumn<int>(
      'share_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _splitModeMeta =
      const VerificationMeta('splitMode');
  @override
  late final GeneratedColumn<String> splitMode = GeneratedColumn<String>(
      'split_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('equal'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        subscriptionId,
        isMe,
        personId,
        sharePaisa,
        splitMode
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_members';
  @override
  VerificationContext validateIntegrity(Insertable<SubscriptionMember> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('subscription_id')) {
      context.handle(
          _subscriptionIdMeta,
          subscriptionId.isAcceptableOrUnknown(
              data['subscription_id']!, _subscriptionIdMeta));
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('is_me')) {
      context.handle(
          _isMeMeta, isMe.isAcceptableOrUnknown(data['is_me']!, _isMeMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(_personIdMeta,
          personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta));
    }
    if (data.containsKey('share_paisa')) {
      context.handle(
          _sharePaisaMeta,
          sharePaisa.isAcceptableOrUnknown(
              data['share_paisa']!, _sharePaisaMeta));
    } else if (isInserting) {
      context.missing(_sharePaisaMeta);
    }
    if (data.containsKey('split_mode')) {
      context.handle(_splitModeMeta,
          splitMode.isAcceptableOrUnknown(data['split_mode']!, _splitModeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionMember(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      subscriptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}subscription_id'])!,
      isMe: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_me'])!,
      personId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_id']),
      sharePaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}share_paisa'])!,
      splitMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}split_mode'])!,
    );
  }

  @override
  $SubscriptionMembersTable createAlias(String alias) {
    return $SubscriptionMembersTable(attachedDatabase, alias);
  }
}

class SubscriptionMember extends DataClass
    implements Insertable<SubscriptionMember> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String subscriptionId;
  final bool isMe;
  final String? personId;
  final int sharePaisa;
  final String splitMode;
  const SubscriptionMember(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.subscriptionId,
      required this.isMe,
      this.personId,
      required this.sharePaisa,
      required this.splitMode});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['subscription_id'] = Variable<String>(subscriptionId);
    map['is_me'] = Variable<bool>(isMe);
    if (!nullToAbsent || personId != null) {
      map['person_id'] = Variable<String>(personId);
    }
    map['share_paisa'] = Variable<int>(sharePaisa);
    map['split_mode'] = Variable<String>(splitMode);
    return map;
  }

  SubscriptionMembersCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionMembersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      subscriptionId: Value(subscriptionId),
      isMe: Value(isMe),
      personId: personId == null && nullToAbsent
          ? const Value.absent()
          : Value(personId),
      sharePaisa: Value(sharePaisa),
      splitMode: Value(splitMode),
    );
  }

  factory SubscriptionMember.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionMember(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      subscriptionId: serializer.fromJson<String>(json['subscriptionId']),
      isMe: serializer.fromJson<bool>(json['isMe']),
      personId: serializer.fromJson<String?>(json['personId']),
      sharePaisa: serializer.fromJson<int>(json['sharePaisa']),
      splitMode: serializer.fromJson<String>(json['splitMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'subscriptionId': serializer.toJson<String>(subscriptionId),
      'isMe': serializer.toJson<bool>(isMe),
      'personId': serializer.toJson<String?>(personId),
      'sharePaisa': serializer.toJson<int>(sharePaisa),
      'splitMode': serializer.toJson<String>(splitMode),
    };
  }

  SubscriptionMember copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? subscriptionId,
          bool? isMe,
          Value<String?> personId = const Value.absent(),
          int? sharePaisa,
          String? splitMode}) =>
      SubscriptionMember(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        subscriptionId: subscriptionId ?? this.subscriptionId,
        isMe: isMe ?? this.isMe,
        personId: personId.present ? personId.value : this.personId,
        sharePaisa: sharePaisa ?? this.sharePaisa,
        splitMode: splitMode ?? this.splitMode,
      );
  SubscriptionMember copyWithCompanion(SubscriptionMembersCompanion data) {
    return SubscriptionMember(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      isMe: data.isMe.present ? data.isMe.value : this.isMe,
      personId: data.personId.present ? data.personId.value : this.personId,
      sharePaisa:
          data.sharePaisa.present ? data.sharePaisa.value : this.sharePaisa,
      splitMode: data.splitMode.present ? data.splitMode.value : this.splitMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionMember(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('isMe: $isMe, ')
          ..write('personId: $personId, ')
          ..write('sharePaisa: $sharePaisa, ')
          ..write('splitMode: $splitMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, deletedAt,
      subscriptionId, isMe, personId, sharePaisa, splitMode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionMember &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.subscriptionId == this.subscriptionId &&
          other.isMe == this.isMe &&
          other.personId == this.personId &&
          other.sharePaisa == this.sharePaisa &&
          other.splitMode == this.splitMode);
}

class SubscriptionMembersCompanion extends UpdateCompanion<SubscriptionMember> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> subscriptionId;
  final Value<bool> isMe;
  final Value<String?> personId;
  final Value<int> sharePaisa;
  final Value<String> splitMode;
  final Value<int> rowid;
  const SubscriptionMembersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.subscriptionId = const Value.absent(),
    this.isMe = const Value.absent(),
    this.personId = const Value.absent(),
    this.sharePaisa = const Value.absent(),
    this.splitMode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionMembersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String subscriptionId,
    this.isMe = const Value.absent(),
    this.personId = const Value.absent(),
    required int sharePaisa,
    this.splitMode = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        subscriptionId = Value(subscriptionId),
        sharePaisa = Value(sharePaisa);
  static Insertable<SubscriptionMember> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? subscriptionId,
    Expression<bool>? isMe,
    Expression<String>? personId,
    Expression<int>? sharePaisa,
    Expression<String>? splitMode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (isMe != null) 'is_me': isMe,
      if (personId != null) 'person_id': personId,
      if (sharePaisa != null) 'share_paisa': sharePaisa,
      if (splitMode != null) 'split_mode': splitMode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionMembersCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? subscriptionId,
      Value<bool>? isMe,
      Value<String?>? personId,
      Value<int>? sharePaisa,
      Value<String>? splitMode,
      Value<int>? rowid}) {
    return SubscriptionMembersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      isMe: isMe ?? this.isMe,
      personId: personId ?? this.personId,
      sharePaisa: sharePaisa ?? this.sharePaisa,
      splitMode: splitMode ?? this.splitMode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<String>(subscriptionId.value);
    }
    if (isMe.present) {
      map['is_me'] = Variable<bool>(isMe.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (sharePaisa.present) {
      map['share_paisa'] = Variable<int>(sharePaisa.value);
    }
    if (splitMode.present) {
      map['split_mode'] = Variable<String>(splitMode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionMembersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('isMe: $isMe, ')
          ..write('personId: $personId, ')
          ..write('sharePaisa: $sharePaisa, ')
          ..write('splitMode: $splitMode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionPriceHistoryTable extends SubscriptionPriceHistory
    with
        TableInfo<$SubscriptionPriceHistoryTable,
            SubscriptionPriceHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionPriceHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _subscriptionIdMeta =
      const VerificationMeta('subscriptionId');
  @override
  late final GeneratedColumn<String> subscriptionId = GeneratedColumn<String>(
      'subscription_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountPaisaMeta =
      const VerificationMeta('amountPaisa');
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
      'amount_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _effectiveYearMeta =
      const VerificationMeta('effectiveYear');
  @override
  late final GeneratedColumn<int> effectiveYear = GeneratedColumn<int>(
      'effective_year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _effectiveMonthMeta =
      const VerificationMeta('effectiveMonth');
  @override
  late final GeneratedColumn<int> effectiveMonth = GeneratedColumn<int>(
      'effective_month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        subscriptionId,
        amountPaisa,
        effectiveYear,
        effectiveMonth,
        note
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_price_history';
  @override
  VerificationContext validateIntegrity(
      Insertable<SubscriptionPriceHistoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('subscription_id')) {
      context.handle(
          _subscriptionIdMeta,
          subscriptionId.isAcceptableOrUnknown(
              data['subscription_id']!, _subscriptionIdMeta));
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
          _amountPaisaMeta,
          amountPaisa.isAcceptableOrUnknown(
              data['amount_paisa']!, _amountPaisaMeta));
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
    }
    if (data.containsKey('effective_year')) {
      context.handle(
          _effectiveYearMeta,
          effectiveYear.isAcceptableOrUnknown(
              data['effective_year']!, _effectiveYearMeta));
    } else if (isInserting) {
      context.missing(_effectiveYearMeta);
    }
    if (data.containsKey('effective_month')) {
      context.handle(
          _effectiveMonthMeta,
          effectiveMonth.isAcceptableOrUnknown(
              data['effective_month']!, _effectiveMonthMeta));
    } else if (isInserting) {
      context.missing(_effectiveMonthMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionPriceHistoryData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionPriceHistoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      subscriptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}subscription_id'])!,
      amountPaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paisa'])!,
      effectiveYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}effective_year'])!,
      effectiveMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}effective_month'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
    );
  }

  @override
  $SubscriptionPriceHistoryTable createAlias(String alias) {
    return $SubscriptionPriceHistoryTable(attachedDatabase, alias);
  }
}

class SubscriptionPriceHistoryData extends DataClass
    implements Insertable<SubscriptionPriceHistoryData> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String subscriptionId;
  final int amountPaisa;
  final int effectiveYear;
  final int effectiveMonth;
  final String? note;
  const SubscriptionPriceHistoryData(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.subscriptionId,
      required this.amountPaisa,
      required this.effectiveYear,
      required this.effectiveMonth,
      this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['subscription_id'] = Variable<String>(subscriptionId);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    map['effective_year'] = Variable<int>(effectiveYear);
    map['effective_month'] = Variable<int>(effectiveMonth);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  SubscriptionPriceHistoryCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionPriceHistoryCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      subscriptionId: Value(subscriptionId),
      amountPaisa: Value(amountPaisa),
      effectiveYear: Value(effectiveYear),
      effectiveMonth: Value(effectiveMonth),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory SubscriptionPriceHistoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionPriceHistoryData(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      subscriptionId: serializer.fromJson<String>(json['subscriptionId']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      effectiveYear: serializer.fromJson<int>(json['effectiveYear']),
      effectiveMonth: serializer.fromJson<int>(json['effectiveMonth']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'subscriptionId': serializer.toJson<String>(subscriptionId),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'effectiveYear': serializer.toJson<int>(effectiveYear),
      'effectiveMonth': serializer.toJson<int>(effectiveMonth),
      'note': serializer.toJson<String?>(note),
    };
  }

  SubscriptionPriceHistoryData copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? subscriptionId,
          int? amountPaisa,
          int? effectiveYear,
          int? effectiveMonth,
          Value<String?> note = const Value.absent()}) =>
      SubscriptionPriceHistoryData(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        subscriptionId: subscriptionId ?? this.subscriptionId,
        amountPaisa: amountPaisa ?? this.amountPaisa,
        effectiveYear: effectiveYear ?? this.effectiveYear,
        effectiveMonth: effectiveMonth ?? this.effectiveMonth,
        note: note.present ? note.value : this.note,
      );
  SubscriptionPriceHistoryData copyWithCompanion(
      SubscriptionPriceHistoryCompanion data) {
    return SubscriptionPriceHistoryData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      amountPaisa:
          data.amountPaisa.present ? data.amountPaisa.value : this.amountPaisa,
      effectiveYear: data.effectiveYear.present
          ? data.effectiveYear.value
          : this.effectiveYear,
      effectiveMonth: data.effectiveMonth.present
          ? data.effectiveMonth.value
          : this.effectiveMonth,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPriceHistoryData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('effectiveYear: $effectiveYear, ')
          ..write('effectiveMonth: $effectiveMonth, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, deletedAt,
      subscriptionId, amountPaisa, effectiveYear, effectiveMonth, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionPriceHistoryData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.subscriptionId == this.subscriptionId &&
          other.amountPaisa == this.amountPaisa &&
          other.effectiveYear == this.effectiveYear &&
          other.effectiveMonth == this.effectiveMonth &&
          other.note == this.note);
}

class SubscriptionPriceHistoryCompanion
    extends UpdateCompanion<SubscriptionPriceHistoryData> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> subscriptionId;
  final Value<int> amountPaisa;
  final Value<int> effectiveYear;
  final Value<int> effectiveMonth;
  final Value<String?> note;
  final Value<int> rowid;
  const SubscriptionPriceHistoryCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.subscriptionId = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.effectiveYear = const Value.absent(),
    this.effectiveMonth = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionPriceHistoryCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String subscriptionId,
    required int amountPaisa,
    required int effectiveYear,
    required int effectiveMonth,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        subscriptionId = Value(subscriptionId),
        amountPaisa = Value(amountPaisa),
        effectiveYear = Value(effectiveYear),
        effectiveMonth = Value(effectiveMonth);
  static Insertable<SubscriptionPriceHistoryData> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? subscriptionId,
    Expression<int>? amountPaisa,
    Expression<int>? effectiveYear,
    Expression<int>? effectiveMonth,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (effectiveYear != null) 'effective_year': effectiveYear,
      if (effectiveMonth != null) 'effective_month': effectiveMonth,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionPriceHistoryCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? subscriptionId,
      Value<int>? amountPaisa,
      Value<int>? effectiveYear,
      Value<int>? effectiveMonth,
      Value<String?>? note,
      Value<int>? rowid}) {
    return SubscriptionPriceHistoryCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      effectiveYear: effectiveYear ?? this.effectiveYear,
      effectiveMonth: effectiveMonth ?? this.effectiveMonth,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<String>(subscriptionId.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (effectiveYear.present) {
      map['effective_year'] = Variable<int>(effectiveYear.value);
    }
    if (effectiveMonth.present) {
      map['effective_month'] = Variable<int>(effectiveMonth.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPriceHistoryCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('effectiveYear: $effectiveYear, ')
          ..write('effectiveMonth: $effectiveMonth, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionCyclesTable extends SubscriptionCycles
    with TableInfo<$SubscriptionCyclesTable, SubscriptionCycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionCyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _subscriptionIdMeta =
      const VerificationMeta('subscriptionId');
  @override
  late final GeneratedColumn<String> subscriptionId = GeneratedColumn<String>(
      'subscription_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cycleYearMeta =
      const VerificationMeta('cycleYear');
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
      'cycle_year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _cycleMonthMeta =
      const VerificationMeta('cycleMonth');
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
      'cycle_month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dueDateUtcMeta =
      const VerificationMeta('dueDateUtc');
  @override
  late final GeneratedColumn<DateTime> dueDateUtc = GeneratedColumn<DateTime>(
      'due_date_utc', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountPaisaMeta =
      const VerificationMeta('totalAmountPaisa');
  @override
  late final GeneratedColumn<int> totalAmountPaisa = GeneratedColumn<int>(
      'total_amount_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _providerPaidMeta =
      const VerificationMeta('providerPaid');
  @override
  late final GeneratedColumn<bool> providerPaid = GeneratedColumn<bool>(
      'provider_paid', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("provider_paid" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _providerPaidAtUtcMeta =
      const VerificationMeta('providerPaidAtUtc');
  @override
  late final GeneratedColumn<DateTime> providerPaidAtUtc =
      GeneratedColumn<DateTime>('provider_paid_at_utc', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _providerTransactionIdMeta =
      const VerificationMeta('providerTransactionId');
  @override
  late final GeneratedColumn<String> providerTransactionId =
      GeneratedColumn<String>('provider_transaction_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        subscriptionId,
        cycleYear,
        cycleMonth,
        dueDateUtc,
        totalAmountPaisa,
        providerPaid,
        providerPaidAtUtc,
        providerTransactionId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_cycles';
  @override
  VerificationContext validateIntegrity(Insertable<SubscriptionCycle> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('subscription_id')) {
      context.handle(
          _subscriptionIdMeta,
          subscriptionId.isAcceptableOrUnknown(
              data['subscription_id']!, _subscriptionIdMeta));
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('cycle_year')) {
      context.handle(_cycleYearMeta,
          cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta));
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
          _cycleMonthMeta,
          cycleMonth.isAcceptableOrUnknown(
              data['cycle_month']!, _cycleMonthMeta));
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    if (data.containsKey('due_date_utc')) {
      context.handle(
          _dueDateUtcMeta,
          dueDateUtc.isAcceptableOrUnknown(
              data['due_date_utc']!, _dueDateUtcMeta));
    } else if (isInserting) {
      context.missing(_dueDateUtcMeta);
    }
    if (data.containsKey('total_amount_paisa')) {
      context.handle(
          _totalAmountPaisaMeta,
          totalAmountPaisa.isAcceptableOrUnknown(
              data['total_amount_paisa']!, _totalAmountPaisaMeta));
    } else if (isInserting) {
      context.missing(_totalAmountPaisaMeta);
    }
    if (data.containsKey('provider_paid')) {
      context.handle(
          _providerPaidMeta,
          providerPaid.isAcceptableOrUnknown(
              data['provider_paid']!, _providerPaidMeta));
    }
    if (data.containsKey('provider_paid_at_utc')) {
      context.handle(
          _providerPaidAtUtcMeta,
          providerPaidAtUtc.isAcceptableOrUnknown(
              data['provider_paid_at_utc']!, _providerPaidAtUtcMeta));
    }
    if (data.containsKey('provider_transaction_id')) {
      context.handle(
          _providerTransactionIdMeta,
          providerTransactionId.isAcceptableOrUnknown(
              data['provider_transaction_id']!, _providerTransactionIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionCycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionCycle(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      subscriptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}subscription_id'])!,
      cycleYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cycle_year'])!,
      cycleMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cycle_month'])!,
      dueDateUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date_utc'])!,
      totalAmountPaisa: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_paisa'])!,
      providerPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}provider_paid'])!,
      providerPaidAtUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}provider_paid_at_utc']),
      providerTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}provider_transaction_id']),
    );
  }

  @override
  $SubscriptionCyclesTable createAlias(String alias) {
    return $SubscriptionCyclesTable(attachedDatabase, alias);
  }
}

class SubscriptionCycle extends DataClass
    implements Insertable<SubscriptionCycle> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String subscriptionId;
  final int cycleYear;
  final int cycleMonth;
  final DateTime dueDateUtc;
  final int totalAmountPaisa;
  final bool providerPaid;
  final DateTime? providerPaidAtUtc;
  final String? providerTransactionId;
  const SubscriptionCycle(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.subscriptionId,
      required this.cycleYear,
      required this.cycleMonth,
      required this.dueDateUtc,
      required this.totalAmountPaisa,
      required this.providerPaid,
      this.providerPaidAtUtc,
      this.providerTransactionId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['subscription_id'] = Variable<String>(subscriptionId);
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    map['due_date_utc'] = Variable<DateTime>(dueDateUtc);
    map['total_amount_paisa'] = Variable<int>(totalAmountPaisa);
    map['provider_paid'] = Variable<bool>(providerPaid);
    if (!nullToAbsent || providerPaidAtUtc != null) {
      map['provider_paid_at_utc'] = Variable<DateTime>(providerPaidAtUtc);
    }
    if (!nullToAbsent || providerTransactionId != null) {
      map['provider_transaction_id'] = Variable<String>(providerTransactionId);
    }
    return map;
  }

  SubscriptionCyclesCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionCyclesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      subscriptionId: Value(subscriptionId),
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
      dueDateUtc: Value(dueDateUtc),
      totalAmountPaisa: Value(totalAmountPaisa),
      providerPaid: Value(providerPaid),
      providerPaidAtUtc: providerPaidAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(providerPaidAtUtc),
      providerTransactionId: providerTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerTransactionId),
    );
  }

  factory SubscriptionCycle.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionCycle(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      subscriptionId: serializer.fromJson<String>(json['subscriptionId']),
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
      dueDateUtc: serializer.fromJson<DateTime>(json['dueDateUtc']),
      totalAmountPaisa: serializer.fromJson<int>(json['totalAmountPaisa']),
      providerPaid: serializer.fromJson<bool>(json['providerPaid']),
      providerPaidAtUtc:
          serializer.fromJson<DateTime?>(json['providerPaidAtUtc']),
      providerTransactionId:
          serializer.fromJson<String?>(json['providerTransactionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'subscriptionId': serializer.toJson<String>(subscriptionId),
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
      'dueDateUtc': serializer.toJson<DateTime>(dueDateUtc),
      'totalAmountPaisa': serializer.toJson<int>(totalAmountPaisa),
      'providerPaid': serializer.toJson<bool>(providerPaid),
      'providerPaidAtUtc': serializer.toJson<DateTime?>(providerPaidAtUtc),
      'providerTransactionId':
          serializer.toJson<String?>(providerTransactionId),
    };
  }

  SubscriptionCycle copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? subscriptionId,
          int? cycleYear,
          int? cycleMonth,
          DateTime? dueDateUtc,
          int? totalAmountPaisa,
          bool? providerPaid,
          Value<DateTime?> providerPaidAtUtc = const Value.absent(),
          Value<String?> providerTransactionId = const Value.absent()}) =>
      SubscriptionCycle(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        subscriptionId: subscriptionId ?? this.subscriptionId,
        cycleYear: cycleYear ?? this.cycleYear,
        cycleMonth: cycleMonth ?? this.cycleMonth,
        dueDateUtc: dueDateUtc ?? this.dueDateUtc,
        totalAmountPaisa: totalAmountPaisa ?? this.totalAmountPaisa,
        providerPaid: providerPaid ?? this.providerPaid,
        providerPaidAtUtc: providerPaidAtUtc.present
            ? providerPaidAtUtc.value
            : this.providerPaidAtUtc,
        providerTransactionId: providerTransactionId.present
            ? providerTransactionId.value
            : this.providerTransactionId,
      );
  SubscriptionCycle copyWithCompanion(SubscriptionCyclesCompanion data) {
    return SubscriptionCycle(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth:
          data.cycleMonth.present ? data.cycleMonth.value : this.cycleMonth,
      dueDateUtc:
          data.dueDateUtc.present ? data.dueDateUtc.value : this.dueDateUtc,
      totalAmountPaisa: data.totalAmountPaisa.present
          ? data.totalAmountPaisa.value
          : this.totalAmountPaisa,
      providerPaid: data.providerPaid.present
          ? data.providerPaid.value
          : this.providerPaid,
      providerPaidAtUtc: data.providerPaidAtUtc.present
          ? data.providerPaidAtUtc.value
          : this.providerPaidAtUtc,
      providerTransactionId: data.providerTransactionId.present
          ? data.providerTransactionId.value
          : this.providerTransactionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionCycle(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('totalAmountPaisa: $totalAmountPaisa, ')
          ..write('providerPaid: $providerPaid, ')
          ..write('providerPaidAtUtc: $providerPaidAtUtc, ')
          ..write('providerTransactionId: $providerTransactionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      subscriptionId,
      cycleYear,
      cycleMonth,
      dueDateUtc,
      totalAmountPaisa,
      providerPaid,
      providerPaidAtUtc,
      providerTransactionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionCycle &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.subscriptionId == this.subscriptionId &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth &&
          other.dueDateUtc == this.dueDateUtc &&
          other.totalAmountPaisa == this.totalAmountPaisa &&
          other.providerPaid == this.providerPaid &&
          other.providerPaidAtUtc == this.providerPaidAtUtc &&
          other.providerTransactionId == this.providerTransactionId);
}

class SubscriptionCyclesCompanion extends UpdateCompanion<SubscriptionCycle> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> subscriptionId;
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<DateTime> dueDateUtc;
  final Value<int> totalAmountPaisa;
  final Value<bool> providerPaid;
  final Value<DateTime?> providerPaidAtUtc;
  final Value<String?> providerTransactionId;
  final Value<int> rowid;
  const SubscriptionCyclesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.subscriptionId = const Value.absent(),
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.dueDateUtc = const Value.absent(),
    this.totalAmountPaisa = const Value.absent(),
    this.providerPaid = const Value.absent(),
    this.providerPaidAtUtc = const Value.absent(),
    this.providerTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionCyclesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String subscriptionId,
    required int cycleYear,
    required int cycleMonth,
    required DateTime dueDateUtc,
    required int totalAmountPaisa,
    this.providerPaid = const Value.absent(),
    this.providerPaidAtUtc = const Value.absent(),
    this.providerTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        subscriptionId = Value(subscriptionId),
        cycleYear = Value(cycleYear),
        cycleMonth = Value(cycleMonth),
        dueDateUtc = Value(dueDateUtc),
        totalAmountPaisa = Value(totalAmountPaisa);
  static Insertable<SubscriptionCycle> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? subscriptionId,
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<DateTime>? dueDateUtc,
    Expression<int>? totalAmountPaisa,
    Expression<bool>? providerPaid,
    Expression<DateTime>? providerPaidAtUtc,
    Expression<String>? providerTransactionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (dueDateUtc != null) 'due_date_utc': dueDateUtc,
      if (totalAmountPaisa != null) 'total_amount_paisa': totalAmountPaisa,
      if (providerPaid != null) 'provider_paid': providerPaid,
      if (providerPaidAtUtc != null) 'provider_paid_at_utc': providerPaidAtUtc,
      if (providerTransactionId != null)
        'provider_transaction_id': providerTransactionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionCyclesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? subscriptionId,
      Value<int>? cycleYear,
      Value<int>? cycleMonth,
      Value<DateTime>? dueDateUtc,
      Value<int>? totalAmountPaisa,
      Value<bool>? providerPaid,
      Value<DateTime?>? providerPaidAtUtc,
      Value<String?>? providerTransactionId,
      Value<int>? rowid}) {
    return SubscriptionCyclesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      dueDateUtc: dueDateUtc ?? this.dueDateUtc,
      totalAmountPaisa: totalAmountPaisa ?? this.totalAmountPaisa,
      providerPaid: providerPaid ?? this.providerPaid,
      providerPaidAtUtc: providerPaidAtUtc ?? this.providerPaidAtUtc,
      providerTransactionId:
          providerTransactionId ?? this.providerTransactionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<String>(subscriptionId.value);
    }
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (dueDateUtc.present) {
      map['due_date_utc'] = Variable<DateTime>(dueDateUtc.value);
    }
    if (totalAmountPaisa.present) {
      map['total_amount_paisa'] = Variable<int>(totalAmountPaisa.value);
    }
    if (providerPaid.present) {
      map['provider_paid'] = Variable<bool>(providerPaid.value);
    }
    if (providerPaidAtUtc.present) {
      map['provider_paid_at_utc'] = Variable<DateTime>(providerPaidAtUtc.value);
    }
    if (providerTransactionId.present) {
      map['provider_transaction_id'] =
          Variable<String>(providerTransactionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionCyclesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('totalAmountPaisa: $totalAmountPaisa, ')
          ..write('providerPaid: $providerPaid, ')
          ..write('providerPaidAtUtc: $providerPaidAtUtc, ')
          ..write('providerTransactionId: $providerTransactionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionCycleMembersTable extends SubscriptionCycleMembers
    with TableInfo<$SubscriptionCycleMembersTable, SubscriptionCycleMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionCycleMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _cycleIdMeta =
      const VerificationMeta('cycleId');
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
      'cycle_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
      'member_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isMeMeta = const VerificationMeta('isMe');
  @override
  late final GeneratedColumn<bool> isMe = GeneratedColumn<bool>(
      'is_me', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_me" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _personIdMeta =
      const VerificationMeta('personId');
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
      'person_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sharePaisaMeta =
      const VerificationMeta('sharePaisa');
  @override
  late final GeneratedColumn<int> sharePaisa = GeneratedColumn<int>(
      'share_paisa', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isPaidMeta = const VerificationMeta('isPaid');
  @override
  late final GeneratedColumn<bool> isPaid = GeneratedColumn<bool>(
      'is_paid', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_paid" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _paidAtUtcMeta =
      const VerificationMeta('paidAtUtc');
  @override
  late final GeneratedColumn<DateTime> paidAtUtc = GeneratedColumn<DateTime>(
      'paid_at_utc', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _linkedTransactionIdMeta =
      const VerificationMeta('linkedTransactionId');
  @override
  late final GeneratedColumn<String> linkedTransactionId =
      GeneratedColumn<String>('linked_transaction_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        cycleId,
        memberId,
        isMe,
        personId,
        sharePaisa,
        isPaid,
        paidAtUtc,
        accountId,
        linkedTransactionId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_cycle_members';
  @override
  VerificationContext validateIntegrity(
      Insertable<SubscriptionCycleMember> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('cycle_id')) {
      context.handle(_cycleIdMeta,
          cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta));
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('is_me')) {
      context.handle(
          _isMeMeta, isMe.isAcceptableOrUnknown(data['is_me']!, _isMeMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(_personIdMeta,
          personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta));
    }
    if (data.containsKey('share_paisa')) {
      context.handle(
          _sharePaisaMeta,
          sharePaisa.isAcceptableOrUnknown(
              data['share_paisa']!, _sharePaisaMeta));
    } else if (isInserting) {
      context.missing(_sharePaisaMeta);
    }
    if (data.containsKey('is_paid')) {
      context.handle(_isPaidMeta,
          isPaid.isAcceptableOrUnknown(data['is_paid']!, _isPaidMeta));
    }
    if (data.containsKey('paid_at_utc')) {
      context.handle(
          _paidAtUtcMeta,
          paidAtUtc.isAcceptableOrUnknown(
              data['paid_at_utc']!, _paidAtUtcMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    }
    if (data.containsKey('linked_transaction_id')) {
      context.handle(
          _linkedTransactionIdMeta,
          linkedTransactionId.isAcceptableOrUnknown(
              data['linked_transaction_id']!, _linkedTransactionIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionCycleMember map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionCycleMember(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      cycleId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cycle_id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}member_id'])!,
      isMe: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_me'])!,
      personId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_id']),
      sharePaisa: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}share_paisa'])!,
      isPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_paid'])!,
      paidAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}paid_at_utc']),
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id']),
      linkedTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}linked_transaction_id']),
    );
  }

  @override
  $SubscriptionCycleMembersTable createAlias(String alias) {
    return $SubscriptionCycleMembersTable(attachedDatabase, alias);
  }
}

class SubscriptionCycleMember extends DataClass
    implements Insertable<SubscriptionCycleMember> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String cycleId;
  final String memberId;
  final bool isMe;
  final String? personId;
  final int sharePaisa;
  final bool isPaid;
  final DateTime? paidAtUtc;
  final String? accountId;
  final String? linkedTransactionId;
  const SubscriptionCycleMember(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.cycleId,
      required this.memberId,
      required this.isMe,
      this.personId,
      required this.sharePaisa,
      required this.isPaid,
      this.paidAtUtc,
      this.accountId,
      this.linkedTransactionId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['cycle_id'] = Variable<String>(cycleId);
    map['member_id'] = Variable<String>(memberId);
    map['is_me'] = Variable<bool>(isMe);
    if (!nullToAbsent || personId != null) {
      map['person_id'] = Variable<String>(personId);
    }
    map['share_paisa'] = Variable<int>(sharePaisa);
    map['is_paid'] = Variable<bool>(isPaid);
    if (!nullToAbsent || paidAtUtc != null) {
      map['paid_at_utc'] = Variable<DateTime>(paidAtUtc);
    }
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    if (!nullToAbsent || linkedTransactionId != null) {
      map['linked_transaction_id'] = Variable<String>(linkedTransactionId);
    }
    return map;
  }

  SubscriptionCycleMembersCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionCycleMembersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      cycleId: Value(cycleId),
      memberId: Value(memberId),
      isMe: Value(isMe),
      personId: personId == null && nullToAbsent
          ? const Value.absent()
          : Value(personId),
      sharePaisa: Value(sharePaisa),
      isPaid: Value(isPaid),
      paidAtUtc: paidAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAtUtc),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      linkedTransactionId: linkedTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedTransactionId),
    );
  }

  factory SubscriptionCycleMember.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionCycleMember(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      cycleId: serializer.fromJson<String>(json['cycleId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      isMe: serializer.fromJson<bool>(json['isMe']),
      personId: serializer.fromJson<String?>(json['personId']),
      sharePaisa: serializer.fromJson<int>(json['sharePaisa']),
      isPaid: serializer.fromJson<bool>(json['isPaid']),
      paidAtUtc: serializer.fromJson<DateTime?>(json['paidAtUtc']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      linkedTransactionId:
          serializer.fromJson<String?>(json['linkedTransactionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'cycleId': serializer.toJson<String>(cycleId),
      'memberId': serializer.toJson<String>(memberId),
      'isMe': serializer.toJson<bool>(isMe),
      'personId': serializer.toJson<String?>(personId),
      'sharePaisa': serializer.toJson<int>(sharePaisa),
      'isPaid': serializer.toJson<bool>(isPaid),
      'paidAtUtc': serializer.toJson<DateTime?>(paidAtUtc),
      'accountId': serializer.toJson<String?>(accountId),
      'linkedTransactionId': serializer.toJson<String?>(linkedTransactionId),
    };
  }

  SubscriptionCycleMember copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? cycleId,
          String? memberId,
          bool? isMe,
          Value<String?> personId = const Value.absent(),
          int? sharePaisa,
          bool? isPaid,
          Value<DateTime?> paidAtUtc = const Value.absent(),
          Value<String?> accountId = const Value.absent(),
          Value<String?> linkedTransactionId = const Value.absent()}) =>
      SubscriptionCycleMember(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        cycleId: cycleId ?? this.cycleId,
        memberId: memberId ?? this.memberId,
        isMe: isMe ?? this.isMe,
        personId: personId.present ? personId.value : this.personId,
        sharePaisa: sharePaisa ?? this.sharePaisa,
        isPaid: isPaid ?? this.isPaid,
        paidAtUtc: paidAtUtc.present ? paidAtUtc.value : this.paidAtUtc,
        accountId: accountId.present ? accountId.value : this.accountId,
        linkedTransactionId: linkedTransactionId.present
            ? linkedTransactionId.value
            : this.linkedTransactionId,
      );
  SubscriptionCycleMember copyWithCompanion(
      SubscriptionCycleMembersCompanion data) {
    return SubscriptionCycleMember(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      isMe: data.isMe.present ? data.isMe.value : this.isMe,
      personId: data.personId.present ? data.personId.value : this.personId,
      sharePaisa:
          data.sharePaisa.present ? data.sharePaisa.value : this.sharePaisa,
      isPaid: data.isPaid.present ? data.isPaid.value : this.isPaid,
      paidAtUtc: data.paidAtUtc.present ? data.paidAtUtc.value : this.paidAtUtc,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      linkedTransactionId: data.linkedTransactionId.present
          ? data.linkedTransactionId.value
          : this.linkedTransactionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionCycleMember(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('cycleId: $cycleId, ')
          ..write('memberId: $memberId, ')
          ..write('isMe: $isMe, ')
          ..write('personId: $personId, ')
          ..write('sharePaisa: $sharePaisa, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAtUtc: $paidAtUtc, ')
          ..write('accountId: $accountId, ')
          ..write('linkedTransactionId: $linkedTransactionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      cycleId,
      memberId,
      isMe,
      personId,
      sharePaisa,
      isPaid,
      paidAtUtc,
      accountId,
      linkedTransactionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionCycleMember &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.cycleId == this.cycleId &&
          other.memberId == this.memberId &&
          other.isMe == this.isMe &&
          other.personId == this.personId &&
          other.sharePaisa == this.sharePaisa &&
          other.isPaid == this.isPaid &&
          other.paidAtUtc == this.paidAtUtc &&
          other.accountId == this.accountId &&
          other.linkedTransactionId == this.linkedTransactionId);
}

class SubscriptionCycleMembersCompanion
    extends UpdateCompanion<SubscriptionCycleMember> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> cycleId;
  final Value<String> memberId;
  final Value<bool> isMe;
  final Value<String?> personId;
  final Value<int> sharePaisa;
  final Value<bool> isPaid;
  final Value<DateTime?> paidAtUtc;
  final Value<String?> accountId;
  final Value<String?> linkedTransactionId;
  final Value<int> rowid;
  const SubscriptionCycleMembersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.isMe = const Value.absent(),
    this.personId = const Value.absent(),
    this.sharePaisa = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.paidAtUtc = const Value.absent(),
    this.accountId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionCycleMembersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String cycleId,
    required String memberId,
    this.isMe = const Value.absent(),
    this.personId = const Value.absent(),
    required int sharePaisa,
    this.isPaid = const Value.absent(),
    this.paidAtUtc = const Value.absent(),
    this.accountId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        cycleId = Value(cycleId),
        memberId = Value(memberId),
        sharePaisa = Value(sharePaisa);
  static Insertable<SubscriptionCycleMember> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? cycleId,
    Expression<String>? memberId,
    Expression<bool>? isMe,
    Expression<String>? personId,
    Expression<int>? sharePaisa,
    Expression<bool>? isPaid,
    Expression<DateTime>? paidAtUtc,
    Expression<String>? accountId,
    Expression<String>? linkedTransactionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (cycleId != null) 'cycle_id': cycleId,
      if (memberId != null) 'member_id': memberId,
      if (isMe != null) 'is_me': isMe,
      if (personId != null) 'person_id': personId,
      if (sharePaisa != null) 'share_paisa': sharePaisa,
      if (isPaid != null) 'is_paid': isPaid,
      if (paidAtUtc != null) 'paid_at_utc': paidAtUtc,
      if (accountId != null) 'account_id': accountId,
      if (linkedTransactionId != null)
        'linked_transaction_id': linkedTransactionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionCycleMembersCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? cycleId,
      Value<String>? memberId,
      Value<bool>? isMe,
      Value<String?>? personId,
      Value<int>? sharePaisa,
      Value<bool>? isPaid,
      Value<DateTime?>? paidAtUtc,
      Value<String?>? accountId,
      Value<String?>? linkedTransactionId,
      Value<int>? rowid}) {
    return SubscriptionCycleMembersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      cycleId: cycleId ?? this.cycleId,
      memberId: memberId ?? this.memberId,
      isMe: isMe ?? this.isMe,
      personId: personId ?? this.personId,
      sharePaisa: sharePaisa ?? this.sharePaisa,
      isPaid: isPaid ?? this.isPaid,
      paidAtUtc: paidAtUtc ?? this.paidAtUtc,
      accountId: accountId ?? this.accountId,
      linkedTransactionId: linkedTransactionId ?? this.linkedTransactionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (isMe.present) {
      map['is_me'] = Variable<bool>(isMe.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (sharePaisa.present) {
      map['share_paisa'] = Variable<int>(sharePaisa.value);
    }
    if (isPaid.present) {
      map['is_paid'] = Variable<bool>(isPaid.value);
    }
    if (paidAtUtc.present) {
      map['paid_at_utc'] = Variable<DateTime>(paidAtUtc.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (linkedTransactionId.present) {
      map['linked_transaction_id'] =
          Variable<String>(linkedTransactionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionCycleMembersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('cycleId: $cycleId, ')
          ..write('memberId: $memberId, ')
          ..write('isMe: $isMe, ')
          ..write('personId: $personId, ')
          ..write('sharePaisa: $sharePaisa, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAtUtc: $paidAtUtc, ')
          ..write('accountId: $accountId, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTableTable extends AppSettingsTable
    with TableInfo<$AppSettingsTableTable, AppSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
      'onboarding_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("onboarding_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _themeModeMeta =
      const VerificationMeta('themeMode');
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
      'theme_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('system'));
  static const VerificationMeta _dateFormatMeta =
      const VerificationMeta('dateFormat');
  @override
  late final GeneratedColumn<String> dateFormat = GeneratedColumn<String>(
      'date_format', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('dd MMM yyyy'));
  static const VerificationMeta _numberFormatMeta =
      const VerificationMeta('numberFormat');
  @override
  late final GeneratedColumn<String> numberFormat = GeneratedColumn<String>(
      'number_format', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en_IN'));
  static const VerificationMeta _weekStartDayMeta =
      const VerificationMeta('weekStartDay');
  @override
  late final GeneratedColumn<int> weekStartDay = GeneratedColumn<int>(
      'week_start_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(6));
  static const VerificationMeta _appLockEnabledMeta =
      const VerificationMeta('appLockEnabled');
  @override
  late final GeneratedColumn<bool> appLockEnabled = GeneratedColumn<bool>(
      'app_lock_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("app_lock_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _pinHashMeta =
      const VerificationMeta('pinHash');
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
      'pin_hash', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastUsedAccountIdMeta =
      const VerificationMeta('lastUsedAccountId');
  @override
  late final GeneratedColumn<String> lastUsedAccountId =
      GeneratedColumn<String>('last_used_account_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        deletedAt,
        onboardingCompleted,
        themeMode,
        dateFormat,
        numberFormat,
        weekStartDay,
        appLockEnabled,
        pinHash,
        lastUsedAccountId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
      Insertable<AppSettingsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
          _onboardingCompletedMeta,
          onboardingCompleted.isAcceptableOrUnknown(
              data['onboarding_completed']!, _onboardingCompletedMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(_themeModeMeta,
          themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta));
    }
    if (data.containsKey('date_format')) {
      context.handle(
          _dateFormatMeta,
          dateFormat.isAcceptableOrUnknown(
              data['date_format']!, _dateFormatMeta));
    }
    if (data.containsKey('number_format')) {
      context.handle(
          _numberFormatMeta,
          numberFormat.isAcceptableOrUnknown(
              data['number_format']!, _numberFormatMeta));
    }
    if (data.containsKey('week_start_day')) {
      context.handle(
          _weekStartDayMeta,
          weekStartDay.isAcceptableOrUnknown(
              data['week_start_day']!, _weekStartDayMeta));
    }
    if (data.containsKey('app_lock_enabled')) {
      context.handle(
          _appLockEnabledMeta,
          appLockEnabled.isAcceptableOrUnknown(
              data['app_lock_enabled']!, _appLockEnabledMeta));
    }
    if (data.containsKey('pin_hash')) {
      context.handle(_pinHashMeta,
          pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta));
    }
    if (data.containsKey('last_used_account_id')) {
      context.handle(
          _lastUsedAccountIdMeta,
          lastUsedAccountId.isAcceptableOrUnknown(
              data['last_used_account_id']!, _lastUsedAccountIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      onboardingCompleted: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}onboarding_completed'])!,
      themeMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme_mode'])!,
      dateFormat: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_format'])!,
      numberFormat: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}number_format'])!,
      weekStartDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}week_start_day'])!,
      appLockEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}app_lock_enabled'])!,
      pinHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_hash']),
      lastUsedAccountId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_used_account_id']),
    );
  }

  @override
  $AppSettingsTableTable createAlias(String alias) {
    return $AppSettingsTableTable(attachedDatabase, alias);
  }
}

class AppSettingsTableData extends DataClass
    implements Insertable<AppSettingsTableData> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final bool onboardingCompleted;
  final String themeMode;
  final String dateFormat;
  final String numberFormat;
  final int weekStartDay;
  final bool appLockEnabled;
  final String? pinHash;
  final String? lastUsedAccountId;
  const AppSettingsTableData(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.onboardingCompleted,
      required this.themeMode,
      required this.dateFormat,
      required this.numberFormat,
      required this.weekStartDay,
      required this.appLockEnabled,
      this.pinHash,
      this.lastUsedAccountId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['theme_mode'] = Variable<String>(themeMode);
    map['date_format'] = Variable<String>(dateFormat);
    map['number_format'] = Variable<String>(numberFormat);
    map['week_start_day'] = Variable<int>(weekStartDay);
    map['app_lock_enabled'] = Variable<bool>(appLockEnabled);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    if (!nullToAbsent || lastUsedAccountId != null) {
      map['last_used_account_id'] = Variable<String>(lastUsedAccountId);
    }
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      onboardingCompleted: Value(onboardingCompleted),
      themeMode: Value(themeMode),
      dateFormat: Value(dateFormat),
      numberFormat: Value(numberFormat),
      weekStartDay: Value(weekStartDay),
      appLockEnabled: Value(appLockEnabled),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      lastUsedAccountId: lastUsedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUsedAccountId),
    );
  }

  factory AppSettingsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsTableData(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      onboardingCompleted:
          serializer.fromJson<bool>(json['onboardingCompleted']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      dateFormat: serializer.fromJson<String>(json['dateFormat']),
      numberFormat: serializer.fromJson<String>(json['numberFormat']),
      weekStartDay: serializer.fromJson<int>(json['weekStartDay']),
      appLockEnabled: serializer.fromJson<bool>(json['appLockEnabled']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      lastUsedAccountId:
          serializer.fromJson<String?>(json['lastUsedAccountId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'themeMode': serializer.toJson<String>(themeMode),
      'dateFormat': serializer.toJson<String>(dateFormat),
      'numberFormat': serializer.toJson<String>(numberFormat),
      'weekStartDay': serializer.toJson<int>(weekStartDay),
      'appLockEnabled': serializer.toJson<bool>(appLockEnabled),
      'pinHash': serializer.toJson<String?>(pinHash),
      'lastUsedAccountId': serializer.toJson<String?>(lastUsedAccountId),
    };
  }

  AppSettingsTableData copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          bool? onboardingCompleted,
          String? themeMode,
          String? dateFormat,
          String? numberFormat,
          int? weekStartDay,
          bool? appLockEnabled,
          Value<String?> pinHash = const Value.absent(),
          Value<String?> lastUsedAccountId = const Value.absent()}) =>
      AppSettingsTableData(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
        themeMode: themeMode ?? this.themeMode,
        dateFormat: dateFormat ?? this.dateFormat,
        numberFormat: numberFormat ?? this.numberFormat,
        weekStartDay: weekStartDay ?? this.weekStartDay,
        appLockEnabled: appLockEnabled ?? this.appLockEnabled,
        pinHash: pinHash.present ? pinHash.value : this.pinHash,
        lastUsedAccountId: lastUsedAccountId.present
            ? lastUsedAccountId.value
            : this.lastUsedAccountId,
      );
  AppSettingsTableData copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      dateFormat:
          data.dateFormat.present ? data.dateFormat.value : this.dateFormat,
      numberFormat: data.numberFormat.present
          ? data.numberFormat.value
          : this.numberFormat,
      weekStartDay: data.weekStartDay.present
          ? data.weekStartDay.value
          : this.weekStartDay,
      appLockEnabled: data.appLockEnabled.present
          ? data.appLockEnabled.value
          : this.appLockEnabled,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      lastUsedAccountId: data.lastUsedAccountId.present
          ? data.lastUsedAccountId.value
          : this.lastUsedAccountId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('themeMode: $themeMode, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('numberFormat: $numberFormat, ')
          ..write('weekStartDay: $weekStartDay, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('pinHash: $pinHash, ')
          ..write('lastUsedAccountId: $lastUsedAccountId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      deletedAt,
      onboardingCompleted,
      themeMode,
      dateFormat,
      numberFormat,
      weekStartDay,
      appLockEnabled,
      pinHash,
      lastUsedAccountId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.themeMode == this.themeMode &&
          other.dateFormat == this.dateFormat &&
          other.numberFormat == this.numberFormat &&
          other.weekStartDay == this.weekStartDay &&
          other.appLockEnabled == this.appLockEnabled &&
          other.pinHash == this.pinHash &&
          other.lastUsedAccountId == this.lastUsedAccountId);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsTableData> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<bool> onboardingCompleted;
  final Value<String> themeMode;
  final Value<String> dateFormat;
  final Value<String> numberFormat;
  final Value<int> weekStartDay;
  final Value<bool> appLockEnabled;
  final Value<String?> pinHash;
  final Value<String?> lastUsedAccountId;
  final Value<int> rowid;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.numberFormat = const Value.absent(),
    this.weekStartDay = const Value.absent(),
    this.appLockEnabled = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.lastUsedAccountId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.numberFormat = const Value.absent(),
    this.weekStartDay = const Value.absent(),
    this.appLockEnabled = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.lastUsedAccountId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AppSettingsTableData> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<bool>? onboardingCompleted,
    Expression<String>? themeMode,
    Expression<String>? dateFormat,
    Expression<String>? numberFormat,
    Expression<int>? weekStartDay,
    Expression<bool>? appLockEnabled,
    Expression<String>? pinHash,
    Expression<String>? lastUsedAccountId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (themeMode != null) 'theme_mode': themeMode,
      if (dateFormat != null) 'date_format': dateFormat,
      if (numberFormat != null) 'number_format': numberFormat,
      if (weekStartDay != null) 'week_start_day': weekStartDay,
      if (appLockEnabled != null) 'app_lock_enabled': appLockEnabled,
      if (pinHash != null) 'pin_hash': pinHash,
      if (lastUsedAccountId != null) 'last_used_account_id': lastUsedAccountId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsTableCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<bool>? onboardingCompleted,
      Value<String>? themeMode,
      Value<String>? dateFormat,
      Value<String>? numberFormat,
      Value<int>? weekStartDay,
      Value<bool>? appLockEnabled,
      Value<String?>? pinHash,
      Value<String?>? lastUsedAccountId,
      Value<int>? rowid}) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      themeMode: themeMode ?? this.themeMode,
      dateFormat: dateFormat ?? this.dateFormat,
      numberFormat: numberFormat ?? this.numberFormat,
      weekStartDay: weekStartDay ?? this.weekStartDay,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      pinHash: pinHash ?? this.pinHash,
      lastUsedAccountId: lastUsedAccountId ?? this.lastUsedAccountId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (dateFormat.present) {
      map['date_format'] = Variable<String>(dateFormat.value);
    }
    if (numberFormat.present) {
      map['number_format'] = Variable<String>(numberFormat.value);
    }
    if (weekStartDay.present) {
      map['week_start_day'] = Variable<int>(weekStartDay.value);
    }
    if (appLockEnabled.present) {
      map['app_lock_enabled'] = Variable<bool>(appLockEnabled.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (lastUsedAccountId.present) {
      map['last_used_account_id'] = Variable<String>(lastUsedAccountId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('themeMode: $themeMode, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('numberFormat: $numberFormat, ')
          ..write('weekStartDay: $weekStartDay, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('pinHash: $pinHash, ')
          ..write('lastUsedAccountId: $lastUsedAccountId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetaTableTable extends SyncMetaTable
    with TableInfo<$SyncMetaTableTable, SyncMetaTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _baseUrlMeta =
      const VerificationMeta('baseUrl');
  @override
  late final GeneratedColumn<String> baseUrl = GeneratedColumn<String>(
      'base_url', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('http://10.0.2.2:3000'));
  static const VerificationMeta _accessTokenMeta =
      const VerificationMeta('accessToken');
  @override
  late final GeneratedColumn<String> accessToken = GeneratedColumn<String>(
      'access_token', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _refreshTokenMeta =
      const VerificationMeta('refreshToken');
  @override
  late final GeneratedColumn<String> refreshToken = GeneratedColumn<String>(
      'refresh_token', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userEmailMeta =
      const VerificationMeta('userEmail');
  @override
  late final GeneratedColumn<String> userEmail = GeneratedColumn<String>(
      'user_email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userNameMeta =
      const VerificationMeta('userName');
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
      'user_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastPulledAtUtcMeta =
      const VerificationMeta('lastPulledAtUtc');
  @override
  late final GeneratedColumn<DateTime> lastPulledAtUtc =
      GeneratedColumn<DateTime>('last_pulled_at_utc', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtUtcMeta =
      const VerificationMeta('lastSyncedAtUtc');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAtUtc =
      GeneratedColumn<DateTime>('last_synced_at_utc', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _suppressTriggersMeta =
      const VerificationMeta('suppressTriggers');
  @override
  late final GeneratedColumn<int> suppressTriggers = GeneratedColumn<int>(
      'suppress_triggers', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        baseUrl,
        accessToken,
        refreshToken,
        userId,
        userEmail,
        userName,
        lastPulledAtUtc,
        lastSyncedAtUtc,
        suppressTriggers
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_meta';
  @override
  VerificationContext validateIntegrity(Insertable<SyncMetaTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('base_url')) {
      context.handle(_baseUrlMeta,
          baseUrl.isAcceptableOrUnknown(data['base_url']!, _baseUrlMeta));
    }
    if (data.containsKey('access_token')) {
      context.handle(
          _accessTokenMeta,
          accessToken.isAcceptableOrUnknown(
              data['access_token']!, _accessTokenMeta));
    }
    if (data.containsKey('refresh_token')) {
      context.handle(
          _refreshTokenMeta,
          refreshToken.isAcceptableOrUnknown(
              data['refresh_token']!, _refreshTokenMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('user_email')) {
      context.handle(_userEmailMeta,
          userEmail.isAcceptableOrUnknown(data['user_email']!, _userEmailMeta));
    }
    if (data.containsKey('user_name')) {
      context.handle(_userNameMeta,
          userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta));
    }
    if (data.containsKey('last_pulled_at_utc')) {
      context.handle(
          _lastPulledAtUtcMeta,
          lastPulledAtUtc.isAcceptableOrUnknown(
              data['last_pulled_at_utc']!, _lastPulledAtUtcMeta));
    }
    if (data.containsKey('last_synced_at_utc')) {
      context.handle(
          _lastSyncedAtUtcMeta,
          lastSyncedAtUtc.isAcceptableOrUnknown(
              data['last_synced_at_utc']!, _lastSyncedAtUtcMeta));
    }
    if (data.containsKey('suppress_triggers')) {
      context.handle(
          _suppressTriggersMeta,
          suppressTriggers.isAcceptableOrUnknown(
              data['suppress_triggers']!, _suppressTriggersMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncMetaTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetaTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      baseUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}base_url'])!,
      accessToken: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}access_token']),
      refreshToken: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}refresh_token']),
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      userEmail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_email']),
      userName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_name']),
      lastPulledAtUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_pulled_at_utc']),
      lastSyncedAtUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at_utc']),
      suppressTriggers: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}suppress_triggers'])!,
    );
  }

  @override
  $SyncMetaTableTable createAlias(String alias) {
    return $SyncMetaTableTable(attachedDatabase, alias);
  }
}

class SyncMetaTableData extends DataClass
    implements Insertable<SyncMetaTableData> {
  final String id;
  final String baseUrl;
  final String? accessToken;
  final String? refreshToken;
  final String? userId;
  final String? userEmail;
  final String? userName;
  final DateTime? lastPulledAtUtc;
  final DateTime? lastSyncedAtUtc;
  final int suppressTriggers;
  const SyncMetaTableData(
      {required this.id,
      required this.baseUrl,
      this.accessToken,
      this.refreshToken,
      this.userId,
      this.userEmail,
      this.userName,
      this.lastPulledAtUtc,
      this.lastSyncedAtUtc,
      required this.suppressTriggers});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['base_url'] = Variable<String>(baseUrl);
    if (!nullToAbsent || accessToken != null) {
      map['access_token'] = Variable<String>(accessToken);
    }
    if (!nullToAbsent || refreshToken != null) {
      map['refresh_token'] = Variable<String>(refreshToken);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || userEmail != null) {
      map['user_email'] = Variable<String>(userEmail);
    }
    if (!nullToAbsent || userName != null) {
      map['user_name'] = Variable<String>(userName);
    }
    if (!nullToAbsent || lastPulledAtUtc != null) {
      map['last_pulled_at_utc'] = Variable<DateTime>(lastPulledAtUtc);
    }
    if (!nullToAbsent || lastSyncedAtUtc != null) {
      map['last_synced_at_utc'] = Variable<DateTime>(lastSyncedAtUtc);
    }
    map['suppress_triggers'] = Variable<int>(suppressTriggers);
    return map;
  }

  SyncMetaTableCompanion toCompanion(bool nullToAbsent) {
    return SyncMetaTableCompanion(
      id: Value(id),
      baseUrl: Value(baseUrl),
      accessToken: accessToken == null && nullToAbsent
          ? const Value.absent()
          : Value(accessToken),
      refreshToken: refreshToken == null && nullToAbsent
          ? const Value.absent()
          : Value(refreshToken),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      userEmail: userEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(userEmail),
      userName: userName == null && nullToAbsent
          ? const Value.absent()
          : Value(userName),
      lastPulledAtUtc: lastPulledAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPulledAtUtc),
      lastSyncedAtUtc: lastSyncedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAtUtc),
      suppressTriggers: Value(suppressTriggers),
    );
  }

  factory SyncMetaTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetaTableData(
      id: serializer.fromJson<String>(json['id']),
      baseUrl: serializer.fromJson<String>(json['baseUrl']),
      accessToken: serializer.fromJson<String?>(json['accessToken']),
      refreshToken: serializer.fromJson<String?>(json['refreshToken']),
      userId: serializer.fromJson<String?>(json['userId']),
      userEmail: serializer.fromJson<String?>(json['userEmail']),
      userName: serializer.fromJson<String?>(json['userName']),
      lastPulledAtUtc: serializer.fromJson<DateTime?>(json['lastPulledAtUtc']),
      lastSyncedAtUtc: serializer.fromJson<DateTime?>(json['lastSyncedAtUtc']),
      suppressTriggers: serializer.fromJson<int>(json['suppressTriggers']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'baseUrl': serializer.toJson<String>(baseUrl),
      'accessToken': serializer.toJson<String?>(accessToken),
      'refreshToken': serializer.toJson<String?>(refreshToken),
      'userId': serializer.toJson<String?>(userId),
      'userEmail': serializer.toJson<String?>(userEmail),
      'userName': serializer.toJson<String?>(userName),
      'lastPulledAtUtc': serializer.toJson<DateTime?>(lastPulledAtUtc),
      'lastSyncedAtUtc': serializer.toJson<DateTime?>(lastSyncedAtUtc),
      'suppressTriggers': serializer.toJson<int>(suppressTriggers),
    };
  }

  SyncMetaTableData copyWith(
          {String? id,
          String? baseUrl,
          Value<String?> accessToken = const Value.absent(),
          Value<String?> refreshToken = const Value.absent(),
          Value<String?> userId = const Value.absent(),
          Value<String?> userEmail = const Value.absent(),
          Value<String?> userName = const Value.absent(),
          Value<DateTime?> lastPulledAtUtc = const Value.absent(),
          Value<DateTime?> lastSyncedAtUtc = const Value.absent(),
          int? suppressTriggers}) =>
      SyncMetaTableData(
        id: id ?? this.id,
        baseUrl: baseUrl ?? this.baseUrl,
        accessToken: accessToken.present ? accessToken.value : this.accessToken,
        refreshToken:
            refreshToken.present ? refreshToken.value : this.refreshToken,
        userId: userId.present ? userId.value : this.userId,
        userEmail: userEmail.present ? userEmail.value : this.userEmail,
        userName: userName.present ? userName.value : this.userName,
        lastPulledAtUtc: lastPulledAtUtc.present
            ? lastPulledAtUtc.value
            : this.lastPulledAtUtc,
        lastSyncedAtUtc: lastSyncedAtUtc.present
            ? lastSyncedAtUtc.value
            : this.lastSyncedAtUtc,
        suppressTriggers: suppressTriggers ?? this.suppressTriggers,
      );
  SyncMetaTableData copyWithCompanion(SyncMetaTableCompanion data) {
    return SyncMetaTableData(
      id: data.id.present ? data.id.value : this.id,
      baseUrl: data.baseUrl.present ? data.baseUrl.value : this.baseUrl,
      accessToken:
          data.accessToken.present ? data.accessToken.value : this.accessToken,
      refreshToken: data.refreshToken.present
          ? data.refreshToken.value
          : this.refreshToken,
      userId: data.userId.present ? data.userId.value : this.userId,
      userEmail: data.userEmail.present ? data.userEmail.value : this.userEmail,
      userName: data.userName.present ? data.userName.value : this.userName,
      lastPulledAtUtc: data.lastPulledAtUtc.present
          ? data.lastPulledAtUtc.value
          : this.lastPulledAtUtc,
      lastSyncedAtUtc: data.lastSyncedAtUtc.present
          ? data.lastSyncedAtUtc.value
          : this.lastSyncedAtUtc,
      suppressTriggers: data.suppressTriggers.present
          ? data.suppressTriggers.value
          : this.suppressTriggers,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaTableData(')
          ..write('id: $id, ')
          ..write('baseUrl: $baseUrl, ')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken, ')
          ..write('userId: $userId, ')
          ..write('userEmail: $userEmail, ')
          ..write('userName: $userName, ')
          ..write('lastPulledAtUtc: $lastPulledAtUtc, ')
          ..write('lastSyncedAtUtc: $lastSyncedAtUtc, ')
          ..write('suppressTriggers: $suppressTriggers')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      baseUrl,
      accessToken,
      refreshToken,
      userId,
      userEmail,
      userName,
      lastPulledAtUtc,
      lastSyncedAtUtc,
      suppressTriggers);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetaTableData &&
          other.id == this.id &&
          other.baseUrl == this.baseUrl &&
          other.accessToken == this.accessToken &&
          other.refreshToken == this.refreshToken &&
          other.userId == this.userId &&
          other.userEmail == this.userEmail &&
          other.userName == this.userName &&
          other.lastPulledAtUtc == this.lastPulledAtUtc &&
          other.lastSyncedAtUtc == this.lastSyncedAtUtc &&
          other.suppressTriggers == this.suppressTriggers);
}

class SyncMetaTableCompanion extends UpdateCompanion<SyncMetaTableData> {
  final Value<String> id;
  final Value<String> baseUrl;
  final Value<String?> accessToken;
  final Value<String?> refreshToken;
  final Value<String?> userId;
  final Value<String?> userEmail;
  final Value<String?> userName;
  final Value<DateTime?> lastPulledAtUtc;
  final Value<DateTime?> lastSyncedAtUtc;
  final Value<int> suppressTriggers;
  final Value<int> rowid;
  const SyncMetaTableCompanion({
    this.id = const Value.absent(),
    this.baseUrl = const Value.absent(),
    this.accessToken = const Value.absent(),
    this.refreshToken = const Value.absent(),
    this.userId = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.userName = const Value.absent(),
    this.lastPulledAtUtc = const Value.absent(),
    this.lastSyncedAtUtc = const Value.absent(),
    this.suppressTriggers = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetaTableCompanion.insert({
    required String id,
    this.baseUrl = const Value.absent(),
    this.accessToken = const Value.absent(),
    this.refreshToken = const Value.absent(),
    this.userId = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.userName = const Value.absent(),
    this.lastPulledAtUtc = const Value.absent(),
    this.lastSyncedAtUtc = const Value.absent(),
    this.suppressTriggers = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<SyncMetaTableData> custom({
    Expression<String>? id,
    Expression<String>? baseUrl,
    Expression<String>? accessToken,
    Expression<String>? refreshToken,
    Expression<String>? userId,
    Expression<String>? userEmail,
    Expression<String>? userName,
    Expression<DateTime>? lastPulledAtUtc,
    Expression<DateTime>? lastSyncedAtUtc,
    Expression<int>? suppressTriggers,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (baseUrl != null) 'base_url': baseUrl,
      if (accessToken != null) 'access_token': accessToken,
      if (refreshToken != null) 'refresh_token': refreshToken,
      if (userId != null) 'user_id': userId,
      if (userEmail != null) 'user_email': userEmail,
      if (userName != null) 'user_name': userName,
      if (lastPulledAtUtc != null) 'last_pulled_at_utc': lastPulledAtUtc,
      if (lastSyncedAtUtc != null) 'last_synced_at_utc': lastSyncedAtUtc,
      if (suppressTriggers != null) 'suppress_triggers': suppressTriggers,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetaTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? baseUrl,
      Value<String?>? accessToken,
      Value<String?>? refreshToken,
      Value<String?>? userId,
      Value<String?>? userEmail,
      Value<String?>? userName,
      Value<DateTime?>? lastPulledAtUtc,
      Value<DateTime?>? lastSyncedAtUtc,
      Value<int>? suppressTriggers,
      Value<int>? rowid}) {
    return SyncMetaTableCompanion(
      id: id ?? this.id,
      baseUrl: baseUrl ?? this.baseUrl,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      userId: userId ?? this.userId,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      lastPulledAtUtc: lastPulledAtUtc ?? this.lastPulledAtUtc,
      lastSyncedAtUtc: lastSyncedAtUtc ?? this.lastSyncedAtUtc,
      suppressTriggers: suppressTriggers ?? this.suppressTriggers,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (baseUrl.present) {
      map['base_url'] = Variable<String>(baseUrl.value);
    }
    if (accessToken.present) {
      map['access_token'] = Variable<String>(accessToken.value);
    }
    if (refreshToken.present) {
      map['refresh_token'] = Variable<String>(refreshToken.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (userEmail.present) {
      map['user_email'] = Variable<String>(userEmail.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (lastPulledAtUtc.present) {
      map['last_pulled_at_utc'] = Variable<DateTime>(lastPulledAtUtc.value);
    }
    if (lastSyncedAtUtc.present) {
      map['last_synced_at_utc'] = Variable<DateTime>(lastSyncedAtUtc.value);
    }
    if (suppressTriggers.present) {
      map['suppress_triggers'] = Variable<int>(suppressTriggers.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaTableCompanion(')
          ..write('id: $id, ')
          ..write('baseUrl: $baseUrl, ')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken, ')
          ..write('userId: $userId, ')
          ..write('userEmail: $userEmail, ')
          ..write('userName: $userName, ')
          ..write('lastPulledAtUtc: $lastPulledAtUtc, ')
          ..write('lastSyncedAtUtc: $lastSyncedAtUtc, ')
          ..write('suppressTriggers: $suppressTriggers, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTableTable extends SyncOutboxTable
    with TableInfo<$SyncOutboxTableTable, SyncOutboxTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tableNameColMeta =
      const VerificationMeta('tableNameCol');
  @override
  late final GeneratedColumn<String> tableNameCol = GeneratedColumn<String>(
      'table_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
      'row_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _enqueuedAtUtcMeta =
      const VerificationMeta('enqueuedAtUtc');
  @override
  late final GeneratedColumn<DateTime> enqueuedAtUtc =
      GeneratedColumn<DateTime>('enqueued_at_utc', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [tableNameCol, rowId, enqueuedAtUtc];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(
      Insertable<SyncOutboxTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('table_name')) {
      context.handle(
          _tableNameColMeta,
          tableNameCol.isAcceptableOrUnknown(
              data['table_name']!, _tableNameColMeta));
    } else if (isInserting) {
      context.missing(_tableNameColMeta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
          _rowIdMeta, rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta));
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('enqueued_at_utc')) {
      context.handle(
          _enqueuedAtUtcMeta,
          enqueuedAtUtc.isAcceptableOrUnknown(
              data['enqueued_at_utc']!, _enqueuedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_enqueuedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tableNameCol, rowId};
  @override
  SyncOutboxTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxTableData(
      tableNameCol: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}table_name'])!,
      rowId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}row_id'])!,
      enqueuedAtUtc: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}enqueued_at_utc'])!,
    );
  }

  @override
  $SyncOutboxTableTable createAlias(String alias) {
    return $SyncOutboxTableTable(attachedDatabase, alias);
  }
}

class SyncOutboxTableData extends DataClass
    implements Insertable<SyncOutboxTableData> {
  final String tableNameCol;
  final String rowId;
  final DateTime enqueuedAtUtc;
  const SyncOutboxTableData(
      {required this.tableNameCol,
      required this.rowId,
      required this.enqueuedAtUtc});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['table_name'] = Variable<String>(tableNameCol);
    map['row_id'] = Variable<String>(rowId);
    map['enqueued_at_utc'] = Variable<DateTime>(enqueuedAtUtc);
    return map;
  }

  SyncOutboxTableCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxTableCompanion(
      tableNameCol: Value(tableNameCol),
      rowId: Value(rowId),
      enqueuedAtUtc: Value(enqueuedAtUtc),
    );
  }

  factory SyncOutboxTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxTableData(
      tableNameCol: serializer.fromJson<String>(json['tableNameCol']),
      rowId: serializer.fromJson<String>(json['rowId']),
      enqueuedAtUtc: serializer.fromJson<DateTime>(json['enqueuedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tableNameCol': serializer.toJson<String>(tableNameCol),
      'rowId': serializer.toJson<String>(rowId),
      'enqueuedAtUtc': serializer.toJson<DateTime>(enqueuedAtUtc),
    };
  }

  SyncOutboxTableData copyWith(
          {String? tableNameCol, String? rowId, DateTime? enqueuedAtUtc}) =>
      SyncOutboxTableData(
        tableNameCol: tableNameCol ?? this.tableNameCol,
        rowId: rowId ?? this.rowId,
        enqueuedAtUtc: enqueuedAtUtc ?? this.enqueuedAtUtc,
      );
  SyncOutboxTableData copyWithCompanion(SyncOutboxTableCompanion data) {
    return SyncOutboxTableData(
      tableNameCol: data.tableNameCol.present
          ? data.tableNameCol.value
          : this.tableNameCol,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      enqueuedAtUtc: data.enqueuedAtUtc.present
          ? data.enqueuedAtUtc.value
          : this.enqueuedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableData(')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('enqueuedAtUtc: $enqueuedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tableNameCol, rowId, enqueuedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxTableData &&
          other.tableNameCol == this.tableNameCol &&
          other.rowId == this.rowId &&
          other.enqueuedAtUtc == this.enqueuedAtUtc);
}

class SyncOutboxTableCompanion extends UpdateCompanion<SyncOutboxTableData> {
  final Value<String> tableNameCol;
  final Value<String> rowId;
  final Value<DateTime> enqueuedAtUtc;
  final Value<int> rowid;
  const SyncOutboxTableCompanion({
    this.tableNameCol = const Value.absent(),
    this.rowId = const Value.absent(),
    this.enqueuedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOutboxTableCompanion.insert({
    required String tableNameCol,
    required String rowId,
    required DateTime enqueuedAtUtc,
    this.rowid = const Value.absent(),
  })  : tableNameCol = Value(tableNameCol),
        rowId = Value(rowId),
        enqueuedAtUtc = Value(enqueuedAtUtc);
  static Insertable<SyncOutboxTableData> custom({
    Expression<String>? tableNameCol,
    Expression<String>? rowId,
    Expression<DateTime>? enqueuedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tableNameCol != null) 'table_name': tableNameCol,
      if (rowId != null) 'row_id': rowId,
      if (enqueuedAtUtc != null) 'enqueued_at_utc': enqueuedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOutboxTableCompanion copyWith(
      {Value<String>? tableNameCol,
      Value<String>? rowId,
      Value<DateTime>? enqueuedAtUtc,
      Value<int>? rowid}) {
    return SyncOutboxTableCompanion(
      tableNameCol: tableNameCol ?? this.tableNameCol,
      rowId: rowId ?? this.rowId,
      enqueuedAtUtc: enqueuedAtUtc ?? this.enqueuedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tableNameCol.present) {
      map['table_name'] = Variable<String>(tableNameCol.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (enqueuedAtUtc.present) {
      map['enqueued_at_utc'] = Variable<DateTime>(enqueuedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableCompanion(')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('enqueuedAtUtc: $enqueuedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $TransportMethodsTable transportMethods =
      $TransportMethodsTable(this);
  late final $TransportLocationsTable transportLocations =
      $TransportLocationsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $PeopleTable people = $PeopleTable(this);
  late final $DebtEntriesTable debtEntries = $DebtEntriesTable(this);
  late final $SubscriptionsTable subscriptions = $SubscriptionsTable(this);
  late final $SubscriptionMembersTable subscriptionMembers =
      $SubscriptionMembersTable(this);
  late final $SubscriptionPriceHistoryTable subscriptionPriceHistory =
      $SubscriptionPriceHistoryTable(this);
  late final $SubscriptionCyclesTable subscriptionCycles =
      $SubscriptionCyclesTable(this);
  late final $SubscriptionCycleMembersTable subscriptionCycleMembers =
      $SubscriptionCycleMembersTable(this);
  late final $AppSettingsTableTable appSettingsTable =
      $AppSettingsTableTable(this);
  late final $SyncMetaTableTable syncMetaTable = $SyncMetaTableTable(this);
  late final $SyncOutboxTableTable syncOutboxTable =
      $SyncOutboxTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        accounts,
        categories,
        transportMethods,
        transportLocations,
        transactions,
        people,
        debtEntries,
        subscriptions,
        subscriptionMembers,
        subscriptionPriceHistory,
        subscriptionCycles,
        subscriptionCycleMembers,
        appSettingsTable,
        syncMetaTable,
        syncOutboxTable
      ];
}

typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  required String type,
  Value<int> initialBalancePaisa,
  Value<String> icon,
  Value<int> colorHex,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<String> type,
  Value<int> initialBalancePaisa,
  Value<String> icon,
  Value<int> colorHex,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get initialBalancePaisa => $composableBuilder(
      column: $table.initialBalancePaisa,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get initialBalancePaisa => $composableBuilder(
      column: $table.initialBalancePaisa,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get initialBalancePaisa => $composableBuilder(
      column: $table.initialBalancePaisa, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);
}

class $$AccountsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AccountsTable,
    Account,
    $$AccountsTableFilterComposer,
    $$AccountsTableOrderingComposer,
    $$AccountsTableAnnotationComposer,
    $$AccountsTableCreateCompanionBuilder,
    $$AccountsTableUpdateCompanionBuilder,
    (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
    Account,
    PrefetchHooks Function()> {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> initialBalancePaisa = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            type: type,
            initialBalancePaisa: initialBalancePaisa,
            icon: icon,
            colorHex: colorHex,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            required String type,
            Value<int> initialBalancePaisa = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            type: type,
            initialBalancePaisa: initialBalancePaisa,
            icon: icon,
            colorHex: colorHex,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AccountsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AccountsTable,
    Account,
    $$AccountsTableFilterComposer,
    $$AccountsTableOrderingComposer,
    $$AccountsTableAnnotationComposer,
    $$AccountsTableCreateCompanionBuilder,
    $$AccountsTableUpdateCompanionBuilder,
    (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
    Account,
    PrefetchHooks Function()>;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  required String type,
  Value<String> icon,
  Value<int> colorHex,
  Value<int> sortOrder,
  Value<bool> isSystem,
  Value<String?> systemKey,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<String> type,
  Value<String> icon,
  Value<int> colorHex,
  Value<int> sortOrder,
  Value<bool> isSystem,
  Value<String?> systemKey,
  Value<bool> isArchived,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSystem => $composableBuilder(
      column: $table.isSystem, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get systemKey => $composableBuilder(
      column: $table.systemKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSystem => $composableBuilder(
      column: $table.isSystem, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get systemKey => $composableBuilder(
      column: $table.systemKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<String> get systemKey =>
      $composableBuilder(column: $table.systemKey, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isSystem = const Value.absent(),
            Value<String?> systemKey = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            type: type,
            icon: icon,
            colorHex: colorHex,
            sortOrder: sortOrder,
            isSystem: isSystem,
            systemKey: systemKey,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            required String type,
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isSystem = const Value.absent(),
            Value<String?> systemKey = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            type: type,
            icon: icon,
            colorHex: colorHex,
            sortOrder: sortOrder,
            isSystem: isSystem,
            systemKey: systemKey,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()>;
typedef $$TransportMethodsTableCreateCompanionBuilder
    = TransportMethodsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  Value<String> icon,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$TransportMethodsTableUpdateCompanionBuilder
    = TransportMethodsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<String> icon,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});

class $$TransportMethodsTableFilterComposer
    extends Composer<_$AppDatabase, $TransportMethodsTable> {
  $$TransportMethodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));
}

class $$TransportMethodsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransportMethodsTable> {
  $$TransportMethodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$TransportMethodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransportMethodsTable> {
  $$TransportMethodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);
}

class $$TransportMethodsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransportMethodsTable,
    TransportMethod,
    $$TransportMethodsTableFilterComposer,
    $$TransportMethodsTableOrderingComposer,
    $$TransportMethodsTableAnnotationComposer,
    $$TransportMethodsTableCreateCompanionBuilder,
    $$TransportMethodsTableUpdateCompanionBuilder,
    (
      TransportMethod,
      BaseReferences<_$AppDatabase, $TransportMethodsTable, TransportMethod>
    ),
    TransportMethod,
    PrefetchHooks Function()> {
  $$TransportMethodsTableTableManager(
      _$AppDatabase db, $TransportMethodsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransportMethodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransportMethodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransportMethodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransportMethodsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            icon: icon,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            Value<String> icon = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransportMethodsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            icon: icon,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransportMethodsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransportMethodsTable,
    TransportMethod,
    $$TransportMethodsTableFilterComposer,
    $$TransportMethodsTableOrderingComposer,
    $$TransportMethodsTableAnnotationComposer,
    $$TransportMethodsTableCreateCompanionBuilder,
    $$TransportMethodsTableUpdateCompanionBuilder,
    (
      TransportMethod,
      BaseReferences<_$AppDatabase, $TransportMethodsTable, TransportMethod>
    ),
    TransportMethod,
    PrefetchHooks Function()>;
typedef $$TransportLocationsTableCreateCompanionBuilder
    = TransportLocationsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$TransportLocationsTableUpdateCompanionBuilder
    = TransportLocationsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<int> sortOrder,
  Value<bool> isArchived,
  Value<int> rowid,
});

class $$TransportLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $TransportLocationsTable> {
  $$TransportLocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));
}

class $$TransportLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransportLocationsTable> {
  $$TransportLocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$TransportLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransportLocationsTable> {
  $$TransportLocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);
}

class $$TransportLocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransportLocationsTable,
    TransportLocation,
    $$TransportLocationsTableFilterComposer,
    $$TransportLocationsTableOrderingComposer,
    $$TransportLocationsTableAnnotationComposer,
    $$TransportLocationsTableCreateCompanionBuilder,
    $$TransportLocationsTableUpdateCompanionBuilder,
    (
      TransportLocation,
      BaseReferences<_$AppDatabase, $TransportLocationsTable, TransportLocation>
    ),
    TransportLocation,
    PrefetchHooks Function()> {
  $$TransportLocationsTableTableManager(
      _$AppDatabase db, $TransportLocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransportLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransportLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransportLocationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransportLocationsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            Value<int> sortOrder = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransportLocationsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            sortOrder: sortOrder,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransportLocationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransportLocationsTable,
    TransportLocation,
    $$TransportLocationsTableFilterComposer,
    $$TransportLocationsTableOrderingComposer,
    $$TransportLocationsTableAnnotationComposer,
    $$TransportLocationsTableCreateCompanionBuilder,
    $$TransportLocationsTableUpdateCompanionBuilder,
    (
      TransportLocation,
      BaseReferences<_$AppDatabase, $TransportLocationsTable, TransportLocation>
    ),
    TransportLocation,
    PrefetchHooks Function()>;
typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion
    Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String type,
  required int amountPaisa,
  Value<int> feePaisa,
  required String accountId,
  Value<String?> toAccountId,
  Value<String?> categoryId,
  Value<String> description,
  required DateTime dateTimeUtc,
  Value<bool> isAdjustment,
  Value<String?> relatedTransactionId,
  Value<String?> subscriptionCycleId,
  Value<String?> transportFromLocationId,
  Value<String?> transportToLocationId,
  Value<String?> transportMethodId,
  Value<int> rowid,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> type,
  Value<int> amountPaisa,
  Value<int> feePaisa,
  Value<String> accountId,
  Value<String?> toAccountId,
  Value<String?> categoryId,
  Value<String> description,
  Value<DateTime> dateTimeUtc,
  Value<bool> isAdjustment,
  Value<String?> relatedTransactionId,
  Value<String?> subscriptionCycleId,
  Value<String?> transportFromLocationId,
  Value<String?> transportToLocationId,
  Value<String?> transportMethodId,
  Value<int> rowid,
});

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get feePaisa => $composableBuilder(
      column: $table.feePaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toAccountId => $composableBuilder(
      column: $table.toAccountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAdjustment => $composableBuilder(
      column: $table.isAdjustment, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get relatedTransactionId => $composableBuilder(
      column: $table.relatedTransactionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subscriptionCycleId => $composableBuilder(
      column: $table.subscriptionCycleId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transportFromLocationId => $composableBuilder(
      column: $table.transportFromLocationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transportToLocationId => $composableBuilder(
      column: $table.transportToLocationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transportMethodId => $composableBuilder(
      column: $table.transportMethodId,
      builder: (column) => ColumnFilters(column));
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get feePaisa => $composableBuilder(
      column: $table.feePaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toAccountId => $composableBuilder(
      column: $table.toAccountId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAdjustment => $composableBuilder(
      column: $table.isAdjustment,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get relatedTransactionId => $composableBuilder(
      column: $table.relatedTransactionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subscriptionCycleId => $composableBuilder(
      column: $table.subscriptionCycleId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transportFromLocationId => $composableBuilder(
      column: $table.transportFromLocationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transportToLocationId => $composableBuilder(
      column: $table.transportToLocationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transportMethodId => $composableBuilder(
      column: $table.transportMethodId,
      builder: (column) => ColumnOrderings(column));
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => column);

  GeneratedColumn<int> get feePaisa =>
      $composableBuilder(column: $table.feePaisa, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get toAccountId => $composableBuilder(
      column: $table.toAccountId, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => column);

  GeneratedColumn<bool> get isAdjustment => $composableBuilder(
      column: $table.isAdjustment, builder: (column) => column);

  GeneratedColumn<String> get relatedTransactionId => $composableBuilder(
      column: $table.relatedTransactionId, builder: (column) => column);

  GeneratedColumn<String> get subscriptionCycleId => $composableBuilder(
      column: $table.subscriptionCycleId, builder: (column) => column);

  GeneratedColumn<String> get transportFromLocationId => $composableBuilder(
      column: $table.transportFromLocationId, builder: (column) => column);

  GeneratedColumn<String> get transportToLocationId => $composableBuilder(
      column: $table.transportToLocationId, builder: (column) => column);

  GeneratedColumn<String> get transportMethodId => $composableBuilder(
      column: $table.transportMethodId, builder: (column) => column);
}

class $$TransactionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()> {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> amountPaisa = const Value.absent(),
            Value<int> feePaisa = const Value.absent(),
            Value<String> accountId = const Value.absent(),
            Value<String?> toAccountId = const Value.absent(),
            Value<String?> categoryId = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<DateTime> dateTimeUtc = const Value.absent(),
            Value<bool> isAdjustment = const Value.absent(),
            Value<String?> relatedTransactionId = const Value.absent(),
            Value<String?> subscriptionCycleId = const Value.absent(),
            Value<String?> transportFromLocationId = const Value.absent(),
            Value<String?> transportToLocationId = const Value.absent(),
            Value<String?> transportMethodId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransactionsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            type: type,
            amountPaisa: amountPaisa,
            feePaisa: feePaisa,
            accountId: accountId,
            toAccountId: toAccountId,
            categoryId: categoryId,
            description: description,
            dateTimeUtc: dateTimeUtc,
            isAdjustment: isAdjustment,
            relatedTransactionId: relatedTransactionId,
            subscriptionCycleId: subscriptionCycleId,
            transportFromLocationId: transportFromLocationId,
            transportToLocationId: transportToLocationId,
            transportMethodId: transportMethodId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String type,
            required int amountPaisa,
            Value<int> feePaisa = const Value.absent(),
            required String accountId,
            Value<String?> toAccountId = const Value.absent(),
            Value<String?> categoryId = const Value.absent(),
            Value<String> description = const Value.absent(),
            required DateTime dateTimeUtc,
            Value<bool> isAdjustment = const Value.absent(),
            Value<String?> relatedTransactionId = const Value.absent(),
            Value<String?> subscriptionCycleId = const Value.absent(),
            Value<String?> transportFromLocationId = const Value.absent(),
            Value<String?> transportToLocationId = const Value.absent(),
            Value<String?> transportMethodId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransactionsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            type: type,
            amountPaisa: amountPaisa,
            feePaisa: feePaisa,
            accountId: accountId,
            toAccountId: toAccountId,
            categoryId: categoryId,
            description: description,
            dateTimeUtc: dateTimeUtc,
            isAdjustment: isAdjustment,
            relatedTransactionId: relatedTransactionId,
            subscriptionCycleId: subscriptionCycleId,
            transportFromLocationId: transportFromLocationId,
            transportToLocationId: transportToLocationId,
            transportMethodId: transportMethodId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransactionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()>;
typedef $$PeopleTableCreateCompanionBuilder = PeopleCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  Value<String?> phone,
  Value<String?> note,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$PeopleTableUpdateCompanionBuilder = PeopleCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<String?> phone,
  Value<String?> note,
  Value<bool> isArchived,
  Value<int> rowid,
});

class $$PeopleTableFilterComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));
}

class $$PeopleTableOrderingComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$PeopleTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);
}

class $$PeopleTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PeopleTable,
    PeopleData,
    $$PeopleTableFilterComposer,
    $$PeopleTableOrderingComposer,
    $$PeopleTableAnnotationComposer,
    $$PeopleTableCreateCompanionBuilder,
    $$PeopleTableUpdateCompanionBuilder,
    (PeopleData, BaseReferences<_$AppDatabase, $PeopleTable, PeopleData>),
    PeopleData,
    PrefetchHooks Function()> {
  $$PeopleTableTableManager(_$AppDatabase db, $PeopleTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeopleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeopleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeopleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PeopleCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            phone: phone,
            note: note,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            Value<String?> phone = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PeopleCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            phone: phone,
            note: note,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PeopleTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PeopleTable,
    PeopleData,
    $$PeopleTableFilterComposer,
    $$PeopleTableOrderingComposer,
    $$PeopleTableAnnotationComposer,
    $$PeopleTableCreateCompanionBuilder,
    $$PeopleTableUpdateCompanionBuilder,
    (PeopleData, BaseReferences<_$AppDatabase, $PeopleTable, PeopleData>),
    PeopleData,
    PrefetchHooks Function()>;
typedef $$DebtEntriesTableCreateCompanionBuilder = DebtEntriesCompanion
    Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String personId,
  required String accountId,
  required String type,
  required int amountPaisa,
  required DateTime dateTimeUtc,
  Value<DateTime?> dueDateUtc,
  Value<bool> reminderEnabled,
  Value<bool> affectsBalance,
  Value<String?> note,
  Value<int> rowid,
});
typedef $$DebtEntriesTableUpdateCompanionBuilder = DebtEntriesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> personId,
  Value<String> accountId,
  Value<String> type,
  Value<int> amountPaisa,
  Value<DateTime> dateTimeUtc,
  Value<DateTime?> dueDateUtc,
  Value<bool> reminderEnabled,
  Value<bool> affectsBalance,
  Value<String?> note,
  Value<int> rowid,
});

class $$DebtEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DebtEntriesTable> {
  $$DebtEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get affectsBalance => $composableBuilder(
      column: $table.affectsBalance,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));
}

class $$DebtEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DebtEntriesTable> {
  $$DebtEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get affectsBalance => $composableBuilder(
      column: $table.affectsBalance,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));
}

class $$DebtEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DebtEntriesTable> {
  $$DebtEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => column);

  GeneratedColumn<DateTime> get dateTimeUtc => $composableBuilder(
      column: $table.dateTimeUtc, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => column);

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled, builder: (column) => column);

  GeneratedColumn<bool> get affectsBalance => $composableBuilder(
      column: $table.affectsBalance, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$DebtEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DebtEntriesTable,
    DebtEntry,
    $$DebtEntriesTableFilterComposer,
    $$DebtEntriesTableOrderingComposer,
    $$DebtEntriesTableAnnotationComposer,
    $$DebtEntriesTableCreateCompanionBuilder,
    $$DebtEntriesTableUpdateCompanionBuilder,
    (DebtEntry, BaseReferences<_$AppDatabase, $DebtEntriesTable, DebtEntry>),
    DebtEntry,
    PrefetchHooks Function()> {
  $$DebtEntriesTableTableManager(_$AppDatabase db, $DebtEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DebtEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DebtEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DebtEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> personId = const Value.absent(),
            Value<String> accountId = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> amountPaisa = const Value.absent(),
            Value<DateTime> dateTimeUtc = const Value.absent(),
            Value<DateTime?> dueDateUtc = const Value.absent(),
            Value<bool> reminderEnabled = const Value.absent(),
            Value<bool> affectsBalance = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DebtEntriesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            personId: personId,
            accountId: accountId,
            type: type,
            amountPaisa: amountPaisa,
            dateTimeUtc: dateTimeUtc,
            dueDateUtc: dueDateUtc,
            reminderEnabled: reminderEnabled,
            affectsBalance: affectsBalance,
            note: note,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String personId,
            required String accountId,
            required String type,
            required int amountPaisa,
            required DateTime dateTimeUtc,
            Value<DateTime?> dueDateUtc = const Value.absent(),
            Value<bool> reminderEnabled = const Value.absent(),
            Value<bool> affectsBalance = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DebtEntriesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            personId: personId,
            accountId: accountId,
            type: type,
            amountPaisa: amountPaisa,
            dateTimeUtc: dateTimeUtc,
            dueDateUtc: dueDateUtc,
            reminderEnabled: reminderEnabled,
            affectsBalance: affectsBalance,
            note: note,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DebtEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DebtEntriesTable,
    DebtEntry,
    $$DebtEntriesTableFilterComposer,
    $$DebtEntriesTableOrderingComposer,
    $$DebtEntriesTableAnnotationComposer,
    $$DebtEntriesTableCreateCompanionBuilder,
    $$DebtEntriesTableUpdateCompanionBuilder,
    (DebtEntry, BaseReferences<_$AppDatabase, $DebtEntriesTable, DebtEntry>),
    DebtEntry,
    PrefetchHooks Function()>;
typedef $$SubscriptionsTableCreateCompanionBuilder = SubscriptionsCompanion
    Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  Value<String> icon,
  Value<int> colorHex,
  required int totalAmountPaisa,
  required int startYear,
  required int startMonth,
  required int billingDay,
  required String ownerType,
  Value<String?> ownerPersonId,
  Value<String?> defaultAccountId,
  Value<String> status,
  Value<DateTime?> endDateUtc,
  Value<String?> note,
  Value<int> reminderDaysBefore,
  Value<bool> reminderEnabled,
  Value<int> rowid,
});
typedef $$SubscriptionsTableUpdateCompanionBuilder = SubscriptionsCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<String> icon,
  Value<int> colorHex,
  Value<int> totalAmountPaisa,
  Value<int> startYear,
  Value<int> startMonth,
  Value<int> billingDay,
  Value<String> ownerType,
  Value<String?> ownerPersonId,
  Value<String?> defaultAccountId,
  Value<String> status,
  Value<DateTime?> endDateUtc,
  Value<String?> note,
  Value<int> reminderDaysBefore,
  Value<bool> reminderEnabled,
  Value<int> rowid,
});

class $$SubscriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startYear => $composableBuilder(
      column: $table.startYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startMonth => $composableBuilder(
      column: $table.startMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get billingDay => $composableBuilder(
      column: $table.billingDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerType => $composableBuilder(
      column: $table.ownerType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerPersonId => $composableBuilder(
      column: $table.ownerPersonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defaultAccountId => $composableBuilder(
      column: $table.defaultAccountId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDateUtc => $composableBuilder(
      column: $table.endDateUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reminderDaysBefore => $composableBuilder(
      column: $table.reminderDaysBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled,
      builder: (column) => ColumnFilters(column));
}

class $$SubscriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startYear => $composableBuilder(
      column: $table.startYear, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startMonth => $composableBuilder(
      column: $table.startMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get billingDay => $composableBuilder(
      column: $table.billingDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerType => $composableBuilder(
      column: $table.ownerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerPersonId => $composableBuilder(
      column: $table.ownerPersonId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defaultAccountId => $composableBuilder(
      column: $table.defaultAccountId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDateUtc => $composableBuilder(
      column: $table.endDateUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reminderDaysBefore => $composableBuilder(
      column: $table.reminderDaysBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled,
      builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa, builder: (column) => column);

  GeneratedColumn<int> get startYear =>
      $composableBuilder(column: $table.startYear, builder: (column) => column);

  GeneratedColumn<int> get startMonth => $composableBuilder(
      column: $table.startMonth, builder: (column) => column);

  GeneratedColumn<int> get billingDay => $composableBuilder(
      column: $table.billingDay, builder: (column) => column);

  GeneratedColumn<String> get ownerType =>
      $composableBuilder(column: $table.ownerType, builder: (column) => column);

  GeneratedColumn<String> get ownerPersonId => $composableBuilder(
      column: $table.ownerPersonId, builder: (column) => column);

  GeneratedColumn<String> get defaultAccountId => $composableBuilder(
      column: $table.defaultAccountId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get endDateUtc => $composableBuilder(
      column: $table.endDateUtc, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get reminderDaysBefore => $composableBuilder(
      column: $table.reminderDaysBefore, builder: (column) => column);

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
      column: $table.reminderEnabled, builder: (column) => column);
}

class $$SubscriptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionsTable,
    Subscription,
    $$SubscriptionsTableFilterComposer,
    $$SubscriptionsTableOrderingComposer,
    $$SubscriptionsTableAnnotationComposer,
    $$SubscriptionsTableCreateCompanionBuilder,
    $$SubscriptionsTableUpdateCompanionBuilder,
    (
      Subscription,
      BaseReferences<_$AppDatabase, $SubscriptionsTable, Subscription>
    ),
    Subscription,
    PrefetchHooks Function()> {
  $$SubscriptionsTableTableManager(_$AppDatabase db, $SubscriptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            Value<int> totalAmountPaisa = const Value.absent(),
            Value<int> startYear = const Value.absent(),
            Value<int> startMonth = const Value.absent(),
            Value<int> billingDay = const Value.absent(),
            Value<String> ownerType = const Value.absent(),
            Value<String?> ownerPersonId = const Value.absent(),
            Value<String?> defaultAccountId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> endDateUtc = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> reminderDaysBefore = const Value.absent(),
            Value<bool> reminderEnabled = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            icon: icon,
            colorHex: colorHex,
            totalAmountPaisa: totalAmountPaisa,
            startYear: startYear,
            startMonth: startMonth,
            billingDay: billingDay,
            ownerType: ownerType,
            ownerPersonId: ownerPersonId,
            defaultAccountId: defaultAccountId,
            status: status,
            endDateUtc: endDateUtc,
            note: note,
            reminderDaysBefore: reminderDaysBefore,
            reminderEnabled: reminderEnabled,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String name,
            Value<String> icon = const Value.absent(),
            Value<int> colorHex = const Value.absent(),
            required int totalAmountPaisa,
            required int startYear,
            required int startMonth,
            required int billingDay,
            required String ownerType,
            Value<String?> ownerPersonId = const Value.absent(),
            Value<String?> defaultAccountId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> endDateUtc = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> reminderDaysBefore = const Value.absent(),
            Value<bool> reminderEnabled = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            name: name,
            icon: icon,
            colorHex: colorHex,
            totalAmountPaisa: totalAmountPaisa,
            startYear: startYear,
            startMonth: startMonth,
            billingDay: billingDay,
            ownerType: ownerType,
            ownerPersonId: ownerPersonId,
            defaultAccountId: defaultAccountId,
            status: status,
            endDateUtc: endDateUtc,
            note: note,
            reminderDaysBefore: reminderDaysBefore,
            reminderEnabled: reminderEnabled,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SubscriptionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SubscriptionsTable,
    Subscription,
    $$SubscriptionsTableFilterComposer,
    $$SubscriptionsTableOrderingComposer,
    $$SubscriptionsTableAnnotationComposer,
    $$SubscriptionsTableCreateCompanionBuilder,
    $$SubscriptionsTableUpdateCompanionBuilder,
    (
      Subscription,
      BaseReferences<_$AppDatabase, $SubscriptionsTable, Subscription>
    ),
    Subscription,
    PrefetchHooks Function()>;
typedef $$SubscriptionMembersTableCreateCompanionBuilder
    = SubscriptionMembersCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String subscriptionId,
  Value<bool> isMe,
  Value<String?> personId,
  required int sharePaisa,
  Value<String> splitMode,
  Value<int> rowid,
});
typedef $$SubscriptionMembersTableUpdateCompanionBuilder
    = SubscriptionMembersCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> subscriptionId,
  Value<bool> isMe,
  Value<String?> personId,
  Value<int> sharePaisa,
  Value<String> splitMode,
  Value<int> rowid,
});

class $$SubscriptionMembersTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionMembersTable> {
  $$SubscriptionMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isMe => $composableBuilder(
      column: $table.isMe, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get splitMode => $composableBuilder(
      column: $table.splitMode, builder: (column) => ColumnFilters(column));
}

class $$SubscriptionMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionMembersTable> {
  $$SubscriptionMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isMe => $composableBuilder(
      column: $table.isMe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get splitMode => $composableBuilder(
      column: $table.splitMode, builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionMembersTable> {
  $$SubscriptionMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId, builder: (column) => column);

  GeneratedColumn<bool> get isMe =>
      $composableBuilder(column: $table.isMe, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => column);

  GeneratedColumn<String> get splitMode =>
      $composableBuilder(column: $table.splitMode, builder: (column) => column);
}

class $$SubscriptionMembersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionMembersTable,
    SubscriptionMember,
    $$SubscriptionMembersTableFilterComposer,
    $$SubscriptionMembersTableOrderingComposer,
    $$SubscriptionMembersTableAnnotationComposer,
    $$SubscriptionMembersTableCreateCompanionBuilder,
    $$SubscriptionMembersTableUpdateCompanionBuilder,
    (
      SubscriptionMember,
      BaseReferences<_$AppDatabase, $SubscriptionMembersTable,
          SubscriptionMember>
    ),
    SubscriptionMember,
    PrefetchHooks Function()> {
  $$SubscriptionMembersTableTableManager(
      _$AppDatabase db, $SubscriptionMembersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionMembersTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionMembersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> subscriptionId = const Value.absent(),
            Value<bool> isMe = const Value.absent(),
            Value<String?> personId = const Value.absent(),
            Value<int> sharePaisa = const Value.absent(),
            Value<String> splitMode = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionMembersCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            isMe: isMe,
            personId: personId,
            sharePaisa: sharePaisa,
            splitMode: splitMode,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String subscriptionId,
            Value<bool> isMe = const Value.absent(),
            Value<String?> personId = const Value.absent(),
            required int sharePaisa,
            Value<String> splitMode = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionMembersCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            isMe: isMe,
            personId: personId,
            sharePaisa: sharePaisa,
            splitMode: splitMode,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SubscriptionMembersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SubscriptionMembersTable,
    SubscriptionMember,
    $$SubscriptionMembersTableFilterComposer,
    $$SubscriptionMembersTableOrderingComposer,
    $$SubscriptionMembersTableAnnotationComposer,
    $$SubscriptionMembersTableCreateCompanionBuilder,
    $$SubscriptionMembersTableUpdateCompanionBuilder,
    (
      SubscriptionMember,
      BaseReferences<_$AppDatabase, $SubscriptionMembersTable,
          SubscriptionMember>
    ),
    SubscriptionMember,
    PrefetchHooks Function()>;
typedef $$SubscriptionPriceHistoryTableCreateCompanionBuilder
    = SubscriptionPriceHistoryCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String subscriptionId,
  required int amountPaisa,
  required int effectiveYear,
  required int effectiveMonth,
  Value<String?> note,
  Value<int> rowid,
});
typedef $$SubscriptionPriceHistoryTableUpdateCompanionBuilder
    = SubscriptionPriceHistoryCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> subscriptionId,
  Value<int> amountPaisa,
  Value<int> effectiveYear,
  Value<int> effectiveMonth,
  Value<String?> note,
  Value<int> rowid,
});

class $$SubscriptionPriceHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionPriceHistoryTable> {
  $$SubscriptionPriceHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get effectiveYear => $composableBuilder(
      column: $table.effectiveYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get effectiveMonth => $composableBuilder(
      column: $table.effectiveMonth,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));
}

class $$SubscriptionPriceHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionPriceHistoryTable> {
  $$SubscriptionPriceHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get effectiveYear => $composableBuilder(
      column: $table.effectiveYear,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get effectiveMonth => $composableBuilder(
      column: $table.effectiveMonth,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionPriceHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionPriceHistoryTable> {
  $$SubscriptionPriceHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
      column: $table.amountPaisa, builder: (column) => column);

  GeneratedColumn<int> get effectiveYear => $composableBuilder(
      column: $table.effectiveYear, builder: (column) => column);

  GeneratedColumn<int> get effectiveMonth => $composableBuilder(
      column: $table.effectiveMonth, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$SubscriptionPriceHistoryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionPriceHistoryTable,
    SubscriptionPriceHistoryData,
    $$SubscriptionPriceHistoryTableFilterComposer,
    $$SubscriptionPriceHistoryTableOrderingComposer,
    $$SubscriptionPriceHistoryTableAnnotationComposer,
    $$SubscriptionPriceHistoryTableCreateCompanionBuilder,
    $$SubscriptionPriceHistoryTableUpdateCompanionBuilder,
    (
      SubscriptionPriceHistoryData,
      BaseReferences<_$AppDatabase, $SubscriptionPriceHistoryTable,
          SubscriptionPriceHistoryData>
    ),
    SubscriptionPriceHistoryData,
    PrefetchHooks Function()> {
  $$SubscriptionPriceHistoryTableTableManager(
      _$AppDatabase db, $SubscriptionPriceHistoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionPriceHistoryTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionPriceHistoryTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionPriceHistoryTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> subscriptionId = const Value.absent(),
            Value<int> amountPaisa = const Value.absent(),
            Value<int> effectiveYear = const Value.absent(),
            Value<int> effectiveMonth = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionPriceHistoryCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            amountPaisa: amountPaisa,
            effectiveYear: effectiveYear,
            effectiveMonth: effectiveMonth,
            note: note,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String subscriptionId,
            required int amountPaisa,
            required int effectiveYear,
            required int effectiveMonth,
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionPriceHistoryCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            amountPaisa: amountPaisa,
            effectiveYear: effectiveYear,
            effectiveMonth: effectiveMonth,
            note: note,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SubscriptionPriceHistoryTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $SubscriptionPriceHistoryTable,
        SubscriptionPriceHistoryData,
        $$SubscriptionPriceHistoryTableFilterComposer,
        $$SubscriptionPriceHistoryTableOrderingComposer,
        $$SubscriptionPriceHistoryTableAnnotationComposer,
        $$SubscriptionPriceHistoryTableCreateCompanionBuilder,
        $$SubscriptionPriceHistoryTableUpdateCompanionBuilder,
        (
          SubscriptionPriceHistoryData,
          BaseReferences<_$AppDatabase, $SubscriptionPriceHistoryTable,
              SubscriptionPriceHistoryData>
        ),
        SubscriptionPriceHistoryData,
        PrefetchHooks Function()>;
typedef $$SubscriptionCyclesTableCreateCompanionBuilder
    = SubscriptionCyclesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String subscriptionId,
  required int cycleYear,
  required int cycleMonth,
  required DateTime dueDateUtc,
  required int totalAmountPaisa,
  Value<bool> providerPaid,
  Value<DateTime?> providerPaidAtUtc,
  Value<String?> providerTransactionId,
  Value<int> rowid,
});
typedef $$SubscriptionCyclesTableUpdateCompanionBuilder
    = SubscriptionCyclesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> subscriptionId,
  Value<int> cycleYear,
  Value<int> cycleMonth,
  Value<DateTime> dueDateUtc,
  Value<int> totalAmountPaisa,
  Value<bool> providerPaid,
  Value<DateTime?> providerPaidAtUtc,
  Value<String?> providerTransactionId,
  Value<int> rowid,
});

class $$SubscriptionCyclesTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionCyclesTable> {
  $$SubscriptionCyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cycleYear => $composableBuilder(
      column: $table.cycleYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cycleMonth => $composableBuilder(
      column: $table.cycleMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get providerPaid => $composableBuilder(
      column: $table.providerPaid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get providerPaidAtUtc => $composableBuilder(
      column: $table.providerPaidAtUtc,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get providerTransactionId => $composableBuilder(
      column: $table.providerTransactionId,
      builder: (column) => ColumnFilters(column));
}

class $$SubscriptionCyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionCyclesTable> {
  $$SubscriptionCyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cycleYear => $composableBuilder(
      column: $table.cycleYear, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
      column: $table.cycleMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get providerPaid => $composableBuilder(
      column: $table.providerPaid,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get providerPaidAtUtc => $composableBuilder(
      column: $table.providerPaidAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get providerTransactionId => $composableBuilder(
      column: $table.providerTransactionId,
      builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionCyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionCyclesTable> {
  $$SubscriptionCyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get subscriptionId => $composableBuilder(
      column: $table.subscriptionId, builder: (column) => column);

  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
      column: $table.cycleMonth, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDateUtc => $composableBuilder(
      column: $table.dueDateUtc, builder: (column) => column);

  GeneratedColumn<int> get totalAmountPaisa => $composableBuilder(
      column: $table.totalAmountPaisa, builder: (column) => column);

  GeneratedColumn<bool> get providerPaid => $composableBuilder(
      column: $table.providerPaid, builder: (column) => column);

  GeneratedColumn<DateTime> get providerPaidAtUtc => $composableBuilder(
      column: $table.providerPaidAtUtc, builder: (column) => column);

  GeneratedColumn<String> get providerTransactionId => $composableBuilder(
      column: $table.providerTransactionId, builder: (column) => column);
}

class $$SubscriptionCyclesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionCyclesTable,
    SubscriptionCycle,
    $$SubscriptionCyclesTableFilterComposer,
    $$SubscriptionCyclesTableOrderingComposer,
    $$SubscriptionCyclesTableAnnotationComposer,
    $$SubscriptionCyclesTableCreateCompanionBuilder,
    $$SubscriptionCyclesTableUpdateCompanionBuilder,
    (
      SubscriptionCycle,
      BaseReferences<_$AppDatabase, $SubscriptionCyclesTable, SubscriptionCycle>
    ),
    SubscriptionCycle,
    PrefetchHooks Function()> {
  $$SubscriptionCyclesTableTableManager(
      _$AppDatabase db, $SubscriptionCyclesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionCyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionCyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionCyclesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> subscriptionId = const Value.absent(),
            Value<int> cycleYear = const Value.absent(),
            Value<int> cycleMonth = const Value.absent(),
            Value<DateTime> dueDateUtc = const Value.absent(),
            Value<int> totalAmountPaisa = const Value.absent(),
            Value<bool> providerPaid = const Value.absent(),
            Value<DateTime?> providerPaidAtUtc = const Value.absent(),
            Value<String?> providerTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionCyclesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            cycleYear: cycleYear,
            cycleMonth: cycleMonth,
            dueDateUtc: dueDateUtc,
            totalAmountPaisa: totalAmountPaisa,
            providerPaid: providerPaid,
            providerPaidAtUtc: providerPaidAtUtc,
            providerTransactionId: providerTransactionId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String subscriptionId,
            required int cycleYear,
            required int cycleMonth,
            required DateTime dueDateUtc,
            required int totalAmountPaisa,
            Value<bool> providerPaid = const Value.absent(),
            Value<DateTime?> providerPaidAtUtc = const Value.absent(),
            Value<String?> providerTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionCyclesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            subscriptionId: subscriptionId,
            cycleYear: cycleYear,
            cycleMonth: cycleMonth,
            dueDateUtc: dueDateUtc,
            totalAmountPaisa: totalAmountPaisa,
            providerPaid: providerPaid,
            providerPaidAtUtc: providerPaidAtUtc,
            providerTransactionId: providerTransactionId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SubscriptionCyclesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SubscriptionCyclesTable,
    SubscriptionCycle,
    $$SubscriptionCyclesTableFilterComposer,
    $$SubscriptionCyclesTableOrderingComposer,
    $$SubscriptionCyclesTableAnnotationComposer,
    $$SubscriptionCyclesTableCreateCompanionBuilder,
    $$SubscriptionCyclesTableUpdateCompanionBuilder,
    (
      SubscriptionCycle,
      BaseReferences<_$AppDatabase, $SubscriptionCyclesTable, SubscriptionCycle>
    ),
    SubscriptionCycle,
    PrefetchHooks Function()>;
typedef $$SubscriptionCycleMembersTableCreateCompanionBuilder
    = SubscriptionCycleMembersCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String cycleId,
  required String memberId,
  Value<bool> isMe,
  Value<String?> personId,
  required int sharePaisa,
  Value<bool> isPaid,
  Value<DateTime?> paidAtUtc,
  Value<String?> accountId,
  Value<String?> linkedTransactionId,
  Value<int> rowid,
});
typedef $$SubscriptionCycleMembersTableUpdateCompanionBuilder
    = SubscriptionCycleMembersCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> cycleId,
  Value<String> memberId,
  Value<bool> isMe,
  Value<String?> personId,
  Value<int> sharePaisa,
  Value<bool> isPaid,
  Value<DateTime?> paidAtUtc,
  Value<String?> accountId,
  Value<String?> linkedTransactionId,
  Value<int> rowid,
});

class $$SubscriptionCycleMembersTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionCycleMembersTable> {
  $$SubscriptionCycleMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cycleId => $composableBuilder(
      column: $table.cycleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get memberId => $composableBuilder(
      column: $table.memberId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isMe => $composableBuilder(
      column: $table.isMe, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPaid => $composableBuilder(
      column: $table.isPaid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get paidAtUtc => $composableBuilder(
      column: $table.paidAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get linkedTransactionId => $composableBuilder(
      column: $table.linkedTransactionId,
      builder: (column) => ColumnFilters(column));
}

class $$SubscriptionCycleMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionCycleMembersTable> {
  $$SubscriptionCycleMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cycleId => $composableBuilder(
      column: $table.cycleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get memberId => $composableBuilder(
      column: $table.memberId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isMe => $composableBuilder(
      column: $table.isMe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personId => $composableBuilder(
      column: $table.personId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPaid => $composableBuilder(
      column: $table.isPaid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get paidAtUtc => $composableBuilder(
      column: $table.paidAtUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get linkedTransactionId => $composableBuilder(
      column: $table.linkedTransactionId,
      builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionCycleMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionCycleMembersTable> {
  $$SubscriptionCycleMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get cycleId =>
      $composableBuilder(column: $table.cycleId, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<bool> get isMe =>
      $composableBuilder(column: $table.isMe, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<int> get sharePaisa => $composableBuilder(
      column: $table.sharePaisa, builder: (column) => column);

  GeneratedColumn<bool> get isPaid =>
      $composableBuilder(column: $table.isPaid, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAtUtc =>
      $composableBuilder(column: $table.paidAtUtc, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get linkedTransactionId => $composableBuilder(
      column: $table.linkedTransactionId, builder: (column) => column);
}

class $$SubscriptionCycleMembersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionCycleMembersTable,
    SubscriptionCycleMember,
    $$SubscriptionCycleMembersTableFilterComposer,
    $$SubscriptionCycleMembersTableOrderingComposer,
    $$SubscriptionCycleMembersTableAnnotationComposer,
    $$SubscriptionCycleMembersTableCreateCompanionBuilder,
    $$SubscriptionCycleMembersTableUpdateCompanionBuilder,
    (
      SubscriptionCycleMember,
      BaseReferences<_$AppDatabase, $SubscriptionCycleMembersTable,
          SubscriptionCycleMember>
    ),
    SubscriptionCycleMember,
    PrefetchHooks Function()> {
  $$SubscriptionCycleMembersTableTableManager(
      _$AppDatabase db, $SubscriptionCycleMembersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionCycleMembersTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionCycleMembersTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionCycleMembersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> cycleId = const Value.absent(),
            Value<String> memberId = const Value.absent(),
            Value<bool> isMe = const Value.absent(),
            Value<String?> personId = const Value.absent(),
            Value<int> sharePaisa = const Value.absent(),
            Value<bool> isPaid = const Value.absent(),
            Value<DateTime?> paidAtUtc = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<String?> linkedTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionCycleMembersCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            cycleId: cycleId,
            memberId: memberId,
            isMe: isMe,
            personId: personId,
            sharePaisa: sharePaisa,
            isPaid: isPaid,
            paidAtUtc: paidAtUtc,
            accountId: accountId,
            linkedTransactionId: linkedTransactionId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            required String cycleId,
            required String memberId,
            Value<bool> isMe = const Value.absent(),
            Value<String?> personId = const Value.absent(),
            required int sharePaisa,
            Value<bool> isPaid = const Value.absent(),
            Value<DateTime?> paidAtUtc = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<String?> linkedTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionCycleMembersCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            cycleId: cycleId,
            memberId: memberId,
            isMe: isMe,
            personId: personId,
            sharePaisa: sharePaisa,
            isPaid: isPaid,
            paidAtUtc: paidAtUtc,
            accountId: accountId,
            linkedTransactionId: linkedTransactionId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SubscriptionCycleMembersTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $SubscriptionCycleMembersTable,
        SubscriptionCycleMember,
        $$SubscriptionCycleMembersTableFilterComposer,
        $$SubscriptionCycleMembersTableOrderingComposer,
        $$SubscriptionCycleMembersTableAnnotationComposer,
        $$SubscriptionCycleMembersTableCreateCompanionBuilder,
        $$SubscriptionCycleMembersTableUpdateCompanionBuilder,
        (
          SubscriptionCycleMember,
          BaseReferences<_$AppDatabase, $SubscriptionCycleMembersTable,
              SubscriptionCycleMember>
        ),
        SubscriptionCycleMember,
        PrefetchHooks Function()>;
typedef $$AppSettingsTableTableCreateCompanionBuilder
    = AppSettingsTableCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<bool> onboardingCompleted,
  Value<String> themeMode,
  Value<String> dateFormat,
  Value<String> numberFormat,
  Value<int> weekStartDay,
  Value<bool> appLockEnabled,
  Value<String?> pinHash,
  Value<String?> lastUsedAccountId,
  Value<int> rowid,
});
typedef $$AppSettingsTableTableUpdateCompanionBuilder
    = AppSettingsTableCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<bool> onboardingCompleted,
  Value<String> themeMode,
  Value<String> dateFormat,
  Value<String> numberFormat,
  Value<int> weekStartDay,
  Value<bool> appLockEnabled,
  Value<String?> pinHash,
  Value<String?> lastUsedAccountId,
  Value<int> rowid,
});

class $$AppSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
      column: $table.onboardingCompleted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numberFormat => $composableBuilder(
      column: $table.numberFormat, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weekStartDay => $composableBuilder(
      column: $table.weekStartDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get appLockEnabled => $composableBuilder(
      column: $table.appLockEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastUsedAccountId => $composableBuilder(
      column: $table.lastUsedAccountId,
      builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
      column: $table.onboardingCompleted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numberFormat => $composableBuilder(
      column: $table.numberFormat,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weekStartDay => $composableBuilder(
      column: $table.weekStartDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get appLockEnabled => $composableBuilder(
      column: $table.appLockEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastUsedAccountId => $composableBuilder(
      column: $table.lastUsedAccountId,
      builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
      column: $table.onboardingCompleted, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => column);

  GeneratedColumn<String> get numberFormat => $composableBuilder(
      column: $table.numberFormat, builder: (column) => column);

  GeneratedColumn<int> get weekStartDay => $composableBuilder(
      column: $table.weekStartDay, builder: (column) => column);

  GeneratedColumn<bool> get appLockEnabled => $composableBuilder(
      column: $table.appLockEnabled, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get lastUsedAccountId => $composableBuilder(
      column: $table.lastUsedAccountId, builder: (column) => column);
}

class $$AppSettingsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTableTable,
    AppSettingsTableData,
    $$AppSettingsTableTableFilterComposer,
    $$AppSettingsTableTableOrderingComposer,
    $$AppSettingsTableTableAnnotationComposer,
    $$AppSettingsTableTableCreateCompanionBuilder,
    $$AppSettingsTableTableUpdateCompanionBuilder,
    (
      AppSettingsTableData,
      BaseReferences<_$AppDatabase, $AppSettingsTableTable,
          AppSettingsTableData>
    ),
    AppSettingsTableData,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableTableManager(
      _$AppDatabase db, $AppSettingsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<bool> onboardingCompleted = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
            Value<String> dateFormat = const Value.absent(),
            Value<String> numberFormat = const Value.absent(),
            Value<int> weekStartDay = const Value.absent(),
            Value<bool> appLockEnabled = const Value.absent(),
            Value<String?> pinHash = const Value.absent(),
            Value<String?> lastUsedAccountId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsTableCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            onboardingCompleted: onboardingCompleted,
            themeMode: themeMode,
            dateFormat: dateFormat,
            numberFormat: numberFormat,
            weekStartDay: weekStartDay,
            appLockEnabled: appLockEnabled,
            pinHash: pinHash,
            lastUsedAccountId: lastUsedAccountId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<bool> onboardingCompleted = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
            Value<String> dateFormat = const Value.absent(),
            Value<String> numberFormat = const Value.absent(),
            Value<int> weekStartDay = const Value.absent(),
            Value<bool> appLockEnabled = const Value.absent(),
            Value<String?> pinHash = const Value.absent(),
            Value<String?> lastUsedAccountId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsTableCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            onboardingCompleted: onboardingCompleted,
            themeMode: themeMode,
            dateFormat: dateFormat,
            numberFormat: numberFormat,
            weekStartDay: weekStartDay,
            appLockEnabled: appLockEnabled,
            pinHash: pinHash,
            lastUsedAccountId: lastUsedAccountId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTableTable,
    AppSettingsTableData,
    $$AppSettingsTableTableFilterComposer,
    $$AppSettingsTableTableOrderingComposer,
    $$AppSettingsTableTableAnnotationComposer,
    $$AppSettingsTableTableCreateCompanionBuilder,
    $$AppSettingsTableTableUpdateCompanionBuilder,
    (
      AppSettingsTableData,
      BaseReferences<_$AppDatabase, $AppSettingsTableTable,
          AppSettingsTableData>
    ),
    AppSettingsTableData,
    PrefetchHooks Function()>;
typedef $$SyncMetaTableTableCreateCompanionBuilder = SyncMetaTableCompanion
    Function({
  required String id,
  Value<String> baseUrl,
  Value<String?> accessToken,
  Value<String?> refreshToken,
  Value<String?> userId,
  Value<String?> userEmail,
  Value<String?> userName,
  Value<DateTime?> lastPulledAtUtc,
  Value<DateTime?> lastSyncedAtUtc,
  Value<int> suppressTriggers,
  Value<int> rowid,
});
typedef $$SyncMetaTableTableUpdateCompanionBuilder = SyncMetaTableCompanion
    Function({
  Value<String> id,
  Value<String> baseUrl,
  Value<String?> accessToken,
  Value<String?> refreshToken,
  Value<String?> userId,
  Value<String?> userEmail,
  Value<String?> userName,
  Value<DateTime?> lastPulledAtUtc,
  Value<DateTime?> lastSyncedAtUtc,
  Value<int> suppressTriggers,
  Value<int> rowid,
});

class $$SyncMetaTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetaTableTable> {
  $$SyncMetaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get baseUrl => $composableBuilder(
      column: $table.baseUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessToken => $composableBuilder(
      column: $table.accessToken, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get refreshToken => $composableBuilder(
      column: $table.refreshToken, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userEmail => $composableBuilder(
      column: $table.userEmail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userName => $composableBuilder(
      column: $table.userName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastPulledAtUtc => $composableBuilder(
      column: $table.lastPulledAtUtc,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAtUtc => $composableBuilder(
      column: $table.lastSyncedAtUtc,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get suppressTriggers => $composableBuilder(
      column: $table.suppressTriggers,
      builder: (column) => ColumnFilters(column));
}

class $$SyncMetaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetaTableTable> {
  $$SyncMetaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get baseUrl => $composableBuilder(
      column: $table.baseUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessToken => $composableBuilder(
      column: $table.accessToken, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get refreshToken => $composableBuilder(
      column: $table.refreshToken,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userEmail => $composableBuilder(
      column: $table.userEmail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userName => $composableBuilder(
      column: $table.userName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastPulledAtUtc => $composableBuilder(
      column: $table.lastPulledAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAtUtc => $composableBuilder(
      column: $table.lastSyncedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get suppressTriggers => $composableBuilder(
      column: $table.suppressTriggers,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncMetaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetaTableTable> {
  $$SyncMetaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get baseUrl =>
      $composableBuilder(column: $table.baseUrl, builder: (column) => column);

  GeneratedColumn<String> get accessToken => $composableBuilder(
      column: $table.accessToken, builder: (column) => column);

  GeneratedColumn<String> get refreshToken => $composableBuilder(
      column: $table.refreshToken, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get userEmail =>
      $composableBuilder(column: $table.userEmail, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<DateTime> get lastPulledAtUtc => $composableBuilder(
      column: $table.lastPulledAtUtc, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAtUtc => $composableBuilder(
      column: $table.lastSyncedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get suppressTriggers => $composableBuilder(
      column: $table.suppressTriggers, builder: (column) => column);
}

class $$SyncMetaTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncMetaTableTable,
    SyncMetaTableData,
    $$SyncMetaTableTableFilterComposer,
    $$SyncMetaTableTableOrderingComposer,
    $$SyncMetaTableTableAnnotationComposer,
    $$SyncMetaTableTableCreateCompanionBuilder,
    $$SyncMetaTableTableUpdateCompanionBuilder,
    (
      SyncMetaTableData,
      BaseReferences<_$AppDatabase, $SyncMetaTableTable, SyncMetaTableData>
    ),
    SyncMetaTableData,
    PrefetchHooks Function()> {
  $$SyncMetaTableTableTableManager(_$AppDatabase db, $SyncMetaTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> baseUrl = const Value.absent(),
            Value<String?> accessToken = const Value.absent(),
            Value<String?> refreshToken = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            Value<String?> userEmail = const Value.absent(),
            Value<String?> userName = const Value.absent(),
            Value<DateTime?> lastPulledAtUtc = const Value.absent(),
            Value<DateTime?> lastSyncedAtUtc = const Value.absent(),
            Value<int> suppressTriggers = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetaTableCompanion(
            id: id,
            baseUrl: baseUrl,
            accessToken: accessToken,
            refreshToken: refreshToken,
            userId: userId,
            userEmail: userEmail,
            userName: userName,
            lastPulledAtUtc: lastPulledAtUtc,
            lastSyncedAtUtc: lastSyncedAtUtc,
            suppressTriggers: suppressTriggers,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> baseUrl = const Value.absent(),
            Value<String?> accessToken = const Value.absent(),
            Value<String?> refreshToken = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            Value<String?> userEmail = const Value.absent(),
            Value<String?> userName = const Value.absent(),
            Value<DateTime?> lastPulledAtUtc = const Value.absent(),
            Value<DateTime?> lastSyncedAtUtc = const Value.absent(),
            Value<int> suppressTriggers = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetaTableCompanion.insert(
            id: id,
            baseUrl: baseUrl,
            accessToken: accessToken,
            refreshToken: refreshToken,
            userId: userId,
            userEmail: userEmail,
            userName: userName,
            lastPulledAtUtc: lastPulledAtUtc,
            lastSyncedAtUtc: lastSyncedAtUtc,
            suppressTriggers: suppressTriggers,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncMetaTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncMetaTableTable,
    SyncMetaTableData,
    $$SyncMetaTableTableFilterComposer,
    $$SyncMetaTableTableOrderingComposer,
    $$SyncMetaTableTableAnnotationComposer,
    $$SyncMetaTableTableCreateCompanionBuilder,
    $$SyncMetaTableTableUpdateCompanionBuilder,
    (
      SyncMetaTableData,
      BaseReferences<_$AppDatabase, $SyncMetaTableTable, SyncMetaTableData>
    ),
    SyncMetaTableData,
    PrefetchHooks Function()>;
typedef $$SyncOutboxTableTableCreateCompanionBuilder = SyncOutboxTableCompanion
    Function({
  required String tableNameCol,
  required String rowId,
  required DateTime enqueuedAtUtc,
  Value<int> rowid,
});
typedef $$SyncOutboxTableTableUpdateCompanionBuilder = SyncOutboxTableCompanion
    Function({
  Value<String> tableNameCol,
  Value<String> rowId,
  Value<DateTime> enqueuedAtUtc,
  Value<int> rowid,
});

class $$SyncOutboxTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tableNameCol => $composableBuilder(
      column: $table.tableNameCol, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rowId => $composableBuilder(
      column: $table.rowId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get enqueuedAtUtc => $composableBuilder(
      column: $table.enqueuedAtUtc, builder: (column) => ColumnFilters(column));
}

class $$SyncOutboxTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tableNameCol => $composableBuilder(
      column: $table.tableNameCol,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rowId => $composableBuilder(
      column: $table.rowId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get enqueuedAtUtc => $composableBuilder(
      column: $table.enqueuedAtUtc,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncOutboxTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tableNameCol => $composableBuilder(
      column: $table.tableNameCol, builder: (column) => column);

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<DateTime> get enqueuedAtUtc => $composableBuilder(
      column: $table.enqueuedAtUtc, builder: (column) => column);
}

class $$SyncOutboxTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncOutboxTableTable,
    SyncOutboxTableData,
    $$SyncOutboxTableTableFilterComposer,
    $$SyncOutboxTableTableOrderingComposer,
    $$SyncOutboxTableTableAnnotationComposer,
    $$SyncOutboxTableTableCreateCompanionBuilder,
    $$SyncOutboxTableTableUpdateCompanionBuilder,
    (
      SyncOutboxTableData,
      BaseReferences<_$AppDatabase, $SyncOutboxTableTable, SyncOutboxTableData>
    ),
    SyncOutboxTableData,
    PrefetchHooks Function()> {
  $$SyncOutboxTableTableTableManager(
      _$AppDatabase db, $SyncOutboxTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> tableNameCol = const Value.absent(),
            Value<String> rowId = const Value.absent(),
            Value<DateTime> enqueuedAtUtc = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncOutboxTableCompanion(
            tableNameCol: tableNameCol,
            rowId: rowId,
            enqueuedAtUtc: enqueuedAtUtc,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String tableNameCol,
            required String rowId,
            required DateTime enqueuedAtUtc,
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncOutboxTableCompanion.insert(
            tableNameCol: tableNameCol,
            rowId: rowId,
            enqueuedAtUtc: enqueuedAtUtc,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncOutboxTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncOutboxTableTable,
    SyncOutboxTableData,
    $$SyncOutboxTableTableFilterComposer,
    $$SyncOutboxTableTableOrderingComposer,
    $$SyncOutboxTableTableAnnotationComposer,
    $$SyncOutboxTableTableCreateCompanionBuilder,
    $$SyncOutboxTableTableUpdateCompanionBuilder,
    (
      SyncOutboxTableData,
      BaseReferences<_$AppDatabase, $SyncOutboxTableTable, SyncOutboxTableData>
    ),
    SyncOutboxTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$TransportMethodsTableTableManager get transportMethods =>
      $$TransportMethodsTableTableManager(_db, _db.transportMethods);
  $$TransportLocationsTableTableManager get transportLocations =>
      $$TransportLocationsTableTableManager(_db, _db.transportLocations);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$PeopleTableTableManager get people =>
      $$PeopleTableTableManager(_db, _db.people);
  $$DebtEntriesTableTableManager get debtEntries =>
      $$DebtEntriesTableTableManager(_db, _db.debtEntries);
  $$SubscriptionsTableTableManager get subscriptions =>
      $$SubscriptionsTableTableManager(_db, _db.subscriptions);
  $$SubscriptionMembersTableTableManager get subscriptionMembers =>
      $$SubscriptionMembersTableTableManager(_db, _db.subscriptionMembers);
  $$SubscriptionPriceHistoryTableTableManager get subscriptionPriceHistory =>
      $$SubscriptionPriceHistoryTableTableManager(
          _db, _db.subscriptionPriceHistory);
  $$SubscriptionCyclesTableTableManager get subscriptionCycles =>
      $$SubscriptionCyclesTableTableManager(_db, _db.subscriptionCycles);
  $$SubscriptionCycleMembersTableTableManager get subscriptionCycleMembers =>
      $$SubscriptionCycleMembersTableTableManager(
          _db, _db.subscriptionCycleMembers);
  $$AppSettingsTableTableTableManager get appSettingsTable =>
      $$AppSettingsTableTableTableManager(_db, _db.appSettingsTable);
  $$SyncMetaTableTableTableManager get syncMetaTable =>
      $$SyncMetaTableTableTableManager(_db, _db.syncMetaTable);
  $$SyncOutboxTableTableTableManager get syncOutboxTable =>
      $$SyncOutboxTableTableTableManager(_db, _db.syncOutboxTable);
}
