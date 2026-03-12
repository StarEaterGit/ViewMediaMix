import 'package:serverpod/serverpod.dart';

import '../features/media_detail/services/media_detail_service.dart';
import '../generated/protocol.dart';

class MediaDetailEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaDetailService();

  Future<MediaDetailDto> getById(
      Session session,
      String mediaId, {
        String? locale,
      }) {
    return _service.getById(
      session,
      mediaId,
      localeOverride: locale,
    );
  }
}