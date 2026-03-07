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

@_i1.immutable
abstract class AppBootstrap
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  const AppBootstrap._({
    required this.authUserId,
    required this.profileCompleted,
    required this.preferredLocale,
    this.nickname,
    this.countryCode,
  });

  const factory AppBootstrap({
    required String authUserId,
    required bool profileCompleted,
    required String preferredLocale,
    String? nickname,
    String? countryCode,
  }) = _AppBootstrapImpl;

  factory AppBootstrap.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppBootstrap(
      authUserId: jsonSerialization['authUserId'] as String,
      profileCompleted: jsonSerialization['profileCompleted'] as bool,
      preferredLocale: jsonSerialization['preferredLocale'] as String,
      nickname: jsonSerialization['nickname'] as String?,
      countryCode: jsonSerialization['countryCode'] as String?,
    );
  }

  final String authUserId;

  final bool profileCompleted;

  final String preferredLocale;

  final String? nickname;

  final String? countryCode;

  /// Returns a shallow copy of this [AppBootstrap]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppBootstrap copyWith({
    String? authUserId,
    bool? profileCompleted,
    String? preferredLocale,
    String? nickname,
    String? countryCode,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is AppBootstrap &&
            (identical(
                  other.authUserId,
                  authUserId,
                ) ||
                other.authUserId == authUserId) &&
            (identical(
                  other.profileCompleted,
                  profileCompleted,
                ) ||
                other.profileCompleted == profileCompleted) &&
            (identical(
                  other.preferredLocale,
                  preferredLocale,
                ) ||
                other.preferredLocale == preferredLocale) &&
            (identical(
                  other.nickname,
                  nickname,
                ) ||
                other.nickname == nickname) &&
            (identical(
                  other.countryCode,
                  countryCode,
                ) ||
                other.countryCode == countryCode);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      authUserId,
      profileCompleted,
      preferredLocale,
      nickname,
      countryCode,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppBootstrap',
      'authUserId': authUserId,
      'profileCompleted': profileCompleted,
      'preferredLocale': preferredLocale,
      if (nickname != null) 'nickname': nickname,
      if (countryCode != null) 'countryCode': countryCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppBootstrap',
      'authUserId': authUserId,
      'profileCompleted': profileCompleted,
      'preferredLocale': preferredLocale,
      if (nickname != null) 'nickname': nickname,
      if (countryCode != null) 'countryCode': countryCode,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppBootstrapImpl extends AppBootstrap {
  const _AppBootstrapImpl({
    required String authUserId,
    required bool profileCompleted,
    required String preferredLocale,
    String? nickname,
    String? countryCode,
  }) : super._(
         authUserId: authUserId,
         profileCompleted: profileCompleted,
         preferredLocale: preferredLocale,
         nickname: nickname,
         countryCode: countryCode,
       );

  /// Returns a shallow copy of this [AppBootstrap]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppBootstrap copyWith({
    String? authUserId,
    bool? profileCompleted,
    String? preferredLocale,
    Object? nickname = _Undefined,
    Object? countryCode = _Undefined,
  }) {
    return AppBootstrap(
      authUserId: authUserId ?? this.authUserId,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      preferredLocale: preferredLocale ?? this.preferredLocale,
      nickname: nickname is String? ? nickname : this.nickname,
      countryCode: countryCode is String? ? countryCode : this.countryCode,
    );
  }
}
