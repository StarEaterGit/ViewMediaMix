import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';
import '../repositories/ai_provider_config_store.dart';
import 'ai_key_cipher.dart';
import 'ai_provider_catalog_service.dart';

class AiProviderConfigService {
  AiProviderConfigService({
    AiProviderConfigStore? store,
    AiProviderCatalogService? catalog,
    AiKeyCipher? cipher,
  })  : _store = store ?? const AiProviderConfigStore(),
        _catalog = catalog ?? const AiProviderCatalogService(),
        _cipher = cipher ?? AiKeyCipher();

  final AiProviderConfigStore _store;
  final AiProviderCatalogService _catalog;
  final AiKeyCipher _cipher;

  Future<AiProviderSettingsBundle> getSettings(Session session) async {
    final profile = await _store.requireCurrentProfile(session);
    final rows = await _store.loadByUser(session, profile.id!);

    final providers = _catalog.getProviders();
    final region = Serverpod.instance.getPassword('aiServerRegionLabel')?.trim();

    return AiProviderSettingsBundle(
      providers: providers,
      configs: rows.map(_toDto).toList(),
      activeConnectionMode: 'server_proxy',
      serverRegionLabel: (region == null || region.isEmpty) ? null : region,
    );
  }

  Future<AiProviderConfigDto> save(
      Session session,
      SaveAiProviderConfigRequest input,
      ) async {
    final profile = await _store.requireCurrentProfile(session);

    _validateProviderAndModel(
      providerCode: input.providerCode,
      modelCode: input.modelCode,
    );
    _validateSecret(
      providerCode: input.providerCode,
      secretJson: input.secretJson,
    );

    final now = DateTime.now().toUtc();
    final encryptedSecret = _cipher.encryptJson(input.secretJson);

    AiProviderConfig row;

    if (input.configId != null && input.configId!.trim().isNotEmpty) {
      final configId = _parseUuid(
        input.configId!,
        code: AppErrorCodes.invalidAiConfigId,
        key: 'error.ai.invalidConfigId',
      );

      final existing = await _store.loadOwnedById(
        session,
        userProfileId: profile.id!,
        configId: configId,
      );

      if (existing == null || existing.id == null) {
        throw AppApiException(
          code: AppErrorCodes.aiConfigNotFound,
          messageKey: 'error.ai.configNotFound',
        );
      }

      if (input.isDefault) {
        await _store.clearDefaultFlag(
          session,
          userProfileId: profile.id!,
          ignoreConfigId: existing.id,
        );
      }

      row = existing.copyWith(
        providerCode: input.providerCode,
        modelCode: input.modelCode,
        encryptedSecretJson: encryptedSecret,
        additionalInstructions:
        input.additionalInstructions?.trim().isEmpty == true
            ? null
            : input.additionalInstructions?.trim(),
        isEnabled: input.isEnabled,
        isDefault: input.isDefault,
        updatedAt: now,
      );

      row = await _store.update(session, row);
    } else {
      if (input.isDefault) {
        await _store.clearDefaultFlag(
          session,
          userProfileId: profile.id!,
          ignoreConfigId: null,
        );
      }

      row = await _store.insert(
        session,
        AiProviderConfig(
          userProfileId: profile.id!,
          providerCode: input.providerCode,
          modelCode: input.modelCode,
          encryptedSecretJson: encryptedSecret,
          additionalInstructions:
          input.additionalInstructions?.trim().isEmpty == true
              ? null
              : input.additionalInstructions?.trim(),
          isEnabled: input.isEnabled,
          isDefault: input.isDefault,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    return _toDto(row);
  }

  Future<void> delete(
      Session session,
      DeleteAiProviderConfigRequest input,
      ) async {
    final profile = await _store.requireCurrentProfile(session);
    final configId = _parseUuid(
      input.configId,
      code: AppErrorCodes.invalidAiConfigId,
      key: 'error.ai.invalidConfigId',
    );

    final existing = await _store.loadOwnedById(
      session,
      userProfileId: profile.id!,
      configId: configId,
    );

    if (existing == null || existing.id == null) {
      throw AppApiException(
        code: AppErrorCodes.aiConfigNotFound,
        messageKey: 'error.ai.configNotFound',
      );
    }

    await _store.delete(session, existing);
  }

  Future<TestAiProviderConfigResultDto> test(
      Session session,
      TestAiProviderConfigRequest input,
      ) async {
    final profile = await _store.requireCurrentProfile(session);

    Map<String, String> effectiveSecret = Map<String, String>.from(input.secretJson);
    String providerCode = input.providerCode;
    String modelCode = input.modelCode;

    if ((effectiveSecret.isEmpty || _allSecretsEmpty(effectiveSecret)) &&
        input.configId != null &&
        input.configId!.trim().isNotEmpty) {
      final configId = _parseUuid(
        input.configId!,
        code: AppErrorCodes.invalidAiConfigId,
        key: 'error.ai.invalidConfigId',
      );

      final existing = await _store.loadOwnedById(
        session,
        userProfileId: profile.id!,
        configId: configId,
      );

      if (existing == null || existing.id == null) {
        throw AppApiException(
          code: AppErrorCodes.aiConfigNotFound,
          messageKey: 'error.ai.configNotFound',
        );
      }

      providerCode = existing.providerCode;
      modelCode = existing.modelCode;
      effectiveSecret = _cipher.decryptJson(existing.encryptedSecretJson);
    }

    _validateProviderAndModel(
      providerCode: providerCode,
      modelCode: modelCode,
    );

    _validateSecret(
      providerCode: providerCode,
      secretJson: effectiveSecret,
    );

    final message = switch (providerCode) {
      'openrouter' => 'Подключение к OpenRouter выглядит корректным.',
      'openai' => 'Подключение к OpenAI выглядит корректным.',
      'yandex' => 'Подключение к YandexGPT выглядит корректным.',
      _ => 'Конфигурация провайдера выглядит корректной.',
    };

    return TestAiProviderConfigResultDto(
      success: true,
      message: message,
    );
  }

  bool _allSecretsEmpty(Map<String, String> secretJson) {
    for (final value in secretJson.values) {
      if (value.trim().isNotEmpty) return false;
    }
    return true;
  }

  AiProviderConfigDto _toDto(AiProviderConfig row) {
    final secret = _cipher.decryptJson(row.encryptedSecretJson);

    return AiProviderConfigDto(
      id: row.id.toString(),
      providerCode: row.providerCode,
      modelCode: row.modelCode,
      additionalInstructions: row.additionalInstructions,
      isEnabled: row.isEnabled,
      isDefault: row.isDefault,
      hasSecret: secret.isNotEmpty,
      maskedSecret: _cipher.maskSecret(secret),
      updatedAt: row.updatedAt,
    );
  }

  void _validateProviderAndModel({
    required String providerCode,
    required String modelCode,
  }) {
    if (_catalog.findByCode(providerCode) == null ||
        !_catalog.supportsModel(
          providerCode: providerCode,
          modelCode: modelCode,
        )) {
      throw AppApiException(
        code: AppErrorCodes.aiProviderUnsupported,
        messageKey: 'error.ai.providerUnsupported',
      );
    }
  }

  void _validateSecret({
    required String providerCode,
    required Map<String, String> secretJson,
  }) {
    final provider = _catalog.findByCode(providerCode);
    if (provider == null) {
      throw AppApiException(
        code: AppErrorCodes.aiProviderUnsupported,
        messageKey: 'error.ai.providerUnsupported',
      );
    }

    for (final field in provider.fields.where((e) => e.isRequired)) {
      final value = secretJson[field.key]?.trim();
      if (value == null || value.isEmpty) {
        throw AppApiException(
          code: AppErrorCodes.aiProviderInvalidSecret,
          messageKey: 'error.ai.invalidSecret',
        );
      }
    }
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