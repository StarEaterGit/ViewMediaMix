import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../home/domain/home_models.dart';

enum MediaMenuAction {
  addToList,
  removeFromCurrentList,
  rate,
  hide,
  excludeFromRecommendations,
}

class MediaActionMenuSheet extends StatelessWidget {
  const MediaActionMenuSheet({
    super.key,
    required this.item,
    this.currentListTitle,
  });

  final MediaCardVm item;
  final String? currentListTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 18),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    item.imageUrl,
                    width: 48,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 48,
                      height: 64,
                      color: theme.colorScheme.surfaceContainerHighest,
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image_outlined),
                    ),
                  ),
                ),
                title: Text(item.title),
                subtitle: Text(item.genres.join(', ')),
              ),
              const SizedBox(height: 8),
              _ActionTile(
                icon: Icons.playlist_add_rounded,
                title: context.l10n.mediaActionAddToList,
                subtitle: context.l10n.mediaActionAddToListSubtitle,
                onTap: () => Navigator.of(context).pop(MediaMenuAction.addToList),
              ),
              if (currentListTitle != null)
                _ActionTile(
                  icon: Icons.playlist_remove_rounded,
                  title: context.l10n.mediaActionRemoveFromList,
                  subtitle: context.l10n.mediaActionRemoveFromListSubtitle(
                    currentListTitle!,
                  ),
                  onTap: () => Navigator.of(context)
                      .pop(MediaMenuAction.removeFromCurrentList),
                ),
              _ActionTile(
                icon: Icons.star_outline_rounded,
                title: context.l10n.mediaActionRate,
                subtitle: context.l10n.mediaActionRateSubtitle,
                onTap: () => Navigator.of(context).pop(MediaMenuAction.rate),
              ),
              _ActionTile(
                icon: Icons.visibility_off_outlined,
                title: context.l10n.mediaActionHide,
                subtitle: context.l10n.mediaActionHideSubtitle,
                onTap: () => Navigator.of(context).pop(MediaMenuAction.hide),
              ),
              _ActionTile(
                icon: Icons.block_outlined,
                title: context.l10n.mediaActionExclude,
                subtitle: context.l10n.mediaActionExcludeSubtitle,
                onTap: () => Navigator.of(context)
                    .pop(MediaMenuAction.excludeFromRecommendations),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }
}