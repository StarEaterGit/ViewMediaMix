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
import 'greeting.dart' as _i2;
import 'shared/app_api_exception.dart' as _i3;
import 'shared/app_bootstrap.dart' as _i4;
import 'shared/current_user_profile.dart' as _i5;
import 'shared/home_feed_dto.dart' as _i6;
import 'shared/home_media_card_dto.dart' as _i7;
import 'shared/home_section_dto.dart' as _i8;
import 'shared/user_settings_dto.dart' as _i9;
import 'user_profile/complete_profile_request.dart' as _i10;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i11;
import 'package:serverpod_admin_client/serverpod_admin_client.dart' as _i12;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i13;
export 'greeting.dart';
export 'shared/app_api_exception.dart';
export 'shared/app_bootstrap.dart';
export 'shared/current_user_profile.dart';
export 'shared/home_feed_dto.dart';
export 'shared/home_media_card_dto.dart';
export 'shared/home_section_dto.dart';
export 'shared/user_settings_dto.dart';
export 'user_profile/complete_profile_request.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.AppApiException) {
      return _i3.AppApiException.fromJson(data) as T;
    }
    if (t == _i4.AppBootstrap) {
      return _i4.AppBootstrap.fromJson(data) as T;
    }
    if (t == _i5.CurrentUserProfile) {
      return _i5.CurrentUserProfile.fromJson(data) as T;
    }
    if (t == _i6.HomeFeedDto) {
      return _i6.HomeFeedDto.fromJson(data) as T;
    }
    if (t == _i7.HomeMediaCardDto) {
      return _i7.HomeMediaCardDto.fromJson(data) as T;
    }
    if (t == _i8.HomeSectionDto) {
      return _i8.HomeSectionDto.fromJson(data) as T;
    }
    if (t == _i9.UserSettingsDto) {
      return _i9.UserSettingsDto.fromJson(data) as T;
    }
    if (t == _i10.CompleteProfileRequest) {
      return _i10.CompleteProfileRequest.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AppApiException?>()) {
      return (data != null ? _i3.AppApiException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AppBootstrap?>()) {
      return (data != null ? _i4.AppBootstrap.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.CurrentUserProfile?>()) {
      return (data != null ? _i5.CurrentUserProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.HomeFeedDto?>()) {
      return (data != null ? _i6.HomeFeedDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.HomeMediaCardDto?>()) {
      return (data != null ? _i7.HomeMediaCardDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.HomeSectionDto?>()) {
      return (data != null ? _i8.HomeSectionDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.UserSettingsDto?>()) {
      return (data != null ? _i9.UserSettingsDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.CompleteProfileRequest?>()) {
      return (data != null ? _i10.CompleteProfileRequest.fromJson(data) : null)
          as T;
    }
    if (t == List<_i8.HomeSectionDto>) {
      return (data as List)
              .map((e) => deserialize<_i8.HomeSectionDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i7.HomeMediaCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i7.HomeMediaCardDto>(e))
              .toList()
          as T;
    }
    try {
      return _i11.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i12.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i13.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Greeting => 'Greeting',
      _i3.AppApiException => 'AppApiException',
      _i4.AppBootstrap => 'AppBootstrap',
      _i5.CurrentUserProfile => 'CurrentUserProfile',
      _i6.HomeFeedDto => 'HomeFeedDto',
      _i7.HomeMediaCardDto => 'HomeMediaCardDto',
      _i8.HomeSectionDto => 'HomeSectionDto',
      _i9.UserSettingsDto => 'UserSettingsDto',
      _i10.CompleteProfileRequest => 'CompleteProfileRequest',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'view_media_mix.',
        '',
      );
    }

    switch (data) {
      case _i2.Greeting():
        return 'Greeting';
      case _i3.AppApiException():
        return 'AppApiException';
      case _i4.AppBootstrap():
        return 'AppBootstrap';
      case _i5.CurrentUserProfile():
        return 'CurrentUserProfile';
      case _i6.HomeFeedDto():
        return 'HomeFeedDto';
      case _i7.HomeMediaCardDto():
        return 'HomeMediaCardDto';
      case _i8.HomeSectionDto():
        return 'HomeSectionDto';
      case _i9.UserSettingsDto():
        return 'UserSettingsDto';
      case _i10.CompleteProfileRequest():
        return 'CompleteProfileRequest';
    }
    className = _i11.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i12.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_admin.$className';
    }
    className = _i13.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_i3.AppApiException>(data['data']);
    }
    if (dataClassName == 'AppBootstrap') {
      return deserialize<_i4.AppBootstrap>(data['data']);
    }
    if (dataClassName == 'CurrentUserProfile') {
      return deserialize<_i5.CurrentUserProfile>(data['data']);
    }
    if (dataClassName == 'HomeFeedDto') {
      return deserialize<_i6.HomeFeedDto>(data['data']);
    }
    if (dataClassName == 'HomeMediaCardDto') {
      return deserialize<_i7.HomeMediaCardDto>(data['data']);
    }
    if (dataClassName == 'HomeSectionDto') {
      return deserialize<_i8.HomeSectionDto>(data['data']);
    }
    if (dataClassName == 'UserSettingsDto') {
      return deserialize<_i9.UserSettingsDto>(data['data']);
    }
    if (dataClassName == 'CompleteProfileRequest') {
      return deserialize<_i10.CompleteProfileRequest>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i11.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_admin.')) {
      data['className'] = dataClassName.substring(16);
      return _i12.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i13.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
