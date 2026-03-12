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
import '../endpoints/app_bootstrap_endpoint.dart' as _i2;
import '../endpoints/email_idp_endpoint.dart' as _i3;
import '../endpoints/google_idp_endpoint.dart' as _i4;
import '../endpoints/home_feed_endpoint.dart' as _i5;
import '../endpoints/jwt_refresh_endpoint.dart' as _i6;
import '../endpoints/library_endpoint.dart' as _i7;
import '../endpoints/media_detail_endpoint.dart' as _i8;
import '../endpoints/media_rating_endpoint.dart' as _i9;
import '../endpoints/media_state_endpoint.dart' as _i10;
import '../endpoints/nickname_endpoint.dart' as _i11;
import '../endpoints/profile_endpoint.dart' as _i12;
import '../endpoints/user_list_endpoint.dart' as _i13;
import '../endpoints/user_profile_edit_endpoint.dart' as _i14;
import '../greeting_endpoint.dart' as _i15;
import 'package:view_media_mix_server/src/generated/catalog/dto/set_media_rating_request.dart'
    as _i16;
import 'package:view_media_mix_server/src/generated/catalog/dto/toggle_favorite_request.dart'
    as _i17;
import 'package:view_media_mix_server/src/generated/catalog/dto/mark_viewed_request.dart'
    as _i18;
import 'package:view_media_mix_server/src/generated/catalog/dto/set_media_visibility_request.dart'
    as _i19;
import 'package:view_media_mix_server/src/generated/user_profile/complete_profile_request.dart'
    as _i20;
import 'package:view_media_mix_server/src/generated/catalog/dto/add_media_to_list_request.dart'
    as _i21;
import 'package:view_media_mix_server/src/generated/catalog/dto/remove_media_from_list_request.dart'
    as _i22;
import 'package:view_media_mix_server/src/generated/shared/create_user_list_request.dart'
    as _i23;
import 'package:view_media_mix_server/src/generated/shared/rename_user_list_request.dart'
    as _i24;
import 'package:view_media_mix_server/src/generated/shared/delete_user_list_request.dart'
    as _i25;
import 'dart:typed_data' as _i26;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i27;
import 'package:serverpod_admin_server/serverpod_admin_server.dart' as _i28;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i29;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'appBootstrap': _i2.AppBootstrapEndpoint()
        ..initialize(
          server,
          'appBootstrap',
          null,
        ),
      'emailIdp': _i3.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _i4.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'homeFeed': _i5.HomeFeedEndpoint()
        ..initialize(
          server,
          'homeFeed',
          null,
        ),
      'jwtRefresh': _i6.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'library': _i7.LibraryEndpoint()
        ..initialize(
          server,
          'library',
          null,
        ),
      'mediaDetail': _i8.MediaDetailEndpoint()
        ..initialize(
          server,
          'mediaDetail',
          null,
        ),
      'mediaRating': _i9.MediaRatingEndpoint()
        ..initialize(
          server,
          'mediaRating',
          null,
        ),
      'mediaState': _i10.MediaStateEndpoint()
        ..initialize(
          server,
          'mediaState',
          null,
        ),
      'nickname': _i11.NicknameEndpoint()
        ..initialize(
          server,
          'nickname',
          null,
        ),
      'profile': _i12.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'userList': _i13.UserListEndpoint()
        ..initialize(
          server,
          'userList',
          null,
        ),
      'userProfileEdit': _i14.UserProfileEditEndpoint()
        ..initialize(
          server,
          'userProfileEdit',
          null,
        ),
      'greeting': _i15.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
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
              ) async => (endpoints['appBootstrap'] as _i2.AppBootstrapEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint).login(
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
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
                  (endpoints['googleIdp'] as _i4.GoogleIdpEndpoint).login(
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
              ) async => (endpoints['homeFeed'] as _i5.HomeFeedEndpoint).get(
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
              ) async => (endpoints['jwtRefresh'] as _i6.JwtRefreshEndpoint)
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
                  (endpoints['library'] as _i7.LibraryEndpoint).getOverview(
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
              ) async => (endpoints['library'] as _i7.LibraryEndpoint)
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
              ) async => (endpoints['library'] as _i7.LibraryEndpoint)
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
                  (endpoints['library'] as _i7.LibraryEndpoint).getRatedItems(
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
                  (endpoints['library'] as _i7.LibraryEndpoint).getItemsByType(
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
              ) async => (endpoints['library'] as _i7.LibraryEndpoint)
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
              ) async => (endpoints['library'] as _i7.LibraryEndpoint)
                  .getUserListShareText(
                    session,
                    params['listId'],
                    locale: params['locale'],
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
              ) async =>
                  (endpoints['mediaDetail'] as _i8.MediaDetailEndpoint).getById(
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
              type: _i1.getType<_i16.SetMediaRatingRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaRating'] as _i9.MediaRatingEndpoint)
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
              type: _i1.getType<_i17.ToggleFavoriteRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i10.MediaStateEndpoint)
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
              type: _i1.getType<_i18.MarkViewedRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i10.MediaStateEndpoint)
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
              type: _i1.getType<_i19.SetMediaVisibilityRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mediaState'] as _i10.MediaStateEndpoint)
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
                  (endpoints['nickname'] as _i11.NicknameEndpoint).isAvailable(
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
              ) async => (endpoints['profile'] as _i12.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'completeProfile': _i1.MethodConnector(
          name: 'completeProfile',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i20.CompleteProfileRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i12.ProfileEndpoint)
                  .completeProfile(
                    session,
                    params['input'],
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
              ) async => (endpoints['userList'] as _i13.UserListEndpoint)
                  .getMyLists(session),
        ),
        'addMedia': _i1.MethodConnector(
          name: 'addMedia',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i21.AddMediaToListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userList'] as _i13.UserListEndpoint).addMedia(
                    session,
                    params['input'],
                  ),
        ),
        'removeMedia': _i1.MethodConnector(
          name: 'removeMedia',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i22.RemoveMediaFromListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userList'] as _i13.UserListEndpoint).removeMedia(
                    session,
                    params['input'],
                  ),
        ),
        'createUserList': _i1.MethodConnector(
          name: 'createUserList',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i23.CreateUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i13.UserListEndpoint)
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
              type: _i1.getType<_i24.RenameUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i13.UserListEndpoint)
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
              type: _i1.getType<_i25.DeleteUserListRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userList'] as _i13.UserListEndpoint)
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
                  (endpoints['userProfileEdit'] as _i14.UserProfileEditEndpoint)
                      .removeUserImage(session),
        ),
        'setUserImage': _i1.MethodConnector(
          name: 'setUserImage',
          params: {
            'image': _i1.ParameterDescription(
              name: 'image',
              type: _i1.getType<_i26.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i14.UserProfileEditEndpoint)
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
                  (endpoints['userProfileEdit'] as _i14.UserProfileEditEndpoint)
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
                  (endpoints['userProfileEdit'] as _i14.UserProfileEditEndpoint)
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
                  (endpoints['userProfileEdit'] as _i14.UserProfileEditEndpoint)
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
              ) async => (endpoints['greeting'] as _i15.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i27.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_admin'] = _i28.Endpoints()..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i29.Endpoints()
      ..initializeEndpoints(server);
  }
}
