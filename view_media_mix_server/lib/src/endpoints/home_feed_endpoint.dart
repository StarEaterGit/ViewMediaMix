import 'package:serverpod/serverpod.dart';

import '../features/home/services/home_feed_service.dart';
import '../generated/protocol.dart';

class HomeFeedEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = HomeFeedService();

  Future<HomeFeedDto> get(
      Session session, {
        String? locale,
      }) {
    return _service.build(
      session,
      localeOverride: locale,
    );
  }
}