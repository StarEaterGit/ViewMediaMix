import 'package:serverpod/serverpod.dart';

import '../features/ai_settings/services/ai_provider_config_service.dart';
import '../generated/protocol.dart';

class AiSettingsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = AiProviderConfigService();

  Future<AiProviderSettingsBundle> getSettings(Session session) {
    return _service.getSettings(session);
  }

  Future<AiProviderConfigDto> saveConfig(
      Session session,
      SaveAiProviderConfigRequest input,
      ) {
    return _service.save(session, input);
  }

  Future<void> deleteConfig(
      Session session,
      DeleteAiProviderConfigRequest input,
      ) {
    return _service.delete(session, input);
  }

  Future<TestAiProviderConfigResultDto> testConfig(
      Session session,
      TestAiProviderConfigRequest input,
      ) {
    return _service.test(session, input);
  }
}