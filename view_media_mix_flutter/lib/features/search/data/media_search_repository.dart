import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../domain/media_search_models.dart';

class MediaSearchRepository {
  MediaSearchRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<SearchFiltersVm> fetchFilters({
    required String localeCode,
  }) async {
    final dto = await _clientFactory.client.search.getFilters(
      locale: localeCode,
    );

    return SearchFiltersVm(
      mediaTypes: dto.mediaTypes
          .map(
            (e) => SearchFilterOptionVm(
          id: e.id,
          code: e.code,
          title: e.title,
        ),
      )
          .toList(),
      genres: dto.genres
          .map(
            (e) => SearchFilterOptionVm(
          id: e.id,
          code: e.code,
          title: e.title,
        ),
      )
          .toList(),
      minReleaseYear: dto.minReleaseYear,
      maxReleaseYear: dto.maxReleaseYear,
    );
  }

  Future<(List<SearchResultVm>, int?)> search({
    required String localeCode,
    required String query,
    required SearchSortMode sortMode,
    required SearchSelectionVm selection,
    required int offset,
    int limit = 20,
  }) async {
    final dto = await _clientFactory.client.search.search(
      MediaSearchRequest(
        query: query.trim().isEmpty ? null : query.trim(),
        sortMode: sortMode.wire,
        mediaTypeCodes: selection.mediaTypeCodes.toList(),
        genreCodes: selection.genreCodes.toList(),
        releaseYearFrom: selection.releaseYearFrom,
        releaseYearTo: selection.releaseYearTo,
        minRating: selection.minRating,
        maxAgeRating: selection.maxAgeRating,
        offset: offset,
        limit: limit,
      ),
      locale: localeCode,
    );

    return (
    dto.items
        .map(
          (e) => SearchResultVm(
        id: e.id,
        mediaTypeCode: e.mediaTypeCode,
        title: e.title,
        imageUrl: e.imageUrl,
        trailerUrl: e.trailerUrl,
        rating: e.rating,
        genres: e.genres,
        isFavorite: e.isFavorite,
        releaseYear: e.releaseYear,
        ageRatingMin: e.ageRatingMin,
      ),
    )
        .toList(),
    dto.nextOffset,
    );
  }
}