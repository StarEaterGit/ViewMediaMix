/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class UserProfileExtra
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  UserProfileExtra._({
    this.id,
    required this.authUserId,
    this.nickname,
    this.nicknameNormalized,
    this.countryCode,
    this.birthDate,
    this.preferredLocale,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserProfileExtra({
    int? id,
    required _i1.UuidValue authUserId,
    String? nickname,
    String? nicknameNormalized,
    String? countryCode,
    DateTime? birthDate,
    String? preferredLocale,
    required bool isCompleted,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfileExtraImpl;

  factory UserProfileExtra.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfileExtra(
      id: jsonSerialization['id'] as int?,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      nickname: jsonSerialization['nickname'] as String?,
      nicknameNormalized: jsonSerialization['nicknameNormalized'] as String?,
      countryCode: jsonSerialization['countryCode'] as String?,
      birthDate: jsonSerialization['birthDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['birthDate']),
      preferredLocale: jsonSerialization['preferredLocale'] as String?,
      isCompleted: jsonSerialization['isCompleted'] as bool,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = UserProfileExtraTable();

  static const db = UserProfileExtraRepository._();

  @override
  int? id;

  _i1.UuidValue authUserId;

  String? nickname;

  String? nicknameNormalized;

  String? countryCode;

  DateTime? birthDate;

  String? preferredLocale;

  bool isCompleted;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserProfileExtra]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserProfileExtra copyWith({
    int? id,
    _i1.UuidValue? authUserId,
    String? nickname,
    String? nicknameNormalized,
    String? countryCode,
    DateTime? birthDate,
    String? preferredLocale,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfileExtra',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (nickname != null) 'nickname': nickname,
      if (nicknameNormalized != null) 'nicknameNormalized': nicknameNormalized,
      if (countryCode != null) 'countryCode': countryCode,
      if (birthDate != null) 'birthDate': birthDate?.toJson(),
      if (preferredLocale != null) 'preferredLocale': preferredLocale,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfileExtra',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (nickname != null) 'nickname': nickname,
      if (nicknameNormalized != null) 'nicknameNormalized': nicknameNormalized,
      if (countryCode != null) 'countryCode': countryCode,
      if (birthDate != null) 'birthDate': birthDate?.toJson(),
      if (preferredLocale != null) 'preferredLocale': preferredLocale,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserProfileExtraInclude include() {
    return UserProfileExtraInclude._();
  }

  static UserProfileExtraIncludeList includeList({
    _i1.WhereExpressionBuilder<UserProfileExtraTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserProfileExtraTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserProfileExtraTable>? orderByList,
    UserProfileExtraInclude? include,
  }) {
    return UserProfileExtraIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfileExtra.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(UserProfileExtra.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileExtraImpl extends UserProfileExtra {
  _UserProfileExtraImpl({
    int? id,
    required _i1.UuidValue authUserId,
    String? nickname,
    String? nicknameNormalized,
    String? countryCode,
    DateTime? birthDate,
    String? preferredLocale,
    required bool isCompleted,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         nickname: nickname,
         nicknameNormalized: nicknameNormalized,
         countryCode: countryCode,
         birthDate: birthDate,
         preferredLocale: preferredLocale,
         isCompleted: isCompleted,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfileExtra]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserProfileExtra copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? authUserId,
    Object? nickname = _Undefined,
    Object? nicknameNormalized = _Undefined,
    Object? countryCode = _Undefined,
    Object? birthDate = _Undefined,
    Object? preferredLocale = _Undefined,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfileExtra(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      nickname: nickname is String? ? nickname : this.nickname,
      nicknameNormalized: nicknameNormalized is String?
          ? nicknameNormalized
          : this.nicknameNormalized,
      countryCode: countryCode is String? ? countryCode : this.countryCode,
      birthDate: birthDate is DateTime? ? birthDate : this.birthDate,
      preferredLocale: preferredLocale is String?
          ? preferredLocale
          : this.preferredLocale,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserProfileExtraUpdateTable
    extends _i1.UpdateTable<UserProfileExtraTable> {
  UserProfileExtraUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<String, String> nickname(String? value) => _i1.ColumnValue(
    table.nickname,
    value,
  );

  _i1.ColumnValue<String, String> nicknameNormalized(String? value) =>
      _i1.ColumnValue(
        table.nicknameNormalized,
        value,
      );

  _i1.ColumnValue<String, String> countryCode(String? value) => _i1.ColumnValue(
    table.countryCode,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> birthDate(DateTime? value) =>
      _i1.ColumnValue(
        table.birthDate,
        value,
      );

  _i1.ColumnValue<String, String> preferredLocale(String? value) =>
      _i1.ColumnValue(
        table.preferredLocale,
        value,
      );

  _i1.ColumnValue<bool, bool> isCompleted(bool value) => _i1.ColumnValue(
    table.isCompleted,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserProfileExtraTable extends _i1.Table<int?> {
  UserProfileExtraTable({super.tableRelation})
    : super(tableName: 'user_profile_extra') {
    updateTable = UserProfileExtraUpdateTable(this);
    authUserId = _i1.ColumnUuid(
      'authUserId',
      this,
    );
    nickname = _i1.ColumnString(
      'nickname',
      this,
    );
    nicknameNormalized = _i1.ColumnString(
      'nicknameNormalized',
      this,
    );
    countryCode = _i1.ColumnString(
      'countryCode',
      this,
    );
    birthDate = _i1.ColumnDateTime(
      'birthDate',
      this,
    );
    preferredLocale = _i1.ColumnString(
      'preferredLocale',
      this,
    );
    isCompleted = _i1.ColumnBool(
      'isCompleted',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final UserProfileExtraUpdateTable updateTable;

  late final _i1.ColumnUuid authUserId;

  late final _i1.ColumnString nickname;

  late final _i1.ColumnString nicknameNormalized;

  late final _i1.ColumnString countryCode;

  late final _i1.ColumnDateTime birthDate;

  late final _i1.ColumnString preferredLocale;

  late final _i1.ColumnBool isCompleted;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    authUserId,
    nickname,
    nicknameNormalized,
    countryCode,
    birthDate,
    preferredLocale,
    isCompleted,
    createdAt,
    updatedAt,
  ];
}

class UserProfileExtraInclude extends _i1.IncludeObject {
  UserProfileExtraInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => UserProfileExtra.t;
}

class UserProfileExtraIncludeList extends _i1.IncludeList {
  UserProfileExtraIncludeList._({
    _i1.WhereExpressionBuilder<UserProfileExtraTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserProfileExtra.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => UserProfileExtra.t;
}

class UserProfileExtraRepository {
  const UserProfileExtraRepository._();

  /// Returns a list of [UserProfileExtra]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserProfileExtra>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserProfileExtraTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserProfileExtraTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserProfileExtraTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<UserProfileExtra>(
      where: where?.call(UserProfileExtra.t),
      orderBy: orderBy?.call(UserProfileExtra.t),
      orderByList: orderByList?.call(UserProfileExtra.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [UserProfileExtra] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserProfileExtra?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserProfileExtraTable>? where,
    int? offset,
    _i1.OrderByBuilder<UserProfileExtraTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserProfileExtraTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<UserProfileExtra>(
      where: where?.call(UserProfileExtra.t),
      orderBy: orderBy?.call(UserProfileExtra.t),
      orderByList: orderByList?.call(UserProfileExtra.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [UserProfileExtra] by its [id] or null if no such row exists.
  Future<UserProfileExtra?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<UserProfileExtra>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [UserProfileExtra]s in the list and returns the inserted rows.
  ///
  /// The returned [UserProfileExtra]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<UserProfileExtra>> insert(
    _i1.Session session,
    List<UserProfileExtra> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<UserProfileExtra>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [UserProfileExtra] and returns the inserted row.
  ///
  /// The returned [UserProfileExtra] will have its `id` field set.
  Future<UserProfileExtra> insertRow(
    _i1.Session session,
    UserProfileExtra row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserProfileExtra>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [UserProfileExtra]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<UserProfileExtra>> update(
    _i1.Session session,
    List<UserProfileExtra> rows, {
    _i1.ColumnSelections<UserProfileExtraTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<UserProfileExtra>(
      rows,
      columns: columns?.call(UserProfileExtra.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserProfileExtra]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserProfileExtra> updateRow(
    _i1.Session session,
    UserProfileExtra row, {
    _i1.ColumnSelections<UserProfileExtraTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserProfileExtra>(
      row,
      columns: columns?.call(UserProfileExtra.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserProfileExtra] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserProfileExtra?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<UserProfileExtraUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<UserProfileExtra>(
      id,
      columnValues: columnValues(UserProfileExtra.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserProfileExtra]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<UserProfileExtra>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<UserProfileExtraUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<UserProfileExtraTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserProfileExtraTable>? orderBy,
    _i1.OrderByListBuilder<UserProfileExtraTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<UserProfileExtra>(
      columnValues: columnValues(UserProfileExtra.t.updateTable),
      where: where(UserProfileExtra.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfileExtra.t),
      orderByList: orderByList?.call(UserProfileExtra.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [UserProfileExtra]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<UserProfileExtra>> delete(
    _i1.Session session,
    List<UserProfileExtra> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<UserProfileExtra>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [UserProfileExtra].
  Future<UserProfileExtra> deleteRow(
    _i1.Session session,
    UserProfileExtra row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserProfileExtra>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<UserProfileExtra>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<UserProfileExtraTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<UserProfileExtra>(
      where: where(UserProfileExtra.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserProfileExtraTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<UserProfileExtra>(
      where: where?.call(UserProfileExtra.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
