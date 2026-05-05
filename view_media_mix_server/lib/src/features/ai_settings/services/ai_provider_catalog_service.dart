import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class AiProviderCatalogService {
  const AiProviderCatalogService();

  String _serverRegionLabel() {
    final value = Serverpod.instance.getPassword('aiServerRegionLabel');
    if (value == null || value.trim().isEmpty) {
      return 'Unknown';
    }
    return value.trim();
  }

  List<AiProviderDescriptor> getProviders() {
    final region = _serverRegionLabel();

    return [
      AiProviderDescriptor(
        code: 'openrouter',
        title: 'OpenRouter',
        supportedModels: const [
          'inclusionai/ling-2.6-1t:free',

          'mistralai/mistral-7b-instruct:free',

          'meta-llama/llama-3-8b-instruct:free',

          'google/gemma-7b-it:free',

          'nousresearch/nous-hermes-2-mixtral-8x7b-dpo:free',

          'openchat/openchat-7b:free',

          'huggingfaceh4/zephyr-7b-beta:free',
        ],
        defaultModel: 'inclusionai/ling-2.6-1t:free',
        fields: const [
          AiProviderFieldDescriptor(
            key: 'apiKey',
            label: 'API key',
            hint: 'sk-or-v1-...',
            isSecret: true,
            isRequired: true,
          ),
        ],
        connectionMode: 'server_proxy',
        serverRegionLabel: region,
      ),
      AiProviderDescriptor(
        code: 'openai',
        title: 'OpenAI',
        supportedModels: const [
          'gpt-4o-mini',
        ],
        defaultModel: 'gpt-4o-mini',
        fields: const [
          AiProviderFieldDescriptor(
            key: 'apiKey',
            label: 'API key',
            hint: 'sk-...',
            isSecret: true,
            isRequired: true,
          ),
        ],
        connectionMode: 'server_proxy',
        serverRegionLabel: region,
      ),
      AiProviderDescriptor(
        code: 'yandex',
        title: 'YandexGPT',
        supportedModels: const [
          'yandexgpt-lite',
        ],
        defaultModel: 'yandexgpt-lite',
        fields: const [
          AiProviderFieldDescriptor(
            key: 'apiKey',
            label: 'API key',
            hint: 'AQVN...',
            isSecret: true, isRequired: true,
          ),
          AiProviderFieldDescriptor(
            key: 'folderId',
            label: 'Folder ID',
            hint: 'b1g...',
            isSecret: false, isRequired: true,
          ),
        ],
        connectionMode: 'server_proxy',
        serverRegionLabel: region,
      ),
    ];
  }

  AiProviderDescriptor? findByCode(String code) {
    for (final item in getProviders()) {
      if (item.code == code) return item;
    }
    return null;
  }

  bool supportsModel({
    required String providerCode,
    required String modelCode,
  }) {
    final provider = findByCode(providerCode);
    if (provider == null) return false;

    return provider.supportedModels.contains(modelCode);
  }
}