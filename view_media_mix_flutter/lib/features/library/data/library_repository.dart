import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../../home/domain/home_models.dart';
import '../domain/library_models.dart';

class LibraryRepository {
  LibraryRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<LibraryOverviewVm> fetchOverview({
    required String localeCode,
  }) async {
    final dto = await _clientFactory.client.library.getOverview(
      locale: localeCode,
    );

    return LibraryOverviewVm(
      userLists: dto.userLists
          .map((e) => _mapBucket(e, LibraryBucketKind.userList))
          .toList(),
      ratings: dto.ratings
          .map((e) => _mapBucket(e, LibraryBucketKind.rating))
          .toList(),
      mediaTypes: dto.mediaTypes
          .map((e) => _mapBucket(e, LibraryBucketKind.mediaType))
          .toList(),
    );
  }

  Future<LibraryItemsPageVm> fetchPage({
    required LibraryBucketVm bucket,
    required String localeCode,
    required int offset,
    required int limit,
  }) async {
    final LibraryMediaPageDto dto;

    switch (bucket.kind) {
      case LibraryBucketKind.userList:
        if (bucket.code == 'favorites') {
          dto = await _clientFactory.client.library.getFavoritesItems(
            locale: localeCode,
            offset: offset,
            limit: limit,
          );
        } else {
          dto = await _clientFactory.client.library.getUserListItems(
            bucket.id,
            locale: localeCode,
            offset: offset,
            limit: limit,
          );
        }
        break;

      case LibraryBucketKind.rating:
        dto = await _clientFactory.client.library.getRatedItems(
          int.parse(bucket.id),
          locale: localeCode,
          offset: offset,
          limit: limit,
        );
        break;

      case LibraryBucketKind.mediaType:
        dto = await _clientFactory.client.library.getItemsByType(
          bucket.code,
          locale: localeCode,
          offset: offset,
          limit: limit,
        );
        break;
    }

    return LibraryItemsPageVm(
      items: dto.items.map(_mapCard).toList(),
      nextOffset: dto.nextOffset,
    );
  }

  Future<void> createUserList({
    required String name,
  }) {
    return _clientFactory.client.userList.createUserList(
      CreateUserListRequest(name: name),
    );
  }

  Future<void> renameUserList({
    required String listId,
    required String name,
  }) {
    return _clientFactory.client.userList.renameUserList(
      RenameUserListRequest(
        listId: listId,
        name: name,
      ),
    );
  }

  Future<void> deleteUserList({
    required String listId,
  }) {
    return _clientFactory.client.userList.deleteUserList(
      DeleteUserListRequest(listId: listId),
    );
  }

  LibraryBucketVm _mapBucket(
      LibraryBucketDto dto,
      LibraryBucketKind kind,
      ) {
    return LibraryBucketVm(
      id: dto.id,
      code: dto.code,
      title: dto.title,
      count: dto.count,
      kind: kind,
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
  Future<String> fetchShareText({
    required LibraryBucketVm bucket,
    required String localeCode,
  }) {
    if (bucket.kind != LibraryBucketKind.userList) {
      throw ArgumentError('Sharing is only supported for user lists.');
    }

    if (bucket.code == 'favorites') {
      return _clientFactory.client.library.getFavoritesShareText(
        locale: localeCode,
      );
    }

    return _clientFactory.client.library.getUserListShareText(
      bucket.id,
      locale: localeCode,
    );
  }
}