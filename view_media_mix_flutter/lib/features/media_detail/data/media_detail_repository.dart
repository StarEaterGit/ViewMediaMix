import 'dart:async';

import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../../media_actions/data/media_actions_repository.dart';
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

  Future<void> markOpened(String mediaId) {
    return _clientFactory.client.mediaState.markViewed(
      MarkViewedRequest(mediaId: mediaId),
    );
  }
}