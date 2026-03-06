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

abstract class CompleteProfileRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CompleteProfileRequest._({
    required this.nickname,
    required this.countryCode,
    required this.birthDate,
    this.preferredLocale,
  });

  factory CompleteProfileRequest({
    required String nickname,
    required String countryCode,
    required DateTime birthDate,
    String? preferredLocale,
  }) = _CompleteProfileRequestImpl;

  factory CompleteProfileRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CompleteProfileRequest(
      nickname: jsonSerialization['nickname'] as String,
      countryCode: jsonSerialization['countryCode'] as String,
      birthDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['birthDate'],
      ),
      preferredLocale: jsonSerialization['preferredLocale'] as String?,
    );
  }

  String nickname;

  String countryCode;

  DateTime birthDate;

  String? preferredLocale;

  /// Returns a shallow copy of this [CompleteProfileRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CompleteProfileRequest copyWith({
    String? nickname,
    String? countryCode,
    DateTime? birthDate,
    String? preferredLocale,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CompleteProfileRequest',
      'nickname': nickname,
      'countryCode': countryCode,
      'birthDate': birthDate.toJson(),
      if (preferredLocale != null) 'preferredLocale': preferredLocale,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CompleteProfileRequest',
      'nickname': nickname,
      'countryCode': countryCode,
      'birthDate': birthDate.toJson(),
      if (preferredLocale != null) 'preferredLocale': preferredLocale,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CompleteProfileRequestImpl extends CompleteProfileRequest {
  _CompleteProfileRequestImpl({
    required String nickname,
    required String countryCode,
    required DateTime birthDate,
    String? preferredLocale,
  }) : super._(
         nickname: nickname,
         countryCode: countryCode,
         birthDate: birthDate,
         preferredLocale: preferredLocale,
       );

  /// Returns a shallow copy of this [CompleteProfileRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CompleteProfileRequest copyWith({
    String? nickname,
    String? countryCode,
    DateTime? birthDate,
    Object? preferredLocale = _Undefined,
  }) {
    return CompleteProfileRequest(
      nickname: nickname ?? this.nickname,
      countryCode: countryCode ?? this.countryCode,
      birthDate: birthDate ?? this.birthDate,
      preferredLocale: preferredLocale is String?
          ? preferredLocale
          : this.preferredLocale,
    );
  }
}
