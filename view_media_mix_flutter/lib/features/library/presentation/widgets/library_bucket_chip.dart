import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../domain/library_models.dart';

class LibraryBucketChip extends StatelessWidget {
  const LibraryBucketChip({
    super.key,
    required this.bucket,
    required this.selected,
    required this.onTap,
    this.onMore,
  });

  final LibraryBucketVm bucket;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final backgroundColor =
    selected ? AppColors.accent : theme.colorScheme.surface;

    final borderColor = selected
        ? AppColors.accent
        : theme.colorScheme.outline.withOpacity(0.55);

    final textColor = selected
        ? Colors.black.withOpacity(0.88)
        : theme.colorScheme.onSurface.withOpacity(0.82);

    final countColor = selected
        ? Colors.black.withOpacity(0.68)
        : theme.colorScheme.onSurface.withOpacity(0.62);

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    bucket.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      fontWeight:
                      selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '(${bucket.count})',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: countColor,
                      fontWeight:
                      selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (onMore != null)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: IconButton(
                onPressed: onMore,
                icon: Icon(
                  Icons.more_horiz_rounded,
                  color: textColor,
                ),
                visualDensity: VisualDensity.compact,
                splashRadius: 18,
              ),
            ),
        ],
      ),
    );
  }
}