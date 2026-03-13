import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/media_comments_repository.dart';

class MediaCommentsService {
  MediaCommentsService({
    MediaCommentsRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const MediaCommentsRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  static const _defaultLimit = 5;
  static const _maxLimit = 20;

  final MediaCommentsRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;

  Future<MediaCommentsPageDto> getComments(
      Session session,
      String mediaIdRaw, {
        int offset = 0,
        int limit = _defaultLimit,
      }) async {
    final mediaId = _parseUuid(
      mediaIdRaw,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    await _requireVisibleMedia(session, mediaId);

    final normalizedLimit = limit.clamp(1, _maxLimit);
    final currentProfile = await _repository.requireCurrentProfile(session);

    final roots = await _repository.loadRootComments(
      session,
      mediaId: mediaId,
      offset: offset,
      limit: normalizedLimit + 1,
    );

    final hasMore = roots.length > normalizedLimit;
    final pageRoots = hasMore ? roots.take(normalizedLimit).toList() : roots;

    final rootIds = pageRoots
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    final replies = await _repository.loadRepliesForParents(session, rootIds);

    final authorIds = <UuidValue>{
      ...pageRoots.map((e) => e.userProfileId),
      ...replies.map((e) => e.userProfileId),
    };

    final authors = await _repository.loadAuthorsByIds(session, authorIds);
    final authorRatings = await _repository.loadAuthorRatingsByProfileIds(
      session,
      mediaId: mediaId,
      profileIds: authorIds,
    );

    final items = <MediaCommentItemDto>[
      ...pageRoots.map(
            (e) => _toDto(
          e,
          authors[e.userProfileId],
          currentProfile.id!,
          authorRatings[e.userProfileId],
        ),
      ),
      ...replies.map(
            (e) => _toDto(
          e,
          authors[e.userProfileId],
          currentProfile.id!,
          authorRatings[e.userProfileId],
        ),
      ),
    ];

    return MediaCommentsPageDto(
      items: items,
      nextOffset: hasMore ? offset + normalizedLimit : null,
    );
  }

  Future<void> createComment(
      Session session,
      CreateMediaCommentRequest input,
      ) async {
    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    final media = await _requireVisibleMedia(session, mediaId);
    final profile = await _repository.requireCurrentProfile(session);

    final body = _validateBody(input.body);

    UuidValue? normalizedParentId;
    if (input.parentCommentId != null && input.parentCommentId!.trim().isNotEmpty) {
      final parentId = _parseUuid(
        input.parentCommentId!,
        code: AppErrorCodes.invalidCommentId,
        key: 'error.comment.invalidId',
      );

      final parent = await _repository.loadCommentById(session, parentId);
      if (parent == null || parent.id == null || parent.mediaId != media.id) {
        throw AppApiException(
          code: AppErrorCodes.commentNotFound,
          messageKey: 'error.comment.notFound',
        );
      }

      normalizedParentId = parent.parentCommentId ?? parent.id;
    } else {
      final existingRoot =
      await _repository.loadExistingActiveRootCommentByAuthor(
        session,
        mediaId: media.id!,
        userProfileId: profile.id!,
      );

      if (existingRoot != null) {
        throw AppApiException(
          code: AppErrorCodes.reviewAlreadyExists,
          messageKey: 'error.comment.reviewExists',
        );
      }
    }

    final now = DateTime.now().toUtc();

    await _repository.insertComment(
      session,
      MediaComment(
        mediaId: media.id!,
        userProfileId: profile.id!,
        parentCommentId: normalizedParentId,
        body: body,
        containsSpoiler: input.containsSpoiler,
        createdAt: now,
        updatedAt: null,
        deletedAt: null,
      ),
    );
  }

  Future<void> updateComment(
      Session session,
      UpdateMediaCommentRequest input,
      ) async {
    final commentId = _parseUuid(
      input.commentId,
      code: AppErrorCodes.invalidCommentId,
      key: 'error.comment.invalidId',
    );

    final profile = await _repository.requireCurrentProfile(session);
    final comment = await _repository.loadCommentById(session, commentId);

    if (comment == null || comment.id == null) {
      throw AppApiException(
        code: AppErrorCodes.commentNotFound,
        messageKey: 'error.comment.notFound',
      );
    }

    if (comment.userProfileId != profile.id) {
      throw AppApiException(
        code: AppErrorCodes.commentForbidden,
        messageKey: 'error.comment.forbidden',
      );
    }

    if (comment.deletedAt != null) {
      throw AppApiException(
        code: AppErrorCodes.commentNotFound,
        messageKey: 'error.comment.notFound',
      );
    }

    final body = _validateBody(input.body);

    await _repository.updateComment(
      session,
      comment.copyWith(
        body: body,
        containsSpoiler: input.containsSpoiler,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> deleteComment(
      Session session,
      String commentIdRaw,
      ) async {
    final commentId = _parseUuid(
      commentIdRaw,
      code: AppErrorCodes.invalidCommentId,
      key: 'error.comment.invalidId',
    );

    final profile = await _repository.requireCurrentProfile(session);
    final comment = await _repository.loadCommentById(session, commentId);

    if (comment == null || comment.id == null) {
      throw AppApiException(
        code: AppErrorCodes.commentNotFound,
        messageKey: 'error.comment.notFound',
      );
    }

    if (comment.userProfileId != profile.id) {
      throw AppApiException(
        code: AppErrorCodes.commentForbidden,
        messageKey: 'error.comment.forbidden',
      );
    }

    if (comment.deletedAt != null) return;

    final now = DateTime.now().toUtc();

    await _repository.updateComment(
      session,
      comment.copyWith(
        deletedAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<MediaItem> _requireVisibleMedia(
      Session session,
      UuidValue mediaId,
      ) async {
    final media = await _repository.loadMedia(session, mediaId);

    if (media == null || media.id == null || !media.isPublished) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    final userContext = await _homeRepository.loadUserContext(session);
    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: [media],
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final canView = _visibilityPolicy.canView(
      item: media,
      userContext: userContext,
      bundle: bundle,
    );

    if (!canView) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    return media;
  }

  MediaCommentItemDto _toDto(
      MediaComment comment,
      UserProfileExtra? author,
      UuidValue currentUserProfileId,
      int? authorRating,
      ) {
    final commentId = comment.id!;
    final authorId = comment.userProfileId;

    return MediaCommentItemDto(
      id: commentId.toString(),
      mediaId: comment.mediaId.toString(),
      authorProfileId: authorId.toString(),
      authorNickname: _resolveAuthorName(author),
      body: comment.body,
      containsSpoiler: comment.containsSpoiler,
      createdAt: comment.createdAt,
      updatedAt: comment.updatedAt,
      deletedAt: comment.deletedAt,
      parentCommentId: comment.parentCommentId?.toString(),
      isMine: authorId == currentUserProfileId,
      authorRating: authorRating,
    );
  }

  String _resolveAuthorName(UserProfileExtra? author) {
    final nickname = author?.nickname?.trim();
    if (nickname != null && nickname.isNotEmpty) return nickname;
    return 'User';
  }

  String _validateBody(String raw) {
    final value = raw.trim();
    if (value.isEmpty || value.length > 2000) {
      throw AppApiException(
        code: AppErrorCodes.invalidCommentBody,
        messageKey: 'error.comment.invalidBody',
      );
    }
    return value;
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
}