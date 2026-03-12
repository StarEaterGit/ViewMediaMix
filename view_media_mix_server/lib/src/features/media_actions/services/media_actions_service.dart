import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';
import '../media_actions/media_actions_repository.dart';

class MediaActionsService {
  MediaActionsService({
    MediaActionsRepository? repository,
  }) : _repository = repository ?? const MediaActionsRepository();

  final MediaActionsRepository _repository;

  Future<void> toggleFavorite(
      Session session,
      ToggleFavoriteRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.requireMedia(session, mediaId);

    await _repository.upsertState(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      isFavorite: input.isFavorite,
    );
  }

  Future<void> markViewed(
      Session session,
      MarkViewedRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.requireMedia(session, mediaId);

    await _repository.upsertState(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      lastViewedAt: DateTime.now().toUtc(),
    );
  }

  Future<void> setVisibility(
      Session session,
      SetMediaVisibilityRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.requireMedia(session, mediaId);

    await _repository.upsertState(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      isHidden: input.isHidden,
      excludeFromRecommendations: input.excludeFromRecommendations,
    );
  }

  void _validateRatingScore(int? score) {
    if (score == null) return;

    if (score < 1 || score > 5) {
      throw AppApiException(
        code: AppErrorCodes.invalidRatingScore,
        messageKey: 'error.rating.invalidScore',
      );
    }
  }

  Future<void> setRating(
      Session session,
      SetMediaRatingRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.requireMedia(session, mediaId);

    _validateRatingScore(input.score);

    await _repository.setRating(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      score: input.score,
    );
  }

  Future<List<LibraryBucketDto>> getMyLists(Session session) async {
    final profile = await _repository.requireCurrentProfile(session);

    return _repository.getMyLists(
      session,
      userProfileId: profile.id!,
    );
  }

  Future<void> addToList(
      Session session,
      AddMediaToListRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final listId = _parseUuid(
      input.listId,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.requireMedia(session, mediaId);

    await _repository.addMediaToList(
      session,
      userProfileId: profile.id!,
      listId: listId,
      mediaId: mediaId,
      note: input.note,
    );
  }

  Future<void> removeFromList(
      Session session,
      RemoveMediaFromListRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final listId = _parseUuid(
      input.listId,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _repository.removeMediaFromList(
      session,
      userProfileId: profile.id!,
      listId: listId,
      mediaId: mediaId,
    );
  }

  UuidValue _parseUuid(
      String raw, {
        required String code,
        required String key,
      }) {
    try {
      return UuidValue.fromString(raw);
    } catch (_) {
      throw AppApiException(
        code: code,
        messageKey: key,
      );
    }
  }

  Future<void> createUserList(
      Session session,
      CreateUserListRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);

    final name = _validateListName(input.name);
    final normalized = _repository.normalizeListName(name);

    final available = await _repository.isUserListNameAvailable(
      session,
      userProfileId: profile.id!,
      nameNormalized: normalized,
    );

    if (!available) {
      throw AppApiException(
        code: AppErrorCodes.listNameTaken,
        messageKey: 'error.list.nameTaken',
      );
    }

    await _repository.createUserList(
      session,
      userProfileId: profile.id!,
      name: name,
      nameNormalized: normalized,
    );
  }

  Future<void> renameUserList(
      Session session,
      RenameUserListRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final listId = _parseUuid(
      input.listId,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );

    final name = _validateListName(input.name);
    final normalized = _repository.normalizeListName(name);

    final available = await _repository.isUserListNameAvailable(
      session,
      userProfileId: profile.id!,
      nameNormalized: normalized,
      ignoreListId: listId,
    );

    if (!available) {
      throw AppApiException(
        code: AppErrorCodes.listNameTaken,
        messageKey: 'error.list.nameTaken',
      );
    }

    await _repository.renameUserList(
      session,
      userProfileId: profile.id!,
      listId: listId,
      name: name,
      nameNormalized: normalized,
    );
  }

  Future<void> deleteUserList(
      Session session,
      DeleteUserListRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);
    final listId = _parseUuid(
      input.listId,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );

    await _repository.deleteUserList(
      session,
      userProfileId: profile.id!,
      listId: listId,
    );
  }

  String _validateListName(String raw) {
    final value = raw.trim();
    if (value.length < 2 || value.length > 40) {
      throw AppApiException(
        code: AppErrorCodes.invalidListName,
        messageKey: 'error.list.invalidName',
      );
    }
    return value;
  }
}