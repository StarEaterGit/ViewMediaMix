import 'package:serverpod/serverpod.dart';

import '../features/search/services/media_search_service.dart';
import '../generated/protocol.dart';


class SearchEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaSearchService();

  Future<MediaSearchFiltersDto> getFilters(
      Session session, {
        String? locale,
      }) {
    return _service.getFilters(
      session,
      localeOverride: locale,
    );
  }

  Future<MediaSearchPageDto> search(
      Session session,
      MediaSearchRequest input, {
        String? locale,
      }) {
    return _service.search(
      session,
      input,
      localeOverride: locale,
    );
  }
}