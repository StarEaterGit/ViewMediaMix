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
import 'package:view_media_mix_server/src/generated/protocol.dart' as _i2;

abstract class AppApiException
    implements
        _i1.SerializableException,
        _i1.SerializableModel,
        _i1.ProtocolSerialization {
  AppApiException._({
    required this.code,
    required this.messageKey,
    this.params,
  });

  factory AppApiException({
    required String code,
    required String messageKey,
    Map<String, String>? params,
  }) = _AppApiExceptionImpl;

  factory AppApiException.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppApiException(
      code: jsonSerialization['code'] as String,
      messageKey: jsonSerialization['messageKey'] as String,
      params: jsonSerialization['params'] == null
          ? null
          : _i2.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['params'],
            ),
    );
  }

  String code;

  String messageKey;

  Map<String, String>? params;

  /// Returns a shallow copy of this [AppApiException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppApiException copyWith({
    String? code,
    String? messageKey,
    Map<String, String>? params,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppApiException',
      'code': code,
      'messageKey': messageKey,
      if (params != null) 'params': params?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppApiException',
      'code': code,
      'messageKey': messageKey,
      if (params != null) 'params': params?.toJson(),
    };
  }

  @override
  String toString() {
    return 'AppApiException(code: $code, messageKey: $messageKey, params: $params)';
  }
}

class _Undefined {}

class _AppApiExceptionImpl extends AppApiException {
  _AppApiExceptionImpl({
    required String code,
    required String messageKey,
    Map<String, String>? params,
  }) : super._(
         code: code,
         messageKey: messageKey,
         params: params,
       );

  /// Returns a shallow copy of this [AppApiException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppApiException copyWith({
    String? code,
    String? messageKey,
    Object? params = _Undefined,
  }) {
    return AppApiException(
      code: code ?? this.code,
      messageKey: messageKey ?? this.messageKey,
      params: params is Map<String, String>?
          ? params
          : this.params?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
    );
  }
}
