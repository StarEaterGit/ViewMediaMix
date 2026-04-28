import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/media_item.dart';
import 'recommendation_strategy.dart';

class AiPicksRecommendationStrategy extends RecommendationStrategy {
  const AiPicksRecommendationStrategy();

  @override
  String get code => 'ai_picks_v1';

  @override
  String get version => '1';

  @override
  Future<List<ScoredRecommendationCandidate>> score(
      Session session, {
        required List<MediaItem> candidates,
      }) async {
    final result = <ScoredRecommendationCandidate>[];

    for (final item in candidates) {
      final score = item.popularityScore + item.averageRating * 10;

      result.add(
        ScoredRecommendationCandidate(
          item: item,
          score: score,
          reasonCode: 'ai',
        ),
      );
    }

    result.sort((a, b) => b.score.compareTo(a.score));
    return result;
  }
}