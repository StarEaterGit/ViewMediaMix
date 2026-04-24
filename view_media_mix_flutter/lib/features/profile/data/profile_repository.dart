import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../../../core/config/app_env.dart';
import '../../home/domain/home_models.dart';
import '../domain/profile_models.dart';

class ProfileRepository {
  ProfileRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Client get _client => _clientFactory.client;

  Future<ProfileVm> fetchOverview() async {
    final overview = await _client.profileHub.getOverview();
    final authProfile = await _client.userProfileEdit.get();
    final aiSettings = await _client.aiSettings.getSettings();

    return _mapProfile(
      overview: overview,
      authProfile: authProfile,
      aiSettings: aiSettings,
    );
  }

  Future<ProfileVm> updateSettings({
    required String themeMode,
    required String interfaceLocale,
    required bool showSensitiveGenres,
    required String recommendationAlgorithm,
  }) async {
    final settings = await _client.profileHub.updateSettings(
      UpdateUserPreferencesRequest(
        themeMode: themeMode,
        interfaceLocale: interfaceLocale,
        showSensitiveGenres: showSensitiveGenres,
        recommendationAlgorithm: recommendationAlgorithm,
      ),
    );

    final overview = await _client.profileHub.getOverview();
    final authProfile = await _client.userProfileEdit.get();
    final aiSettings = await _client.aiSettings.getSettings();

    return _mapProfile(
      overview: overview.copyWith(settings: settings),
      authProfile: authProfile,
      aiSettings: aiSettings,
    );
  }

  Future<void> setAvatar(XFile file) async {
    final bytes = await file.readAsBytes();
    final data = ByteData.view(bytes.buffer);
    await _client.userProfileEdit.setUserImage(data);
  }

  Future<void> removeAvatar() {
    return _client.userProfileEdit.removeUserImage();
  }

  Future<ProfileMediaPageVm> fetchHiddenPage({
    required String localeCode,
    required int offset,
    required int limit,
  }) async {
    final page = await _client.profileHub.getHiddenItems(
      locale: localeCode,
      offset: offset,
      limit: limit,
    );

    return ProfileMediaPageVm(
      items: page.items.map(_mapCard).toList(),
      nextOffset: page.nextOffset,
    );
  }

  Future<ProfileMediaPageVm> fetchHistoryPage({
    required String localeCode,
    required int offset,
    required int limit,
  }) async {
    final page = await _client.profileHub.getHistoryItems(
      locale: localeCode,
      offset: offset,
      limit: limit,
    );

    return ProfileMediaPageVm(
      items: page.items.map(_mapCard).toList(),
      nextOffset: page.nextOffset,
    );
  }

  Future<ProfileMediaPageVm> fetchExcludedPage({
    required String localeCode,
    required int offset,
    required int limit,
  }) async {
    final page = await _client.profileHub.getExcludedItems(
      locale: localeCode,
      offset: offset,
      limit: limit,
    );

    return ProfileMediaPageVm(
      items: page.items.map(_mapCard).toList(),
      nextOffset: page.nextOffset,
    );
  }

  Future<void> unhideMedia(String mediaId) {
    return _client.mediaState.setVisibility(
      SetMediaVisibilityRequest(
        mediaId: mediaId,
        isHidden: false,
        excludeFromRecommendations: false,
      ),
    );
  }

  Future<void> includeInRecommendations(String mediaId) {
    return _client.mediaState.setVisibility(
      SetMediaVisibilityRequest(
        mediaId: mediaId,
        isHidden: false,
        excludeFromRecommendations: false,
      ),
    );
  }

  Future<AiProviderSettingsBundle> fetchAiSettings() {
    return _client.aiSettings.getSettings();
  }

  Future<AiProviderConfigDto> saveAiProviderConfig({
    String? configId,
    required String providerCode,
    required String modelCode,
    required Map<String, String> secretJson,
    String? additionalInstructions,
    required bool isEnabled,
    required bool isDefault,
  }) {
    return _client.aiSettings.saveConfig(
      SaveAiProviderConfigRequest(
        configId: configId,
        providerCode: providerCode,
        modelCode: modelCode,
        secretJson: secretJson,
        additionalInstructions: additionalInstructions,
        isEnabled: isEnabled,
        isDefault: isDefault,
      ),
    );
  }

  Future<void> deleteAiProviderConfig({
    required String configId,
  }) {
    return _client.aiSettings.deleteConfig(
      DeleteAiProviderConfigRequest(
        configId: configId,
      ),
    );
  }

  Future<TestAiProviderConfigResultDto> testAiProviderConfig({
    required String providerCode,
    required String modelCode,
    required Map<String, String> secretJson,
  }) {
    return _client.aiSettings.testConfig(
      TestAiProviderConfigRequest(
        providerCode: providerCode,
        modelCode: modelCode,
        secretJson: secretJson,
      ),
    );
  }

  ProfileVm _mapProfile({
    required ProfileOverviewDto overview,
    required UserProfileModel authProfile,
    required AiProviderSettingsBundle aiSettings,
  }) {
    final p = overview.profile;
    final s = overview.settings;
    final a = overview.activity;

    return ProfileVm(
      id: p.id,
      authUserId: p.authUserId,
      nickname: p.nickname,
      email: authProfile.email,
      avatarUrl: _normalizeAvatarUrl(authProfile.imageUrl),
      countryCode: p.countryCode,
      birthDate: p.birthDate,
      preferredLocale: p.preferredLocale,
      isCompleted: p.isCompleted,
      themeMode: s.themeMode,
      interfaceLocale: s.interfaceLocale,
      showSensitiveGenres: s.showSensitiveGenres,
      recommendationAlgorithm: s.recommendationAlgorithm,
      hiddenCount: a.hiddenCount,
      historyCount: a.historyCount,
      excludedCount: a.excludedCount,
      favoritesCount: a.favoritesCount,
      ratedCount: a.ratedCount,
      listsCount: a.listsCount,
      aiProviders: aiSettings.providers,
      aiConfigs: aiSettings.configs,
      aiConnectionMode: _resolveConnectionMode(aiSettings),
      aiServerRegionLabel: _resolveServerRegionLabel(aiSettings),
    );
  }

  MediaCardVm _mapCard(HomeMediaCardDto dto) {
    return MediaCardVm(
      id: dto.id,
      mediaTypeCode: dto.mediaTypeCode,
      title: dto.title,
      imageUrl: dto.imageUrl,
      trailerUrl: dto.trailerUrl,
      rating: dto.rating,
      genres: dto.genres,
      isFavorite: dto.isFavorite,
    );
  }

  String _resolveConnectionMode(AiProviderSettingsBundle bundle) {
    final providers = bundle.providers;
    if (providers.isEmpty) return 'server_proxy';

    final preferred = providers.firstWhere(
          (e) => e.connectionMode.trim().isNotEmpty,
      orElse: () => providers.first,
    );

    final value = preferred.connectionMode.trim();
    if (value.isEmpty) return 'server_proxy';
    return value;
  }

  String? _resolveServerRegionLabel(AiProviderSettingsBundle bundle) {
    for (final provider in bundle.providers) {
      final value = provider.serverRegionLabel?.trim();
      if (value != null && value.isNotEmpty) {
        return value;
      }
    }
    return null;
  }

  String? _normalizeAvatarUrl(dynamic rawUrl) {
    final raw = rawUrl?.toString();
    if (raw == null || raw.trim().isEmpty) return null;

    final imageUri = Uri.tryParse(raw.trim());
    if (imageUri == null) return raw.trim();

    final isLocalhost =
        imageUri.host == 'localhost' || imageUri.host == '127.0.0.1';

    if (!isLocalhost) {
      return imageUri.toString();
    }

    final appServerUri = Uri.parse(AppEnv.serverUrl);

    return imageUri.replace(
      scheme: appServerUri.scheme,
      host: appServerUri.host,
      port: appServerUri.hasPort ? appServerUri.port : null,
    ).toString();
  }
}