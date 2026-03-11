import '../../../core/client/serverpod_client_factory.dart';
import '../domain/media_action_models.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

class MediaActionsRepository {
  MediaActionsRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<void> toggleFavorite({
    required String mediaId,
    required bool isFavorite,
  }) {
    return _clientFactory.client.mediaState.toggleFavorite(
      ToggleFavoriteRequest(
        mediaId: mediaId,
        isFavorite: isFavorite,
      ),
    );
  }

  Future<void> markViewed({
    required String mediaId,
  }) {
    return _clientFactory.client.mediaState.markViewed(
      MarkViewedRequest(
        mediaId: mediaId,
      ),
    );
  }

  Future<void> setRating({
    required String mediaId,
    required int? score,
  }) {
    return _clientFactory.client.mediaRating.setRating(
      SetMediaRatingRequest(
        mediaId: mediaId,
        score: score,
      ),
    );
  }

  Future<void> setVisibility({
    required String mediaId,
    bool? isHidden,
    bool? excludeFromRecommendations,
  }) {
    return _clientFactory.client.mediaState.setVisibility(
      SetMediaVisibilityRequest(
        mediaId: mediaId,
        isHidden: isHidden,
        excludeFromRecommendations: excludeFromRecommendations,
      ),
    );
  }

  Future<List<SelectableUserListVm>> getMyLists() async {
    final rows = await _clientFactory.client.userList.getMyLists();

    return rows
        .map(
          (e) => SelectableUserListVm(
        id: e.id,
        title: e.title,
        count: e.count,
      ),
    )
        .toList();
  }

  Future<void> addToList({
    required String listId,
    required String mediaId,
    String? note,
  }) {
    return _clientFactory.client.userList.addMedia(
      AddMediaToListRequest(
        listId: listId,
        mediaId: mediaId,
        note: note,
      ),
    );
  }

  Future<void> removeFromList({
    required String listId,
    required String mediaId,
  }) {
    return _clientFactory.client.userList.removeMedia(
      RemoveMediaFromListRequest(
        listId: listId,
        mediaId: mediaId,
      ),
    );
  }
}