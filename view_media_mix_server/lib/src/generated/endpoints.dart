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
import '../endpoints/ai_assistant_endpoint.dart' as _i2;
import '../endpoints/ai_settings_endpoint.dart' as _i3;
import '../endpoints/app_bootstrap_endpoint.dart' as _i4;
import '../endpoints/email_idp_endpoint.dart' as _i5;
import '../endpoints/google_idp_endpoint.dart' as _i6;
import '../endpoints/home_feed_endpoint.dart' as _i7;
import '../endpoints/jwt_refresh_endpoint.dart' as _i8;
import '../endpoints/library_endpoint.dart' as _i9;
import '../endpoints/media_comment_endpoint.dart' as _i10;
import '../endpoints/media_detail_endpoint.dart' as _i11;
import '../endpoints/media_rating_endpoint.dart' as _i12;
import '../endpoints/media_state_endpoint.dart' as _i13;
import '../endpoints/nickname_endpoint.dart' as _i14;
import '../endpoints/profile_endpoint.dart' as _i15;
import '../endpoints/profile_hub_endpoint.dart' as _i16;
import '../endpoints/recommendation_endpoint.dart' as _i17;
import '../endpoints/search_endpoint.dart' as _i18;
import '../endpoints/user_list_endpoint.dart' as _i19;
import '../endpoints/user_profile_edit_endpoint.dart' as _i20;
import '../greeting_endpoint.dart' as _i21;
import 'package:view_media_mix_server/src/generated/ai/dto/ai_chat_request.dart'
    as _i22;
import 'package:view_media_mix_server/src/generated/ai/dto/save_ai_chat_result_request.dart'
    as _i23;
import 'package:view_media_mix_server/src/generated/ai/dto/save_ai_provider_config_request.dart'
    as _i24;
import 'package:view_media_mix_server/src/generated/ai/dto/delete_ai_provider_config_request.dart'
    as _i25;
import 'package:view_media_mix_server/src/generated/ai/dto/test_ai_provider_config_request.dart'
    as _i26;
import 'package:view_media_mix_server/src/generated/shared/create_media_comment_request.dart'
    as _i27;
import 'package:view_media_mix_server/src/generated/shared/update_media_comment_request.dart'
    as _i28;
import 'package:view_media_mix_server/src/generated/catalog/dto/set_media_rating_request.dart'
    as _i29;
import 'package:view_media_mix_server/src/generated/catalog/dto/toggle_favorite_request.dart'
    as _i30;
import 'package:view_media_mix_server/src/generated/catalog/dto/mark_viewed_request.dart'
    as _i31;
import 'package:view_media_mix_server/src/generated/catalog/dto/set_media_visibility_request.dart'
    as _i32;
import 'package:view_media_mix_server/src/generated/user_profile/complete_profile_request.dart'
    as _i33;
import 'package:view_media_mix_server/src/generated/user_profile/dto/update_user_preferences_request.dart'
    as _i34;
import 'package:view_media_mix_server/src/generated/recommendation/dto/recommendation_feed_request.dart'
    as _i35;
import 'package:view_media_mix_server/src/generated/recommendation/dto/recommendation_swipe_request.dart'
    as _i36;
import 'package:view_media_mix_server/src/generated/recommendation/dto/recommendation_rate_request.dart'
    as _i37;
import 'package:view_media_mix_server/src/generated/search/media_search_request.dart'
    as _i38;
import 'package:view_media_mix_server/src/generated/catalog/dto/add_media_to_list_request.dart'
    as _i39;
import 'package:view_media_mix_server/src/generated/catalog/dto/remove_media_from_list_request.dart'
    as _i40;
import 'package:view_media_mix_server/src/generated/shared/create_user_list_request.dart'
    as _i41;
import 'package:view_media_mix_server/src/generated/shared/rename_user_list_request.dart'
    as _i42;
import 'package:view_media_mix_server/src/generated/shared/delete_user_list_request.dart'
    as _i43;
import 'dart:typed_data' as _i44;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i45;
import 'package:serverpod_admin_server/serverpod_admin_server.dart' as _i46;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i47;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'aiAssistant': _i2.AiAssistantEndpoint()
        ..initialize(
          server,
          'aiAssistant',
          null,
        ),
      'aiSettings': _i3.AiSettingsEndpoint()
        ..initialize(
          server,
          'aiSettings',
          null,
        ),
      'appBootstrap': _i4.AppBootstrapEndpoint()
        ..initialize(
          server,
          'appBootstrap',
          null,
        ),
      'emailIdp': _i5.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _i6.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'homeFeed': _i7.HomeFeedEndpoint()
        ..initialize(
          server,
          'homeFeed',
          null,
        ),
      'jwtRefresh': _i8.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'library': _i9.LibraryEndpoint()
        ..initialize(
          server,
          'library',
          null,
        ),
      'mediaComment': _i10.MediaCommentEndpoint()
        ..initialize(
          server,
          'mediaComment',
          null,
        ),
      'mediaDetail': _i11.MediaDetailEndpoint()
        ..initialize(
          server,
          'mediaDetail',
          null,
        ),
      'mediaRating': _i12.MediaRatingEndpoint()
        ..initialize(
          server,
          'mediaRating',
          null,
        ),
      'mediaState': _i13.MediaStateEndpoint()
        ..initialize(
          server,
          'mediaState',
          null,
        ),
      'nickname': _i14.NicknameEndpoint()
        ..initialize(
          server,
          'nickname',
          null,
        ),
      'profile': _i15.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'profileHub': _i16.ProfileHubEndpoint()
        ..initialize(
          server,
          'profileHub',
          null,
        ),
      'recommendation': _i17.RecommendationEndpoint()
        ..initialize(
          server,
          'recommendation',
          null,
        ),
      'search': _i18.SearchEndpoint()
        ..initialize(
          server,
          'search',
          null,
        ),
      'userList': _i19.UserListEndpoint()
        ..initialize(
          server,
          'userList',
          null,
        ),
      'userProfileEdit': _i20.UserProfileEditEndpoint()
        ..initialize(
          server,
          'userProfileEdit',
          null,
        ),
      'greeting': _i21.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['aiAssistant'] = _i1.EndpointConnector(
      name: 'aiAssistant',
      endpoint: endpoints['aiAssistant']!,
      methodConnectors: {
        'getBootstrap': _i1.MethodConnector(
          name: 'getBootstrap',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiAssistant'] as _i2.AiAssistantEndpoint)
                  .getBootstrap(
                    session,
                    locale: params['locale'],
                  ),
        ),
        'chat': _i1.MethodConnector(
          name: 'chat',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i22.AiChatRequest>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['aiAssistant'] as _i2.AiAssistantEndpoint).chat(
                    session,
                    params['input'],
                    locale: params['locale'],
                  ),
        ),
        'getSimilarMedia': _i1.MethodConnector(
          name: 'getSimilarMedia',
          params: {
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiAssistant'] as _i2.AiAssistantEndpoint)
                  .getSimilarMedia(
                    session,
                    params['mediaId'],
                    locale: params['locale'],
                  ),
        ),
        'saveResultAsList': _i1.MethodConnector(
          name: 'saveResultAsList',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i23.SaveAiChatResultRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiAssistant'] as _i2.AiAssistantEndpoint)
                  .saveResultAsList(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['aiSettings'] = _i1.EndpointConnector(
      name: 'aiSettings',
      endpoint: endpoints['aiSettings']!,
      methodConnectors: {
        'getSettings': _i1.MethodConnector(
          name: 'getSettings',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiSettings'] as _i3.AiSettingsEndpoint)
                  .getSettings(session),
        ),
        'saveConfig': _i1.MethodConnector(
          name: 'saveConfig',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i24.SaveAiProviderConfigRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiSettings'] as _i3.AiSettingsEndpoint)
                  .saveConfig(
                    session,
                    params['input'],
                  ),
        ),
        'deleteConfig': _i1.MethodConnector(
          name: 'deleteConfig',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i25.DeleteAiProviderConfigRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiSettings'] as _i3.AiSettingsEndpoint)
                  .deleteConfig(
                    session,
                    params['input'],
                  ),
        ),
        'testConfig': _i1.MethodConnector(
          name: 'testConfig',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i26.TestAiProviderConfigRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['aiSettings'] as _i3.AiSettingsEndpoint)
                  .testConfig(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['appBootstrap'] = _i1.EndpointConnector(
      name: 'appBootstrap',
      endpoint: endpoints['appBootstrap']!,
      methodConnectors: {
        'get': _i1.MethodConnector(
          name: 'get',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appBootstrap'] as _i4.AppBootstrapEndpoint)
                  .get(session),
        ),
      },
    );
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
      },
    );
    connectors['googleIdp'] = _i1.EndpointConnector(
      name: 'googleIdp',
      endpoint: endpoints['googleIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'idToken': _i1.ParameterDescription(
              name: 'idToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'accessToken': _i1.ParameterDescription(
              name: 'accessToken',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['googleIdp'] as _i6.GoogleIdpEndpoint).login(
                    session,
                    idToken: params['idToken'],
                    accessToken: params['accessToken'],
                  ),
        ),
      },
    );
    connectors['homeFeed'] = _i1.EndpointConnector(
      name: 'homeFeed',
      endpoint: endpoints['homeFeed']!,
      methodConnectors: {
        'get': _i1.MethodConnector(
          name: 'get',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['homeFeed'] as _i7.HomeFeedEndpoint).get(
                session,
                locale: params['locale'],
              ),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i8.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['library'] = _i1.EndpointConnector(
      name: 'library',
      endpoint: endpoints['library']!,
      methodConnectors: {
        'getOverview': _i1.MethodConnector(
          name: 'getOverview',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['library'] as _i9.LibraryEndpoint).getOverview(
                    session,
                    locale: params['locale'],
                  ),
        ),
        'getFavoritesItems': _i1.MethodConnector(
          name: 'getFavoritesItems',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['library'] as _i9.LibraryEndpoint)
                  .getFavoritesItems(
                    session,
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getUserListItems': _i1.MethodConnector(
          name: 'getUserListItems',
          params: {
            'listId': _i1.ParameterDescription(
              name: 'listId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['library'] as _i9.LibraryEndpoint)
                  .getUserListItems(
                    session,
                    params['listId'],
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getRatedItems': _i1.MethodConnector(
          name: 'getRatedItems',
          params: {
            'score': _i1.ParameterDescription(
              name: 'score',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['library'] as _i9.LibraryEndpoint).getRatedItems(
                    session,
                    params['score'],
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getItemsByType': _i1.MethodConnector(
          name: 'getItemsByType',
          params: {
            'mediaTypeCode': _i1.ParameterDescription(
              name: 'mediaTypeCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['library'] as _i9.LibraryEndpoint).getItemsByType(
                    session,
                    params['mediaTypeCode'],
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getFavoritesShareText': _i1.MethodConnector(
          name: 'getFavoritesShareText',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['library'] as _i9.LibraryEndpoint)
                  .getFavoritesShareText(
                    session,
                    locale: params['locale'],
                  ),
        ),
        'getUserListShareText': _i1.MethodConnector(
          name: 'getUserListShareText',
          params: {
            'listId': _i1.ParameterDescription(
              name: 'listId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['library'] as _i9.LibraryEndpoint)
                  .getUserListShareText(
                    session,
                    params['listId'],
                    locale: params['locale'],
                  ),
        ),
      },
    );
    connectors['mediaComment'] = _i1.EndpointConnector(
      name: 'mediaComment',
      endpoint: endpoints['mediaComment']!,
      methodConnectors: {
        'getComments': _i1.MethodConnector(
          name: 'getComments',
          params: {
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mediaComment'] as _i10.MediaCommentEndpoint)
                      .getComments(
                        session,
                        params['mediaId'],
                        offset: params['offset'],
                        limit: params['limit'],
                      ),
        ),
        'createComment': _i1.MethodConnector(
          name: 'createComment',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i27.CreateMediaCommentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mediaComment'] as _i10.MediaCommentEndpoint)
                      .createComment(
                        session,
                        params['input'],
                      ),
        ),
        'updateComment': _i1.MethodConnector(
          name: 'updateComment',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i28.UpdateMediaCommentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mediaComment'] as _i10.MediaCommentEndpoint)
                      .updateComment(
                        session,
                        params['input'],
                      ),
        ),
        'deleteComment': _i1.MethodConnector(
          name: 'deleteComment',
          params: {
            'commentId': _i1.ParameterDescription(
              name: 'commentId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mediaComment'] as _i10.MediaCommentEndpoint)
                      .deleteComment(
                        session,
                        params['commentId'],
                      ),
        ),
      },
    );
    connectors['mediaDetail'] = _i1.EndpointConnector(
      name: 'mediaDetail',
      endpoint: endpoints['mediaDetail']!,
      methodConnectors: {
        'getById': _i1.MethodConnector(
          name: 'getById',
          params: {
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaDetail'] as _i11.MediaDetailEndpoint)
                  .getById(
                    session,
                    params['mediaId'],
                    locale: params['locale'],
                  ),
        ),
      },
    );
    connectors['mediaRating'] = _i1.EndpointConnector(
      name: 'mediaRating',
      endpoint: endpoints['mediaRating']!,
      methodConnectors: {
        'setRating': _i1.MethodConnector(
          name: 'setRating',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i29.SetMediaRatingRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaRating'] as _i12.MediaRatingEndpoint)
                  .setRating(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['mediaState'] = _i1.EndpointConnector(
      name: 'mediaState',
      endpoint: endpoints['mediaState']!,
      methodConnectors: {
        'toggleFavorite': _i1.MethodConnector(
          name: 'toggleFavorite',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i30.ToggleFavoriteRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i13.MediaStateEndpoint)
                  .toggleFavorite(
                    session,
                    params['input'],
                  ),
        ),
        'markViewed': _i1.MethodConnector(
          name: 'markViewed',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i31.MarkViewedRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i13.MediaStateEndpoint)
                  .markViewed(
                    session,
                    params['input'],
                  ),
        ),
        'setVisibility': _i1.MethodConnector(
          name: 'setVisibility',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i32.SetMediaVisibilityRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i13.MediaStateEndpoint)
                  .setVisibility(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['nickname'] = _i1.EndpointConnector(
      name: 'nickname',
      endpoint: endpoints['nickname']!,
      methodConnectors: {
        'isAvailable': _i1.MethodConnector(
          name: 'isAvailable',
          params: {
            'nickname': _i1.ParameterDescription(
              name: 'nickname',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['nickname'] as _i14.NicknameEndpoint).isAvailable(
                    session,
                    params['nickname'],
                  ),
        ),
      },
    );
    connectors['profile'] = _i1.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _i1.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i15.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'completeProfile': _i1.MethodConnector(
          name: 'completeProfile',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i33.CompleteProfileRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i15.ProfileEndpoint)
                  .completeProfile(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['profileHub'] = _i1.EndpointConnector(
      name: 'profileHub',
      endpoint: endpoints['profileHub']!,
      methodConnectors: {
        'getOverview': _i1.MethodConnector(
          name: 'getOverview',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profileHub'] as _i16.ProfileHubEndpoint)
                  .getOverview(session),
        ),
        'updateSettings': _i1.MethodConnector(
          name: 'updateSettings',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i34.UpdateUserPreferencesRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profileHub'] as _i16.ProfileHubEndpoint)
                  .updateSettings(
                    session,
                    params['input'],
                  ),
        ),
        'getHiddenItems': _i1.MethodConnector(
          name: 'getHiddenItems',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profileHub'] as _i16.ProfileHubEndpoint)
                  .getHiddenItems(
                    session,
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getHistoryItems': _i1.MethodConnector(
          name: 'getHistoryItems',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profileHub'] as _i16.ProfileHubEndpoint)
                  .getHistoryItems(
                    session,
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'getExcludedItems': _i1.MethodConnector(
          name: 'getExcludedItems',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profileHub'] as _i16.ProfileHubEndpoint)
                  .getExcludedItems(
                    session,
                    locale: params['locale'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['recommendation'] = _i1.EndpointConnector(
      name: 'recommendation',
      endpoint: endpoints['recommendation']!,
      methodConnectors: {
        'getConfig': _i1.MethodConnector(
          name: 'getConfig',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recommendation'] as _i17.RecommendationEndpoint)
                      .getConfig(
                        session,
                        locale: params['locale'],
                      ),
        ),
        'getFeed': _i1.MethodConnector(
          name: 'getFeed',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i35.RecommendationFeedRequest>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recommendation'] as _i17.RecommendationEndpoint)
                      .getFeed(
                        session,
                        params['input'],
                        locale: params['locale'],
                      ),
        ),
        'dismiss': _i1.MethodConnector(
          name: 'dismiss',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i36.RecommendationSwipeRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recommendation'] as _i17.RecommendationEndpoint)
                      .dismiss(
                        session,
                        params['input'],
                      ),
        ),
        'rate': _i1.MethodConnector(
          name: 'rate',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i37.RecommendationRateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recommendation'] as _i17.RecommendationEndpoint)
                      .rate(
                        session,
                        params['input'],
                      ),
        ),
        'clearAll': _i1.MethodConnector(
          name: 'clearAll',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recommendation'] as _i17.RecommendationEndpoint)
                      .clearAll(session),
        ),
      },
    );
    connectors['search'] = _i1.EndpointConnector(
      name: 'search',
      endpoint: endpoints['search']!,
      methodConnectors: {
        'getFilters': _i1.MethodConnector(
          name: 'getFilters',
          params: {
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['search'] as _i18.SearchEndpoint).getFilters(
                    session,
                    locale: params['locale'],
                  ),
        ),
        'search': _i1.MethodConnector(
          name: 'search',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i38.MediaSearchRequest>(),
              nullable: false,
            ),
            'locale': _i1.ParameterDescription(
              name: 'locale',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['search'] as _i18.SearchEndpoint).search(
                session,
                params['input'],
                locale: params['locale'],
              ),
        ),
      },
    );
    connectors['userList'] = _i1.EndpointConnector(
      name: 'userList',
      endpoint: endpoints['userList']!,
      methodConnectors: {
        'getMyLists': _i1.MethodConnector(
          name: 'getMyLists',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i19.UserListEndpoint)
                  .getMyLists(session),
        ),
        'addMedia': _i1.MethodConnector(
          name: 'addMedia',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i39.AddMediaToListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userList'] as _i19.UserListEndpoint).addMedia(
                    session,
                    params['input'],
                  ),
        ),
        'removeMedia': _i1.MethodConnector(
          name: 'removeMedia',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i40.RemoveMediaFromListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userList'] as _i19.UserListEndpoint).removeMedia(
                    session,
                    params['input'],
                  ),
        ),
        'createUserList': _i1.MethodConnector(
          name: 'createUserList',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i41.CreateUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i19.UserListEndpoint)
                  .createUserList(
                    session,
                    params['input'],
                  ),
        ),
        'renameUserList': _i1.MethodConnector(
          name: 'renameUserList',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i42.RenameUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i19.UserListEndpoint)
                  .renameUserList(
                    session,
                    params['input'],
                  ),
        ),
        'deleteUserList': _i1.MethodConnector(
          name: 'deleteUserList',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i43.DeleteUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i19.UserListEndpoint)
                  .deleteUserList(
                    session,
                    params['input'],
                  ),
        ),
      },
    );
    connectors['userProfileEdit'] = _i1.EndpointConnector(
      name: 'userProfileEdit',
      endpoint: endpoints['userProfileEdit']!,
      methodConnectors: {
        'removeUserImage': _i1.MethodConnector(
          name: 'removeUserImage',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i20.UserProfileEditEndpoint)
                      .removeUserImage(session),
        ),
        'setUserImage': _i1.MethodConnector(
          name: 'setUserImage',
          params: {
            'image': _i1.ParameterDescription(
              name: 'image',
              type: _i1.getType<_i44.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i20.UserProfileEditEndpoint)
                      .setUserImage(
                        session,
                        params['image'],
                      ),
        ),
        'changeUserName': _i1.MethodConnector(
          name: 'changeUserName',
          params: {
            'userName': _i1.ParameterDescription(
              name: 'userName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i20.UserProfileEditEndpoint)
                      .changeUserName(
                        session,
                        params['userName'],
                      ),
        ),
        'changeFullName': _i1.MethodConnector(
          name: 'changeFullName',
          params: {
            'fullName': _i1.ParameterDescription(
              name: 'fullName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i20.UserProfileEditEndpoint)
                      .changeFullName(
                        session,
                        params['fullName'],
                      ),
        ),
        'get': _i1.MethodConnector(
          name: 'get',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i20.UserProfileEditEndpoint)
                      .get(session),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i21.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i45.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_admin'] = _i46.Endpoints()..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i47.Endpoints()
      ..initializeEndpoints(server);
  }
}
