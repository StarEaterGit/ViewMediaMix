import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';

enum UserListManageAction {
  rename,
  delete,
  share,
}

class UserListManageSheet extends StatelessWidget {
  const UserListManageSheet({
    super.key,
    required this.title,
    this.allowRename = true,
    this.allowDelete = true,
    this.allowShare = true,
  });

  final String title;
  final bool allowRename;
  final bool allowDelete;
  final bool allowShare;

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
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 12),
              if (allowShare)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.share_outlined),
                  title: Text(context.l10n.shareButton),
                  onTap: () => Navigator.of(context).pop(UserListManageAction.share),
                ),
              if (allowRename)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(context.l10n.renameButton),
                  onTap: () =>
                      Navigator.of(context).pop(UserListManageAction.rename),
                ),
              if (allowDelete)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    context.l10n.deleteButton,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  onTap: () =>
                      Navigator.of(context).pop(UserListManageAction.delete),
                ),
            ],
          ),
        ),
      ),
    );
  }
}