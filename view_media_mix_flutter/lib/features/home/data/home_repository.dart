import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../domain/home_models.dart';

class HomeRepository {
  HomeRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<List<HomeSectionVm>> fetchSections({
    required String localeCode,
  }) async {
    final feed = await _clientFactory.client.homeFeed.get(
      locale: localeCode,
    );

    return feed.sections.map(_mapSection).toList();
  }

  HomeSectionVm _mapSection(HomeSectionDto section) {
    return HomeSectionVm(
      code: section.code,
      title: section.title,
      items: section.items.map(_mapCard).toList(),
    );
  }

  MediaCardVm _mapCard(HomeMediaCardDto card) {
    return MediaCardVm(
      id: card.id,
      mediaTypeCode: card.mediaTypeCode,
      title: card.title,
      imageUrl: card.imageUrl,
      trailerUrl: card.trailerUrl,
      rating: card.rating,
      genres: card.genres,
      isFavorite: card.isFavorite,
    );
  }
}