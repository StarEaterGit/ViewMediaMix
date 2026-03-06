import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';

class BootstrapRepository {
  BootstrapRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<AppBootstrap> fetch() {
    return _clientFactory.client.appBootstrap.get();
  }
}