import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../core/client/serverpod_client_factory.dart';

class AuthRepository {
  AuthRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  dynamic get client => _clientFactory.client;

  EmailAuthController createEmailController({
    required void Function() onAuthenticated,
    required void Function(Object error) onError,
  }) {
    return EmailAuthController(
      client: _clientFactory.client,
      startScreen: EmailFlowScreen.login,
      onAuthenticated: onAuthenticated,
      onError: onError,
    );
  }
}