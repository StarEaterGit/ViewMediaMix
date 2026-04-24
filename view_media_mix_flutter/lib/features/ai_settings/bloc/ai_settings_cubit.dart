import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../data/ai_settings_repository.dart';
import '../domain/ai_settings_models.dart';

enum AiSettingsStatus {
  initial,
  loading,
  success,
  failure,
}

class AiSettingsState {
  const AiSettingsState({
    required this.status,
    this.data,
    this.errorMessage,
    this.isSubmitting = false,
  });

  const AiSettingsState.initial()
      : status = AiSettingsStatus.initial,
        data = null,
        errorMessage = null,
        isSubmitting = false;

  final AiSettingsStatus status;
  final AiSettingsVm? data;
  final String? errorMessage;
  final bool isSubmitting;

  AiSettingsState copyWith({
    AiSettingsStatus? status,
    AiSettingsVm? data,
    String? errorMessage,
    bool? isSubmitting,
    bool clearError = false,
  }) {
    return AiSettingsState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class AiSettingsCubit extends Cubit<AiSettingsState> {
  AiSettingsCubit(this._repository) : super(const AiSettingsState.initial());

  final AiSettingsRepository _repository;

  Future<void> load() async {
    emit(
      state.copyWith(
        status: AiSettingsStatus.loading,
        clearError: true,
      ),
    );

    try {
      final bundle = await _repository.fetchSettings();

      emit(
        state.copyWith(
          status: AiSettingsStatus.success,
          data: AiSettingsVm(
            providers: bundle.providers,
            configs: bundle.configs,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AiSettingsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<TestAiProviderConfigResultDto> testConfig({
    String? configId,
    required String providerCode,
    required String modelCode,
    required Map<String, String> secretJson,
  }) async {
    return _repository.testConfig(
      configId: configId,
      providerCode: providerCode,
      modelCode: modelCode,
      secretJson: secretJson,
    );
  }

  Future<void> saveConfig({
    String? configId,
    required String providerCode,
    required String modelCode,
    required Map<String, String> secretJson,
    String? additionalInstructions,
    required bool isEnabled,
    required bool isDefault,
  }) async {
    emit(state.copyWith(isSubmitting: true, clearError: true));

    try {
      await _repository.saveConfig(
        configId: configId,
        providerCode: providerCode,
        modelCode: modelCode,
        secretJson: secretJson,
        additionalInstructions: additionalInstructions,
        isEnabled: isEnabled,
        isDefault: isDefault,
      );

      await load();

      emit(state.copyWith(isSubmitting: false));
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> deleteConfig(String configId) async {
    emit(state.copyWith(isSubmitting: true, clearError: true));

    try {
      await _repository.deleteConfig(configId);
      await load();
      emit(state.copyWith(isSubmitting: false));
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}