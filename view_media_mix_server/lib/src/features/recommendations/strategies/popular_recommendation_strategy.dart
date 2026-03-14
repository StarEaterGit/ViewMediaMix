import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/media_item.dart';
import 'recommendation_strategy.dart';

class PopularRecommendationStrategy extends RecommendationStrategy {
  const PopularRecommendationStrategy();

  @override
  String get code => 'popular_v1';

  @override
  String get version => '1';

  @override
  Future<List<ScoredRecommendationCandidate>> score(
      Session session, {
        required List<MediaItem> candidates,
      }) async {
    if (candidates.isEmpty) return const [];

    final maxPopularity = candidates
        .map((e) => e.popularityScore)
        .fold<double>(0, math.max);

    final nowYear = DateTime.now().toUtc().year;

    final result = <ScoredRecommendationCandidate>[];

    for (final item in candidates) {
      final popularityNormalized = maxPopularity <= 0
          ? 0.0
          : (item.popularityScore / maxPopularity)
          .clamp(0.0, 1.0)
          .toDouble();

      final ratingConfidence =
      (item.ratingsCount / 20).clamp(0.0, 1.0).toDouble();

      final ratingNormalized =
      ((item.averageRating / 5) * ratingConfidence)
          .clamp(0.0, 1.0)
          .toDouble();

      final year = item.releaseYear ?? item.createdAt.year;

      final freshness =
      ((year - (nowYear - 10)) / 10).clamp(0.0, 1.0).toDouble();

      final score = (popularityNormalized * 0.55) +
          (ratingNormalized * 0.25) +
          (freshness * 0.20);

      final reasonCode = _reasonCode(
        popularity: popularityNormalized,
        rating: ratingNormalized,
        freshness: freshness,
      );

      result.add(
        ScoredRecommendationCandidate(
          item: item,
          score: score,
          reasonCode: reasonCode,
        ),
      );
    }

    result.sort((a, b) => b.score.compareTo(a.score));
    return result;
  }

  String _reasonCode({
    required double popularity,
    required double rating,
    required double freshness,
  }) {
    if (freshness >= popularity && freshness >= rating) {
      return 'new';
    }
    if (rating >= popularity && rating >= freshness) {
      return 'high_rated';
    }
    return 'popular';
  }
}