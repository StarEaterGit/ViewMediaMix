import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../domain/recommendation_models.dart';

class RecommendationFeedResultVm {
  const RecommendationFeedResultVm({
    required this.items,
    required this.nextOffset,
    required this.usedAlgorithmCode,
    required this.fallbackNoticeCode,
  });

  final List<RecommendationItemVm> items;
  final int? nextOffset;
  final String usedAlgorithmCode;
  final String? fallbackNoticeCode;
}

class RecommendationsRepository {
  RecommendationsRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Client get _client => _clientFactory.client;

  Future<RecommendationConfigVm> fetchConfig({
    required String localeCode,
  }) async {
    final dto = await _client.recommendation.getConfig(
      locale: localeCode,
    );

    return RecommendationConfigVm(
      algorithms: dto.algorithms
          .map(
            (e) => RecommendationAlgorithmVm(
          code: e.code,
          title: e.title,
        ),
      )
          .toList(),
      mediaTypes: dto.mediaTypes
          .map(
            (e) => RecommendationTypeVm(
          code: e.code,
          title: e.title,
        ),
      )
          .toList(),
      defaultAlgorithm: dto.defaultAlgorithm,
    );
  }

  Future<RecommendationFeedResultVm> fetchFeed({
    required String localeCode,
    required String algorithmCode,
    required List<String> mediaTypeCodes,
    required int offset,
    required int limit,
    required bool refresh,
  }) async {
    final dto = await _client.recommendation.getFeed(
      RecommendationFeedRequest(
        algorithmCode: algorithmCode,
        mediaTypeCodes: mediaTypeCodes,
        offset: offset,
        limit: limit,
        refresh: refresh,
      ),
      locale: localeCode,
    );

    return RecommendationFeedResultVm(
      items: dto.items
          .map(
            (e) => RecommendationItemVm(
          recommendationId: e.recommendationId,
          mediaId: e.mediaId,
          mediaTypeCode: e.mediaTypeCode,
          title: e.title,
          imageUrl: e.imageUrl,
          trailerUrl: e.trailerUrl,
          rating: e.rating,
          genres: e.genres,
          isFavorite: e.isFavorite,
          reasonCode: e.reasonCode,
        ),
      )
          .toList(),
      nextOffset: dto.nextOffset,
      usedAlgorithmCode: dto.usedAlgorithmCode,
      fallbackNoticeCode: dto.fallbackNoticeCode,
    );
  }

  Future<void> dismiss({
    required String recommendationId,
    required String mediaId,
  }) {
    return _client.recommendation.dismiss(
      RecommendationSwipeRequest(
        recommendationId: recommendationId,
        mediaId: mediaId,
      ),
    );
  }

  Future<void> rate({
    required String recommendationId,
    required String mediaId,
    required int score,
  }) {
    return _client.recommendation.rate(
      RecommendationRateRequest(
        recommendationId: recommendationId,
        mediaId: mediaId,
        score: score,
      ),
    );
  }

  Future<void> clearAll() {
    return _client.recommendation.clearAll();
  }
}