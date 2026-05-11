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
import 'dart:async' as _i2;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_chat_bootstrap_dto.dart'
    as _i3;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_chat_response.dart'
    as _i4;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_chat_request.dart'
    as _i5;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_similar_media_response_dto.dart'
    as _i6;
import 'package:view_media_mix_client/src/protocol/ai/dto/save_ai_chat_result_request.dart'
    as _i7;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_provider_settings_bundle.dart'
    as _i8;
import 'package:view_media_mix_client/src/protocol/ai/dto/ai_provider_config_dto.dart'
    as _i9;
import 'package:view_media_mix_client/src/protocol/ai/dto/save_ai_provider_config_request.dart'
    as _i10;
import 'package:view_media_mix_client/src/protocol/ai/dto/delete_ai_provider_config_request.dart'
    as _i11;
import 'package:view_media_mix_client/src/protocol/ai/dto/test_ai_provider_config_result_dto.dart'
    as _i12;
import 'package:view_media_mix_client/src/protocol/ai/dto/test_ai_provider_config_request.dart'
    as _i13;
import 'package:view_media_mix_client/src/protocol/shared/app_bootstrap.dart'
    as _i14;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i15;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i16;
import 'package:view_media_mix_client/src/protocol/shared/home_feed_dto.dart'
    as _i17;
import 'package:view_media_mix_client/src/protocol/catalog/dto/library_overview_dto.dart'
    as _i18;
import 'package:view_media_mix_client/src/protocol/catalog/dto/library_media_page_dto.dart'
    as _i19;
import 'package:view_media_mix_client/src/protocol/shared/media_comments_page_dto.dart'
    as _i20;
import 'package:view_media_mix_client/src/protocol/shared/create_media_comment_request.dart'
    as _i21;
import 'package:view_media_mix_client/src/protocol/shared/update_media_comment_request.dart'
    as _i22;
import 'package:view_media_mix_client/src/protocol/shared/media_detail_dto.dart'
    as _i23;
import 'package:view_media_mix_client/src/protocol/catalog/dto/set_media_rating_request.dart'
    as _i24;
import 'package:view_media_mix_client/src/protocol/catalog/dto/toggle_favorite_request.dart'
    as _i25;
import 'package:view_media_mix_client/src/protocol/catalog/dto/mark_viewed_request.dart'
    as _i26;
import 'package:view_media_mix_client/src/protocol/catalog/dto/set_media_visibility_request.dart'
    as _i27;
import 'package:view_media_mix_client/src/protocol/shared/current_user_profile.dart'
    as _i28;
import 'package:view_media_mix_client/src/protocol/user_profile/complete_profile_request.dart'
    as _i29;
import 'package:view_media_mix_client/src/protocol/user_profile/dto/profile_overview.dart'
    as _i30;
import 'package:view_media_mix_client/src/protocol/user_profile/dto/user_preferences.dart'
    as _i31;
import 'package:view_media_mix_client/src/protocol/user_profile/dto/update_user_preferences_request.dart'
    as _i32;
import 'package:view_media_mix_client/src/protocol/user_profile/dto/profile_media_page.dart'
    as _i33;
import 'package:view_media_mix_client/src/protocol/recommendation/dto/recommendation_config.dart'
    as _i34;
import 'package:view_media_mix_client/src/protocol/recommendation/dto/recommendation_feed.dart'
    as _i35;
import 'package:view_media_mix_client/src/protocol/recommendation/dto/recommendation_feed_request.dart'
    as _i36;
import 'package:view_media_mix_client/src/protocol/recommendation/dto/recommendation_swipe_request.dart'
    as _i37;
import 'package:view_media_mix_client/src/protocol/recommendation/dto/recommendation_rate_request.dart'
    as _i38;
import 'package:view_media_mix_client/src/protocol/search/media_search_filters_dto.dart'
    as _i39;
import 'package:view_media_mix_client/src/protocol/search/media_search_page_dto.dart'
    as _i40;
import 'package:view_media_mix_client/src/protocol/search/media_search_request.dart'
    as _i41;
import 'package:view_media_mix_client/src/protocol/catalog/dto/library_bucket_dto.dart'
    as _i42;
import 'package:view_media_mix_client/src/protocol/catalog/dto/add_media_to_list_request.dart'
    as _i43;
import 'package:view_media_mix_client/src/protocol/catalog/dto/remove_media_from_list_request.dart'
    as _i44;
import 'package:view_media_mix_client/src/protocol/shared/create_user_list_request.dart'
    as _i45;
import 'package:view_media_mix_client/src/protocol/shared/rename_user_list_request.dart'
    as _i46;
import 'package:view_media_mix_client/src/protocol/shared/delete_user_list_request.dart'
    as _i47;
import 'dart:typed_data' as _i48;
import 'package:view_media_mix_client/src/protocol/greeting.dart' as _i49;
import 'package:serverpod_admin_client/serverpod_admin_client.dart' as _i50;
import 'protocol.dart' as _i51;

/// {@category Endpoint}
class EndpointAiAssistant extends _i1.EndpointRef {
  EndpointAiAssistant(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'aiAssistant';

  _i2.Future<_i3.AiChatBootstrapDto> getBootstrap({String? locale}) =>
      caller.callServerEndpoint<_i3.AiChatBootstrapDto>(
        'aiAssistant',
        'getBootstrap',
        {'locale': locale},
      );

  _i2.Future<_i4.AiChatResponse> chat(
    _i5.AiChatRequest input, {
    String? locale,
  }) => caller.callServerEndpoint<_i4.AiChatResponse>(
    'aiAssistant',
    'chat',
    {
      'input': input,
      'locale': locale,
    },
  );

  _i2.Future<_i6.AiSimilarMediaResponseDto> getSimilarMedia(
    String mediaId, {
    String? locale,
  }) => caller.callServerEndpoint<_i6.AiSimilarMediaResponseDto>(
    'aiAssistant',
    'getSimilarMedia',
    {
      'mediaId': mediaId,
      'locale': locale,
    },
  );

  _i2.Future<void> saveResultAsList(_i7.SaveAiChatResultRequest input) =>
      caller.callServerEndpoint<void>(
        'aiAssistant',
        'saveResultAsList',
        {'input': input},
      );
}

/// {@category Endpoint}
class EndpointAiSettings extends _i1.EndpointRef {
  EndpointAiSettings(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'aiSettings';

  _i2.Future<_i8.AiProviderSettingsBundle> getSettings() =>
      caller.callServerEndpoint<_i8.AiProviderSettingsBundle>(
        'aiSettings',
        'getSettings',
        {},
      );

  _i2.Future<_i9.AiProviderConfigDto> saveConfig(
    _i10.SaveAiProviderConfigRequest input,
  ) => caller.callServerEndpoint<_i9.AiProviderConfigDto>(
    'aiSettings',
    'saveConfig',
    {'input': input},
  );

  _i2.Future<void> deleteConfig(_i11.DeleteAiProviderConfigRequest input) =>
      caller.callServerEndpoint<void>(
        'aiSettings',
        'deleteConfig',
        {'input': input},
      );

  _i2.Future<_i12.TestAiProviderConfigResultDto> testConfig(
    _i13.TestAiProviderConfigRequest input,
  ) => caller.callServerEndpoint<_i12.TestAiProviderConfigResultDto>(
    'aiSettings',
    'testConfig',
    {'input': input},
  );
}

/// {@category Endpoint}
class EndpointAppBootstrap extends _i1.EndpointRef {
  EndpointAppBootstrap(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'appBootstrap';

  _i2.Future<_i14.AppBootstrap> get() =>
      caller.callServerEndpoint<_i14.AppBootstrap>(
        'appBootstrap',
        'get',
        {},
      );
}

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i15.EndpointEmailIdpBase {
  EndpointEmailIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<_i16.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i16.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i2.Future<_i1.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i2.Future<String> verifyRegistrationCode({
    required _i1.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i2.Future<_i16.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i16.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i2.Future<_i1.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i2.Future<String> verifyPasswordResetCode({
    required _i1.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );
}

/// {@category Endpoint}
class EndpointGoogleIdp extends _i15.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  /// Validates a Google ID token and either logs in the associated user or
  /// creates a new user account if the Google account ID is not yet known.
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _i2.Future<_i16.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_i16.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );
}

/// {@category Endpoint}
class EndpointHomeFeed extends _i1.EndpointRef {
  EndpointHomeFeed(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'homeFeed';

  _i2.Future<_i17.HomeFeedDto> get({String? locale}) =>
      caller.callServerEndpoint<_i17.HomeFeedDto>(
        'homeFeed',
        'get',
        {'locale': locale},
      );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i16.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i2.Future<_i16.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i16.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// {@category Endpoint}
class EndpointLibrary extends _i1.EndpointRef {
  EndpointLibrary(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'library';

  _i2.Future<_i18.LibraryOverviewDto> getOverview({String? locale}) =>
      caller.callServerEndpoint<_i18.LibraryOverviewDto>(
        'library',
        'getOverview',
        {'locale': locale},
      );

  _i2.Future<_i19.LibraryMediaPageDto> getFavoritesItems({
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i19.LibraryMediaPageDto>(
    'library',
    'getFavoritesItems',
    {
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<_i19.LibraryMediaPageDto> getUserListItems(
    String listId, {
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i19.LibraryMediaPageDto>(
    'library',
    'getUserListItems',
    {
      'listId': listId,
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<_i19.LibraryMediaPageDto> getRatedItems(
    int score, {
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i19.LibraryMediaPageDto>(
    'library',
    'getRatedItems',
    {
      'score': score,
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<_i19.LibraryMediaPageDto> getItemsByType(
    String mediaTypeCode, {
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i19.LibraryMediaPageDto>(
    'library',
    'getItemsByType',
    {
      'mediaTypeCode': mediaTypeCode,
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<String> getFavoritesShareText({String? locale}) =>
      caller.callServerEndpoint<String>(
        'library',
        'getFavoritesShareText',
        {'locale': locale},
      );

  _i2.Future<String> getUserListShareText(
    String listId, {
    String? locale,
  }) => caller.callServerEndpoint<String>(
    'library',
    'getUserListShareText',
    {
      'listId': listId,
      'locale': locale,
    },
  );
}

/// {@category Endpoint}
class EndpointMediaComment extends _i1.EndpointRef {
  EndpointMediaComment(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mediaComment';

  _i2.Future<_i20.MediaCommentsPageDto> getComments(
    String mediaId, {
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i20.MediaCommentsPageDto>(
    'mediaComment',
    'getComments',
    {
      'mediaId': mediaId,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<void> createComment(_i21.CreateMediaCommentRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaComment',
        'createComment',
        {'input': input},
      );

  _i2.Future<void> updateComment(_i22.UpdateMediaCommentRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaComment',
        'updateComment',
        {'input': input},
      );

  _i2.Future<void> deleteComment(String commentId) =>
      caller.callServerEndpoint<void>(
        'mediaComment',
        'deleteComment',
        {'commentId': commentId},
      );
}

/// {@category Endpoint}
class EndpointMediaDetail extends _i1.EndpointRef {
  EndpointMediaDetail(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mediaDetail';

  _i2.Future<_i23.MediaDetailDto> getById(
    String mediaId, {
    String? locale,
  }) => caller.callServerEndpoint<_i23.MediaDetailDto>(
    'mediaDetail',
    'getById',
    {
      'mediaId': mediaId,
      'locale': locale,
    },
  );
}

/// {@category Endpoint}
class EndpointMediaRating extends _i1.EndpointRef {
  EndpointMediaRating(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mediaRating';

  _i2.Future<void> setRating(_i24.SetMediaRatingRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaRating',
        'setRating',
        {'input': input},
      );
}

/// {@category Endpoint}
class EndpointMediaState extends _i1.EndpointRef {
  EndpointMediaState(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mediaState';

  _i2.Future<void> toggleFavorite(_i25.ToggleFavoriteRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaState',
        'toggleFavorite',
        {'input': input},
      );

  _i2.Future<void> markViewed(_i26.MarkViewedRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaState',
        'markViewed',
        {'input': input},
      );

  _i2.Future<void> setVisibility(_i27.SetMediaVisibilityRequest input) =>
      caller.callServerEndpoint<void>(
        'mediaState',
        'setVisibility',
        {'input': input},
      );
}

/// {@category Endpoint}
class EndpointNickname extends _i1.EndpointRef {
  EndpointNickname(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'nickname';

  _i2.Future<bool> isAvailable(String nickname) =>
      caller.callServerEndpoint<bool>(
        'nickname',
        'isAvailable',
        {'nickname': nickname},
      );
}

/// {@category Endpoint}
class EndpointProfile extends _i1.EndpointRef {
  EndpointProfile(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _i2.Future<_i28.CurrentUserProfile> getMyProfile() =>
      caller.callServerEndpoint<_i28.CurrentUserProfile>(
        'profile',
        'getMyProfile',
        {},
      );

  _i2.Future<_i28.CurrentUserProfile> completeProfile(
    _i29.CompleteProfileRequest input,
  ) => caller.callServerEndpoint<_i28.CurrentUserProfile>(
    'profile',
    'completeProfile',
    {'input': input},
  );
}

/// {@category Endpoint}
class EndpointProfileHub extends _i1.EndpointRef {
  EndpointProfileHub(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profileHub';

  _i2.Future<_i30.ProfileOverviewDto> getOverview() =>
      caller.callServerEndpoint<_i30.ProfileOverviewDto>(
        'profileHub',
        'getOverview',
        {},
      );

  _i2.Future<_i31.UserPreferencesDto> updateSettings(
    _i32.UpdateUserPreferencesRequest input,
  ) => caller.callServerEndpoint<_i31.UserPreferencesDto>(
    'profileHub',
    'updateSettings',
    {'input': input},
  );

  _i2.Future<_i33.ProfileMediaPageDto> getHiddenItems({
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i33.ProfileMediaPageDto>(
    'profileHub',
    'getHiddenItems',
    {
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<_i33.ProfileMediaPageDto> getHistoryItems({
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i33.ProfileMediaPageDto>(
    'profileHub',
    'getHistoryItems',
    {
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );

  _i2.Future<_i33.ProfileMediaPageDto> getExcludedItems({
    String? locale,
    required int offset,
    required int limit,
  }) => caller.callServerEndpoint<_i33.ProfileMediaPageDto>(
    'profileHub',
    'getExcludedItems',
    {
      'locale': locale,
      'offset': offset,
      'limit': limit,
    },
  );
}

/// {@category Endpoint}
class EndpointRecommendation extends _i1.EndpointRef {
  EndpointRecommendation(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recommendation';

  _i2.Future<_i34.RecommendationConfigDto> getConfig({String? locale}) =>
      caller.callServerEndpoint<_i34.RecommendationConfigDto>(
        'recommendation',
        'getConfig',
        {'locale': locale},
      );

  _i2.Future<_i35.RecommendationFeedDto> getFeed(
    _i36.RecommendationFeedRequest input, {
    String? locale,
  }) => caller.callServerEndpoint<_i35.RecommendationFeedDto>(
    'recommendation',
    'getFeed',
    {
      'input': input,
      'locale': locale,
    },
  );

  _i2.Future<void> dismiss(_i37.RecommendationSwipeRequest input) =>
      caller.callServerEndpoint<void>(
        'recommendation',
        'dismiss',
        {'input': input},
      );

  _i2.Future<void> rate(_i38.RecommendationRateRequest input) =>
      caller.callServerEndpoint<void>(
        'recommendation',
        'rate',
        {'input': input},
      );

  _i2.Future<void> clearAll() => caller.callServerEndpoint<void>(
    'recommendation',
    'clearAll',
    {},
  );
}

/// {@category Endpoint}
class EndpointSearch extends _i1.EndpointRef {
  EndpointSearch(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'search';

  _i2.Future<_i39.MediaSearchFiltersDto> getFilters({String? locale}) =>
      caller.callServerEndpoint<_i39.MediaSearchFiltersDto>(
        'search',
        'getFilters',
        {'locale': locale},
      );

  _i2.Future<_i40.MediaSearchPageDto> search(
    _i41.MediaSearchRequest input, {
    String? locale,
  }) => caller.callServerEndpoint<_i40.MediaSearchPageDto>(
    'search',
    'search',
    {
      'input': input,
      'locale': locale,
    },
  );
}

/// {@category Endpoint}
class EndpointUserList extends _i1.EndpointRef {
  EndpointUserList(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userList';

  _i2.Future<List<_i42.LibraryBucketDto>> getMyLists() =>
      caller.callServerEndpoint<List<_i42.LibraryBucketDto>>(
        'userList',
        'getMyLists',
        {},
      );

  _i2.Future<void> addMedia(_i43.AddMediaToListRequest input) =>
      caller.callServerEndpoint<void>(
        'userList',
        'addMedia',
        {'input': input},
      );

  _i2.Future<void> removeMedia(_i44.RemoveMediaFromListRequest input) =>
      caller.callServerEndpoint<void>(
        'userList',
        'removeMedia',
        {'input': input},
      );

  _i2.Future<void> createUserList(_i45.CreateUserListRequest input) =>
      caller.callServerEndpoint<void>(
        'userList',
        'createUserList',
        {'input': input},
      );

  _i2.Future<void> renameUserList(_i46.RenameUserListRequest input) =>
      caller.callServerEndpoint<void>(
        'userList',
        'renameUserList',
        {'input': input},
      );

  _i2.Future<void> deleteUserList(_i47.DeleteUserListRequest input) =>
      caller.callServerEndpoint<void>(
        'userList',
        'deleteUserList',
        {'input': input},
      );
}

/// {@category Endpoint}
class EndpointUserProfileEdit extends _i16.EndpointUserProfileEditBase {
  EndpointUserProfileEdit(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfileEdit';

  /// Removes the user's uploaded image, setting it to null.
  ///
  /// The client should handle displaying a placeholder for users without images.
  @override
  _i2.Future<_i16.UserProfileModel> removeUserImage() =>
      caller.callServerEndpoint<_i16.UserProfileModel>(
        'userProfileEdit',
        'removeUserImage',
        {},
      );

  /// Sets a new user image for the signed in user.
  @override
  _i2.Future<_i16.UserProfileModel> setUserImage(_i48.ByteData image) =>
      caller.callServerEndpoint<_i16.UserProfileModel>(
        'userProfileEdit',
        'setUserImage',
        {'image': image},
      );

  /// Changes the name of a user.
  @override
  _i2.Future<_i16.UserProfileModel> changeUserName(String? userName) =>
      caller.callServerEndpoint<_i16.UserProfileModel>(
        'userProfileEdit',
        'changeUserName',
        {'userName': userName},
      );

  /// Changes the full name of a user.
  @override
  _i2.Future<_i16.UserProfileModel> changeFullName(String? fullName) =>
      caller.callServerEndpoint<_i16.UserProfileModel>(
        'userProfileEdit',
        'changeFullName',
        {'fullName': fullName},
      );

  /// Returns the user profile of the current user.
  @override
  _i2.Future<_i16.UserProfileModel> get() =>
      caller.callServerEndpoint<_i16.UserProfileModel>(
        'userProfileEdit',
        'get',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i49.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i49.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i15.Caller(client);
    serverpod_admin = _i50.Caller(client);
    serverpod_auth_core = _i16.Caller(client);
  }

  late final _i15.Caller serverpod_auth_idp;

  late final _i50.Caller serverpod_admin;

  late final _i16.Caller serverpod_auth_core;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i51.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    aiAssistant = EndpointAiAssistant(this);
    aiSettings = EndpointAiSettings(this);
    appBootstrap = EndpointAppBootstrap(this);
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    homeFeed = EndpointHomeFeed(this);
    jwtRefresh = EndpointJwtRefresh(this);
    library = EndpointLibrary(this);
    mediaComment = EndpointMediaComment(this);
    mediaDetail = EndpointMediaDetail(this);
    mediaRating = EndpointMediaRating(this);
    mediaState = EndpointMediaState(this);
    nickname = EndpointNickname(this);
    profile = EndpointProfile(this);
    profileHub = EndpointProfileHub(this);
    recommendation = EndpointRecommendation(this);
    search = EndpointSearch(this);
    userList = EndpointUserList(this);
    userProfileEdit = EndpointUserProfileEdit(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointAiAssistant aiAssistant;

  late final EndpointAiSettings aiSettings;

  late final EndpointAppBootstrap appBootstrap;

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointHomeFeed homeFeed;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointLibrary library;

  late final EndpointMediaComment mediaComment;

  late final EndpointMediaDetail mediaDetail;

  late final EndpointMediaRating mediaRating;

  late final EndpointMediaState mediaState;

  late final EndpointNickname nickname;

  late final EndpointProfile profile;

  late final EndpointProfileHub profileHub;

  late final EndpointRecommendation recommendation;

  late final EndpointSearch search;

  late final EndpointUserList userList;

  late final EndpointUserProfileEdit userProfileEdit;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'aiAssistant': aiAssistant,
    'aiSettings': aiSettings,
    'appBootstrap': appBootstrap,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'homeFeed': homeFeed,
    'jwtRefresh': jwtRefresh,
    'library': library,
    'mediaComment': mediaComment,
    'mediaDetail': mediaDetail,
    'mediaRating': mediaRating,
    'mediaState': mediaState,
    'nickname': nickname,
    'profile': profile,
    'profileHub': profileHub,
    'recommendation': recommendation,
    'search': search,
    'userList': userList,
    'userProfileEdit': userProfileEdit,
    'greeting': greeting,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_admin': modules.serverpod_admin,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
