import 'package:serverpod/serverpod.dart';

import '../features/library/services/library_service.dart';
import '../generated/protocol.dart';

class LibraryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = LibraryService();

  Future<LibraryOverviewDto> getOverview(
      Session session, {
        String? locale,
      }) {
    return _service.getOverview(
      session,
      localeOverride: locale,
    );
  }

  Future<LibraryMediaPageDto> getFavoritesItems(
      Session session, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getFavoritesItems(
      session,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<LibraryMediaPageDto> getUserListItems(
      Session session,
      String listId, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getUserListItems(
      session,
      listId,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<LibraryMediaPageDto> getRatedItems(
      Session session,
      int score, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getRatedItems(
      session,
      score,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<LibraryMediaPageDto> getItemsByType(
      Session session,
      String mediaTypeCode, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getItemsByType(
      session,
      mediaTypeCode,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<String> getFavoritesShareText(
      Session session, {
        String? locale,
      }) {
    return _service.getFavoritesShareText(
      session,
      localeOverride: locale,
    );
  }

  Future<String> getUserListShareText(
      Session session,
      String listId, {
        String? locale,
      }) {
    return _service.getUserListShareText(
      session,
      listId,
      localeOverride: locale,
    );
  }
}