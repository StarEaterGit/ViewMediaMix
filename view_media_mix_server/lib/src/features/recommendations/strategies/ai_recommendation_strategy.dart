import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/media_item.dart';
import 'recommendation_strategy.dart';

class AiRecommendationStrategy extends RecommendationStrategy {
  const AiRecommendationStrategy();

  @override
  String get code => 'ai_picks_v1';

  @override
  String get version => '1';

  @override
  Future<List<ScoredRecommendationCandidate>> score(
      Session session, {
        required List<MediaItem> candidates,
      }) async {
    return const [];
  }
}