import '../../../core/client/serverpod_client_factory.dart';

class SessionRepository {
  SessionRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  bool get isAuthenticated => _clientFactory.auth.isAuthenticated;

  Future<void> signOut() async {
    await _clientFactory.auth.signOutDevice();
  }
}