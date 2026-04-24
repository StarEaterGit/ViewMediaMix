import 'package:equatable/equatable.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

class AiSettingsVm extends Equatable {
  const AiSettingsVm({
    required this.providers,
    required this.configs,
  });

  final List<AiProviderDescriptor> providers;
  final List<AiProviderConfigDto> configs;

  @override
  List<Object?> get props => [providers, configs];
}