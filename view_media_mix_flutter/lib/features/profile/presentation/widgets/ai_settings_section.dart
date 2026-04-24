import 'package:flutter/material.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_shadows.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';

class AiSettingsSection extends StatelessWidget {
  const AiSettingsSection({
    super.key,
    required this.providers,
    required this.configs,
    required this.isSubmitting,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onTest,
    required this.activeConnectionMode,
    required this.serverRegionLabel,
  });

  final List<AiProviderDescriptor> providers;
  final List<AiProviderConfigDto> configs;
  final bool isSubmitting;
  final VoidCallback onAdd;
  final ValueChanged<AiProviderConfigDto> onEdit;
  final ValueChanged<AiProviderConfigDto> onDelete;
  final ValueChanged<AiProviderConfigDto> onTest;
  final String activeConnectionMode;
  final String? serverRegionLabel;

  String _providerTitle(String code) {
    for (final provider in providers) {
      if (provider.code == code) return provider.title;
    }
    return code;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final connectionLabel = switch (activeConnectionMode) {
      'server_proxy' => context.l10n.profileAiConnectionModeServerProxy,
      'direct' => context.l10n.profileAiConnectionModeDirect,
      _ => activeConnectionMode,
    };

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.section(theme.brightness),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.profileAiSectionTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: isSubmitting ? null : onAdd,
                  icon: const Icon(Icons.add_rounded),
                  label: Text(context.l10n.profileAiAddProvider),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.profileAiSectionSubtitle,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatusChip(
                  label: connectionLabel,
                  emphasized: true,
                ),
                if (serverRegionLabel != null &&
                    serverRegionLabel!.trim().isNotEmpty)
                  _StatusChip(
                    label:
                    '${context.l10n.profileAiServerRegionLabel}: $serverRegionLabel',
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (configs.isEmpty)
              _AiEmptyState(
                isSubmitting: isSubmitting,
                onAdd: onAdd,
              )
            else
              Column(
                children: [
                  for (var i = 0; i < configs.length; i++) ...[
                    _AiConfigTile(
                      title: _providerTitle(configs[i].providerCode),
                      subtitle: configs[i].modelCode,
                      maskedSecret: configs[i].maskedSecret,
                      isDefault: configs[i].isDefault,
                      isEnabled: configs[i].isEnabled,
                      onEdit: () => onEdit(configs[i]),
                      onDelete: () => onDelete(configs[i]),
                      onTest: () => onTest(configs[i]),
                    ),
                    if (i != configs.length - 1)
                      const SizedBox(height: AppSpacing.md),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _AiEmptyState extends StatelessWidget {
  const _AiEmptyState({
    required this.isSubmitting,
    required this.onAdd,
  });

  final bool isSubmitting;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.38),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.18),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.smart_toy_outlined,
            size: 42,
            color: theme.colorScheme.onSurface.withOpacity(0.58),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.profileAiEmptyTitle,
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            context.l10n.profileAiEmptySubtitle,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: isSubmitting ? null : onAdd,
            icon: const Icon(Icons.add_rounded),
            label: Text(context.l10n.profileAiAddProvider),
          ),
        ],
      ),
    );
  }
}

class _AiConfigTile extends StatelessWidget {
  const _AiConfigTile({
    required this.title,
    required this.subtitle,
    required this.maskedSecret,
    required this.isDefault,
    required this.isEnabled,
    required this.onEdit,
    required this.onDelete,
    required this.onTest,
  });

  final String title;
  final String subtitle;
  final String? maskedSecret;
  final bool isDefault;
  final bool isEnabled;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTest;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final outlinedForeground = theme.brightness == Brightness.light
        ? AppColors.lightTextPrimary
        : AppColors.darkTextPrimary;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.32),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.14),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (isDefault)
                  _StatusChip(
                    label: l10n.profileAiDefaultLabel,
                  ),
                _StatusChip(
                  label: isEnabled
                      ? l10n.profileAiConfigured
                      : l10n.profileAiDisabledLabel,
                  emphasized: isEnabled,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium,
            ),
            if (maskedSecret != null && maskedSecret!.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                maskedSecret!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.66),
                ),
              ),
            ],
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: onTest,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: outlinedForeground,
                  ),
                  child: Text(l10n.profileAiTestButton),
                ),
                OutlinedButton(
                  onPressed: onEdit,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: outlinedForeground,
                  ),
                  child: Text(l10n.mediaCommentEditButton),
                ),
                TextButton(
                  onPressed: onDelete,
                  child: Text(
                    l10n.profileAiDeleteButton,
                    style: TextStyle(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    this.emphasized = false,
  });

  final String label;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: emphasized
            ? theme.colorScheme.primary.withOpacity(0.12)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: emphasized
              ? theme.colorScheme.primary.withOpacity(0.26)
              : theme.colorScheme.outline.withOpacity(0.18),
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