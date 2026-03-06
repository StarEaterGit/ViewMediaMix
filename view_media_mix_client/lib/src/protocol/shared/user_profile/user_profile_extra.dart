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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class UserProfileExtra implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
