import 'package:flutter/material.dart';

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

    final bgColor = selected
        ? theme.colorScheme.primary.withOpacity(0.14)
        : theme.colorScheme.surface;

    final borderColor = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.outlineVariant;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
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
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(bucket.title),
                  const SizedBox(width: 8),
                  Text(
                    bucket.count.toString(),
                    style: theme.textTheme.bodySmall,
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
                icon: const Icon(Icons.more_horiz_rounded),
                visualDensity: VisualDensity.compact,
                splashRadius: 18,
              ),
            ),
        ],
      ),
    );
  }
}