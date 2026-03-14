import 'package:serverpod/serverpod.dart';

import '../features/user_profile/services/profile_hub_service.dart';
import '../generated/protocol.dart';

class ProfileHubEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = ProfileHubService();

  Future<ProfileOverviewDto> getOverview(Session session) {
    return _service.getOverview(session);
  }

  Future<UserPreferencesDto> updateSettings(
      Session session,
      UpdateUserPreferencesRequest input,
      ) {
    return _service.updateSettings(session, input);
  }

  Future<ProfileMediaPageDto> getHiddenItems(
      Session session, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getHiddenItems(
      session,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<ProfileMediaPageDto> getHistoryItems(
      Session session, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getHistoryItems(
      session,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }

  Future<ProfileMediaPageDto> getExcludedItems(
      Session session, {
        String? locale,
        int offset = 0,
        int limit = 20,
      }) {
    return _service.getExcludedItems(
      session,
      localeOverride: locale,
      offset: offset,
      limit: limit,
    );
  }
}