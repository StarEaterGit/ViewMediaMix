import 'package:serverpod/serverpod.dart';

import '../features/media_actions/services/media_actions_service.dart';
import '../generated/catalog/dto/set_media_rating_request.dart';



class MediaRatingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaActionsService();

  Future<void> setRating(
      Session session,
      SetMediaRatingRequest input,
      ) {
    return _service.setRating(session, input);
  }
}