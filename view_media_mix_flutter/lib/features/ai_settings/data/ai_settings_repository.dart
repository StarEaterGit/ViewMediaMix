import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';

class AiSettingsRepository {
  AiSettingsRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Client get _client => _clientFactory.client;

  Future<AiProviderSettingsBundle> fetchSettings() {
    return _client.aiSettings.getSettings();
  }

  Future<AiProviderConfigDto> saveConfig({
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

  Future<void> deleteConfig(String configId) {
    return _client.aiSettings.deleteConfig(
      DeleteAiProviderConfigRequest(
        configId: configId,
      ),
    );
  }

  Future<TestAiProviderConfigResultDto> testConfig({
    String? configId,
    required String providerCode,
    required String modelCode,
    required Map<String, String> secretJson,
  }) {
    return _client.aiSettings.testConfig(
      TestAiProviderConfigRequest(
        configId: configId,
        providerCode: providerCode,
        modelCode: modelCode,
        secretJson: secretJson,
      ),
    );
  }
}