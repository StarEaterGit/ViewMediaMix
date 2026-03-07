import 'package:serverpod_admin_server/serverpod_admin_server.dart' as admin;

import '../generated/protocol.dart';

void registerAdminModule() {
  admin.configureAdminModule((registry) {
    // Users
    registry.register<UserProfileExtra>();
    registry.register<UserSettings>();

    // Catalog dictionaries
    registry.register<MediaType>();
    registry.register<MediaTypeTranslation>();

    registry.register<Genre>();
    registry.register<GenreTranslation>();

    registry.register<ExternalProvider>();
    registry.register<ExternalProviderTranslation>();

    // Media catalog
    registry.register<MediaItem>();
    registry.register<MediaTranslation>();
    registry.register<MediaAlias>();
    registry.register<MediaGenre>();
    registry.register<MediaCountryPolicy>();
    registry.register<MediaFrame>();
    registry.register<MediaExternalLink>();

    // User interactions
    registry.register<MediaComment>();
    registry.register<MediaRating>();
    registry.register<UserMediaState>();
    registry.register<UserList>();
    registry.register<UserListItem>();

    // Recommendation/cache tables intentionally skipped for now:
    // registry.register<RecommendationBatch>();
    // registry.register<UserRecommendation>();
    // registry.register<UserTasteProfile>();
    // registry.register<MediaFeatureProfile>();
  });
}