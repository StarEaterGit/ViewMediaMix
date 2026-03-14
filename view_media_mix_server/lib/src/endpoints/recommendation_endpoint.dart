import 'package:serverpod/serverpod.dart';

import '../features/recommendations/services/recommendation_service.dart';
import '../generated/protocol.dart';

class RecommendationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = RecommendationService();

  Future<RecommendationConfigDto> getConfig(
      Session session, {
        String? locale,
      }) {
    return _service.getConfig(
      session,
      localeOverride: locale,
    );
  }

  Future<RecommendationFeedDto> getFeed(
      Session session,
      RecommendationFeedRequest input, {
        String? locale,
      }) {
    return _service.getFeed(
      session,
      input,
      localeOverride: locale,
    );
  }

  Future<void> dismiss(
      Session session,
      RecommendationSwipeRequest input,
      ) {
    return _service.dismiss(session, input);
  }

  Future<void> rate(
      Session session,
      RecommendationRateRequest input,
      ) {
    return _service.rate(session, input);
  }

  Future<void> clearAll(Session session) {
    return _service.clearAll(session);
  }
}