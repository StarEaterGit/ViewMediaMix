import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../../home/domain/home_models.dart';
import '../domain/media_detail_models.dart';

class MediaDetailRepository {
  MediaDetailRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<MediaDetailVm> fetchById({
    required String mediaId,
    required String localeCode,
  }) async {
    final dto = await _clientFactory.client.mediaDetail.getById(
      mediaId,
      locale: localeCode,
    );

    return MediaDetailVm(
      id: dto.id,
      title: dto.title,
      originalTitle: dto.originalTitle,
      mediaTypeCode: dto.mediaTypeCode,
      mediaTypeName: dto.mediaTypeName,
      posterUrl: dto.posterUrl,
      trailerUrl: dto.trailerUrl,
      releaseYear: dto.releaseYear,
      ageRatingMin: dto.ageRatingMin,
      averageRating: dto.averageRating,
      ratingsCount: dto.ratingsCount,
      commentsCount: dto.commentsCount,
      genres: dto.genres,
      shortDescription: dto.shortDescription,
      fullDescription: dto.fullDescription,
      isFavorite: dto.isFavorite,
      myRating: dto.myRating,
      externalLinks: dto.externalLinks
          .map(
            (e) => MediaDetailExternalLinkVm(
          providerCode: e.providerCode,
          providerName: e.providerName,
          url: e.url,
          label: e.label,
          countryCode: e.countryCode,
        ),
      )
          .toList(),
    );
  }

  Future<MediaDetailSimilarVm> fetchAiSimilarMedia({
    required String mediaId,
    required String localeCode,
  }) async {
    final dto = await _clientFactory.client.aiAssistant.getSimilarMedia(
      mediaId,
      locale: localeCode,
    );

    return MediaDetailSimilarVm(
      items: dto.items
          .map(
            (item) => MediaCardVm(
          id: item.id,
          mediaTypeCode: item.mediaTypeCode,
          title: item.title,
          imageUrl: item.imageUrl,
          trailerUrl: item.trailerUrl,
          rating: item.rating,
          genres: item.genres,
          isFavorite: item.isFavorite,
        ),
      )
          .toList(),
      usedMode: dto.usedMode,
      fallbackNoticeCode: dto.fallbackNoticeCode,
    );
  }

  Future<void> markOpened(String mediaId) {
    return _clientFactory.client.mediaState.markViewed(
      MarkViewedRequest(mediaId: mediaId),
    );
  }
}