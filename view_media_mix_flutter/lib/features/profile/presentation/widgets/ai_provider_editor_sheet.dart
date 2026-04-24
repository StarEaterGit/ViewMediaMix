import 'package:flutter/material.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../../core/widgets/app_loader.dart';

class AiProviderEditorResult {
  const AiProviderEditorResult({
    this.configId,
    required this.providerCode,
    required this.modelCode,
    required this.secretJson,
    this.additionalInstructions,
    required this.isEnabled,
    required this.isDefault,
  });

  final String? configId;
  final String providerCode;
  final String modelCode;
  final Map<String, String> secretJson;
  final String? additionalInstructions;
  final bool isEnabled;
  final bool isDefault;
}

class AiProviderEditorSheet extends StatefulWidget {
  const AiProviderEditorSheet({
    super.key,
    required this.providers,
    this.initialConfig,
    this.isSubmitting = false,
  });

  final List<AiProviderDescriptor> providers;
  final AiProviderConfigDto? initialConfig;
  final bool isSubmitting;

  @override
  State<AiProviderEditorSheet> createState() => _AiProviderEditorSheetState();
}

class _AiProviderEditorSheetState extends State<AiProviderEditorSheet> {
  late String _providerCode;
  late String _modelCode;
  late bool _isEnabled;
  late bool _isDefault;

  final _instructionsController = TextEditingController();
  final Map<String, TextEditingController> _secretControllers = {};

  AiProviderDescriptor get _provider {
    return widget.providers.firstWhere((e) => e.code == _providerCode);
  }

  List<String> get _models => _provider.supportedModels;
  bool get _isEditing => widget.initialConfig != null;

  @override
  void initState() {
    super.initState();

    final fallbackProvider = widget.providers.first;
    final initialProviderCode =
        widget.initialConfig?.providerCode ?? fallbackProvider.code;

    final initialProvider = widget.providers.firstWhere(
          (e) => e.code == initialProviderCode,
      orElse: () => fallbackProvider,
    );

    _providerCode = initialProvider.code;
    _modelCode = widget.initialConfig?.modelCode ??
        initialProvider.defaultModel ??
        (initialProvider.supportedModels.isNotEmpty
            ? initialProvider.supportedModels.first
            : '');
    _isEnabled = widget.initialConfig?.isEnabled ?? true;
    _isDefault = widget.initialConfig?.isDefault ?? false;
    _instructionsController.text =
        widget.initialConfig?.additionalInstructions ?? '';

    for (final provider in widget.providers) {
      for (final field in provider.fields) {
        _secretControllers.putIfAbsent(
          field.key,
              () => TextEditingController(),
        );
      }
    }
  }

  @override
  void dispose() {
    _instructionsController.dispose();
    for (final controller in _secretControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onProviderChanged(String? value) {
    if (value == null) return;

    final provider = widget.providers.firstWhere((e) => e.code == value);

    setState(() {
      _providerCode = value;
      _modelCode = provider.defaultModel ??
          (provider.supportedModels.isNotEmpty
              ? provider.supportedModels.first
              : '');
    });
  }

  Map<String, String> _collectSecretJson() {
    final result = <String, String>{};

    for (final field in _provider.fields) {
      final value = _secretControllers[field.key]?.text.trim() ?? '';
      result[field.key] = value;
    }

    return result;
  }

  bool _validate() {
    if (_modelCode.trim().isEmpty) return false;

    final secretJson = _collectSecretJson();

    for (final field in _provider.fields) {
      final value = (secretJson[field.key] ?? '').trim();
      final isRequired = field.isRequired;

      if (isRequired && value.isEmpty) {
        return false;
      }
    }

    return true;
  }

  void _submit() {
    if (!_validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.errorAiInvalidSecret),
        ),
      );
      return;
    }

    Navigator.of(context).pop(
      AiProviderEditorResult(
        configId: widget.initialConfig?.id,
        providerCode: _providerCode,
        modelCode: _modelCode,
        secretJson: _collectSecretJson(),
        additionalInstructions: _instructionsController.text.trim().isEmpty
            ? null
            : _instructionsController.text.trim(),
        isEnabled: _isEnabled,
        isDefault: _isDefault,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    final connectionModeLabel = switch (_provider.connectionMode) {
      'server_proxy' => l10n.profileAiConnectionModeServerProxy,
      'direct' => l10n.profileAiConnectionModeDirect,
      _ => _provider.connectionMode,
    };

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        top: false,
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.only(
            left: AppSpacing.xl,
            right: AppSpacing.xl,
            top: AppSpacing.lg,
            bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
          ),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  _isEditing
                      ? l10n.profileAiSaveButton
                      : l10n.profileAiAddProvider,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.profileAiSecretHint,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _InfoChip(label: connectionModeLabel),
                      if ((_provider.serverRegionLabel ?? '').trim().isNotEmpty)
                        _InfoChip(
                          label:
                          '${l10n.profileAiServerRegionLabel}: ${_provider.serverRegionLabel}',
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                DropdownButtonFormField<String>(
                  value: _providerCode,
                  items: widget.providers
                      .map(
                        (e) => DropdownMenuItem<String>(
                      value: e.code,
                      child: Text(e.title),
                    ),
                  )
                      .toList(),
                  onChanged: _isEditing ? null : _onProviderChanged,
                  decoration: InputDecoration(
                    labelText: l10n.profileAiProviderLabel,
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _modelCode.isEmpty ? null : _modelCode,
                  items: _models
                      .map(
                        (e) => DropdownMenuItem<String>(
                      value: e,
                      child: Text(e),
                    ),
                  )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _modelCode = value);
                  },
                  decoration: InputDecoration(
                    labelText: l10n.profileAiModelLabel,
                  ),
                ),
                const SizedBox(height: 12),
                ..._provider.fields.map(
                      (field) {
                    final localizedLabel =
                    _localizedFieldLabel(context, field.key, field.label);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextField(
                        controller: _secretControllers[field.key],
                        obscureText: field.isSecret,
                        autofillHints: field.key.toLowerCase().contains('key')
                            ? const [AutofillHints.password]
                            : null,
                        decoration: InputDecoration(
                          labelText: localizedLabel,
                          hintText: field.hint,
                        ),
                      ),
                    );
                  },
                ),
                TextField(
                  controller: _instructionsController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: l10n.profileAiAdditionalInstructionsLabel,
                    hintText: l10n.profileAiAdditionalInstructionsHint,
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: _isEnabled,
                  title: Text(l10n.profileAiEnabledLabel),
                  onChanged: (value) => setState(() => _isEnabled = value),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: _isDefault,
                  title: Text(l10n.profileAiDefaultLabel),
                  onChanged: (value) => setState(() => _isDefault = value),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: widget.isSubmitting ? null : _submit,
                    child: widget.isSubmitting
                        ? const AppLoader()
                        : Text(l10n.profileAiSaveButton),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _localizedFieldLabel(
      BuildContext context,
      String fieldKey,
      String fallback,
      ) {
    final key = fieldKey.toLowerCase();

    if (key.contains('api') && key.contains('key')) {
      return context.l10n.profileAiApiKeyLabel;
    }
    if (key.contains('base') && key.contains('url')) {
      return context.l10n.profileAiBaseUrlLabel;
    }
    if (key.contains('folder') && key.contains('id')) {
      return context.l10n.profileAiFolderIdLabel;
    }

    return fallback;
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.4),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.16),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        child: Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}