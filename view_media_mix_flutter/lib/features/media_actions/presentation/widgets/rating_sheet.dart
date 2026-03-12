import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';

class RatingSheet extends StatefulWidget {
  const RatingSheet({
    super.key,
    this.initialScore,
  });

  final int? initialScore;

  @override
  State<RatingSheet> createState() => _RatingSheetState();
}

class _RatingSheetState extends State<RatingSheet> {
  final GlobalKey _starsKey = GlobalKey();

  late int _selectedScore;

  @override
  void initState() {
    super.initState();
    _selectedScore = widget.initialScore ?? 0;
  }

  void _updateFromGlobalPosition(Offset globalPosition) {
    final context = _starsKey.currentContext;
    if (context == null) return;

    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;

    final local = box.globalToLocal(globalPosition);
    final width = box.size.width;

    if (width <= 0) return;

    final normalized = (local.dx / width).clamp(0.0, 0.999999);
    final nextScore = (normalized * 5).floor() + 1;

    if (nextScore != _selectedScore) {
      setState(() {
        _selectedScore = nextScore.clamp(1, 5);
      });
    }
  }

  String _labelForScore(BuildContext context, int score) {
    final l10n = context.l10n;

    switch (score) {
      case 1:
        return l10n.ratingValue1;
      case 2:
        return l10n.ratingValue2;
      case 3:
        return l10n.ratingValue3;
      case 4:
        return l10n.ratingValue4;
      case 5:
        return l10n.ratingValue5;
      default:
        return l10n.ratingChooseHint;
    }
  }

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
                  context.l10n.mediaActionRate,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.l10n.ratingDragHint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.72),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Text(
                  _labelForScore(context, _selectedScore),
                  key: ValueKey(_selectedScore),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                key: _starsKey,
                behavior: HitTestBehavior.opaque,
                onHorizontalDragStart: (details) {
                  _updateFromGlobalPosition(details.globalPosition);
                },
                onHorizontalDragUpdate: (details) {
                  _updateFromGlobalPosition(details.globalPosition);
                },
                onTapDown: (details) {
                  _updateFromGlobalPosition(details.globalPosition);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (index) {
                      final score = index + 1;
                      final active = score <= _selectedScore;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedScore = score;
                          });
                        },
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 160),
                          scale: active ? 1.06 : 1,
                          child: Icon(
                            active
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: 42,
                            color: active
                                ? AppColors.brand
                                : theme.colorScheme.outline,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _selectedScore == 0
                      ? null
                      : () => Navigator.of(context).pop(_selectedScore),
                  child: Text(context.l10n.ratingSaveButton),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pop(null),
                child: Text(context.l10n.mediaActionClearRating),
              ),
            ],
          ),
        ),
      ),
    );
  }
}