import 'package:equatable/equatable.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

enum AiSettingsStatus {
  initial,
  loading,
  success,
  failure,
}

class AiSettingsState extends Equatable {
  const AiSettingsState({
    required this.status,
    this.bundle,
    this.errorMessage,
    this.isSaving = false,
    this.isTesting = false,
    this.isDeleting = false,
  });

  const AiSettingsState.initial()
      : this(status: AiSettingsStatus.initial);

  final AiSettingsStatus status;
  final AiProviderSettingsBundle? bundle;
  final String? errorMessage;
  final bool isSaving;
  final bool isTesting;
  final bool isDeleting;

  AiSettingsState copyWith({
    AiSettingsStatus? status,
    AiProviderSettingsBundle? bundle,
    String? errorMessage,
    bool? isSaving,
    bool? isTesting,
    bool? isDeleting,
    bool clearError = false,
  }) {
    return AiSettingsState(
      status: status ?? this.status,
      bundle: bundle ?? this.bundle,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isSaving: isSaving ?? this.isSaving,
      isTesting: isTesting ?? this.isTesting,
      isDeleting: isDeleting ?? this.isDeleting,
    );
  }

  @override
  List<Object?> get props => [
    status,
    bundle,
    errorMessage,
    isSaving,
    isTesting,
    isDeleting,
  ];
}
