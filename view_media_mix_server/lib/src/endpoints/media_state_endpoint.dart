import 'package:serverpod/serverpod.dart';

import '../features/media_actions/services/media_actions_service.dart';
import '../generated/catalog/dto/mark_viewed_request.dart';
import '../generated/catalog/dto/set_media_visibility_request.dart';
import '../generated/catalog/dto/toggle_favorite_request.dart';



class MediaStateEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaActionsService();

  Future<void> toggleFavorite(
      Session session,
      ToggleFavoriteRequest input,
      ) {
    return _service.toggleFavorite(session, input);
  }

  Future<void> markViewed(
      Session session,
      MarkViewedRequest input,
      ) {
    return _service.markViewed(session, input);
  }

  Future<void> setVisibility(
      Session session,
      SetMediaVisibilityRequest input,
      ) {
    return _service.setVisibility(session, input);
  }
}