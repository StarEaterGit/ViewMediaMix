import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/media_item.dart';



class ScoredRecommendationCandidate {
  const ScoredRecommendationCandidate({
    required this.item,
    required this.score,
    required this.reasonCode,
  });

  final MediaItem item;
  final double score;
  final String? reasonCode;
}

abstract class RecommendationStrategy {
  const RecommendationStrategy();

  String get code;
  String get version;

  Future<List<ScoredRecommendationCandidate>> score(
      Session session, {
        required List<MediaItem> candidates,
      });
}