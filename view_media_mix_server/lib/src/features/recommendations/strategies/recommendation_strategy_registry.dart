import 'ai_recommendation_strategy.dart';
import 'popular_recommendation_strategy.dart';
import 'recommendation_strategy.dart';

class RecommendationStrategyRegistry {
  const RecommendationStrategyRegistry();

  List<RecommendationStrategy> get all => const [
    PopularRecommendationStrategy(),
    AiRecommendationStrategy(),
  ];

  RecommendationStrategy resolve(String? code) {
    if (code == null || code.trim().isEmpty) {
      return const PopularRecommendationStrategy();
    }

    for (final strategy in all) {
      if (strategy.code == code) return strategy;
    }

    return const PopularRecommendationStrategy();
  }
}