import 'dart:async';

import '../../home/domain/home_models.dart';
import '../domain/ai_assistant_models.dart';

abstract interface class AiAssistantRepository {
  Future<List<AiAssistantSourceVm>> loadSources();

  Future<AiAssistantRecommendationResult> recommend({
    required String message,
    required List<String> selectedSourceIds,
    required int limit,
  });

  Future<void> saveAsAiList({
    required String title,
    required List<String> mediaIds,
  });
}

class MockAiAssistantRepository implements AiAssistantRepository {
  const MockAiAssistantRepository();

  @override
  Future<List<AiAssistantSourceVm>> loadSources() async {
    await Future<void>.delayed(const Duration(milliseconds: 420));

    return const [
      AiAssistantSourceVm(
        id: 'ratings',
        title: 'Оценённые',
        count: 18,
        kind: AiAssistantSourceKind.ratings,
      ),
      AiAssistantSourceVm(
        id: 'favorites',
        title: 'Избранное',
        count: 8,
        kind: AiAssistantSourceKind.favorites,
      ),
      AiAssistantSourceVm(
        id: 'watch',
        title: 'Смотреть',
        count: 4,
        kind: AiAssistantSourceKind.userList,
      ),
      AiAssistantSourceVm(
        id: 'best_anime',
        title: 'Лучшее аниме',
        count: 7,
        kind: AiAssistantSourceKind.userList,
      ),
    ];
  }

  @override
  Future<AiAssistantRecommendationResult> recommend({
    required String message,
    required List<String> selectedSourceIds,
    required int limit,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1300));

    final normalized = message.toLowerCase();

    final pool = _mockCards.where((item) {
      if (normalized.contains('аниме') || normalized.contains('anime')) {
        return item.mediaTypeCode == 'anime';
      }

      if (normalized.contains('фильм') ||
          normalized.contains('кино') ||
          normalized.contains('movie')) {
        return item.mediaTypeCode == 'movie';
      }

      if (normalized.contains('сериал') || normalized.contains('series')) {
        return item.mediaTypeCode == 'series';
      }

      return true;
    }).toList();

    final result = pool.take(limit).toList();

    return AiAssistantRecommendationResult(
      items: result,
      summary: result.isEmpty
          ? 'Я не нашёл подходящие варианты в выбранных источниках.'
          : 'Я собрал подборку по выбранным спискам и вашим оценкам.',
    );
  }

  @override
  Future<void> saveAsAiList({
    required String title,
    required List<String> mediaIds,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }

  static const _mockCards = [
    MediaCardVm(
      id: 'mock-anime-1',
      mediaTypeCode: 'anime',
      title: 'Steins;Gate',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.8,
      genres: ['Sci-Fi', 'Thriller', 'Drama'],
      isFavorite: false,
    ),
    MediaCardVm(
      id: 'mock-anime-2',
      mediaTypeCode: 'anime',
      title: 'Monster',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.7,
      genres: ['Thriller', 'Psychological', 'Drama'],
      isFavorite: false,
    ),
    MediaCardVm(
      id: 'mock-anime-3',
      mediaTypeCode: 'anime',
      title: 'Frieren',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.9,
      genres: ['Fantasy', 'Adventure', 'Drama'],
      isFavorite: false,
    ),
    MediaCardVm(
      id: 'mock-movie-1',
      mediaTypeCode: 'movie',
      title: 'Arrival',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.5,
      genres: ['Sci-Fi', 'Drama', 'Mystery'],
      isFavorite: false,
    ),
    MediaCardVm(
      id: 'mock-movie-2',
      mediaTypeCode: 'movie',
      title: 'The Prestige',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.6,
      genres: ['Mystery', 'Drama', 'Thriller'],
      isFavorite: false,
    ),
    MediaCardVm(
      id: 'mock-series-1',
      mediaTypeCode: 'series',
      title: 'Dark',
      imageUrl: '',
      trailerUrl: null,
      rating: 4.7,
      genres: ['Sci-Fi', 'Mystery', 'Thriller'],
      isFavorite: false,
    ),
  ];
}