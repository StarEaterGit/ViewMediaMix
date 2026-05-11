import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/design_system/tokens/app_colors.dart';
import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_shadows.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/settings/app_settings_state.dart';
import '../../../core/widgets/app_loader.dart';
import '../../home/presentation/widgets/media_preview.dart';
import '../../media_detail/presentation/widgets/media_detail_page.dart';
import '../bloc/recommendations_cubit.dart';
import '../bloc/recommendations_state.dart';
import '../data/recommendations_repository.dart';
import '../domain/recommendation_models.dart';

class RecommendationsPage extends StatefulWidget {
  const RecommendationsPage({super.key});

  @override
  State<RecommendationsPage> createState() => _RecommendationsPageState();
}

class _RecommendationsPageState extends State<RecommendationsPage>
    with AutomaticKeepAliveClientMixin<RecommendationsPage> {
  late final RecommendationsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = RecommendationsCubit(context.read<RecommendationsRepository>())
      ..initialize(
        localeCode: context.read<AppSettingsCubit>().state.locale.languageCode,
      );
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  Future<void> _openTypesSheet(
      RecommendationsState state,
      ) async {
    final config = state.config;
    if (config == null) return;

    final result = await showModalBottomSheet<List<String>>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _RecommendationTypesSheet(
        config: config,
        initialSelectedTypeCodes: state.selectedTypeCodes,
      ),
    );

    if (!mounted || result == null) return;

    try {
      await _cubit.setTypes(
        localeCode: _localeCode,
        typeCodes: result,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _handleClearAll() async {
    try {
      await _cubit.clearAll(
        localeCode: _localeCode,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.recommendationClearDone)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  void _showFallbackSnackBar(
      BuildContext context,
      RecommendationsState state,
      ) {
    final message = _fallbackNoticeText(
      context,
      state.fallbackNoticeCode,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
          content: Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(message),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider.value(
      value: _cubit,
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppSettingsCubit, AppSettingsState>(
            listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
            listener: (context, state) {
              _cubit.initialize(
                localeCode: state.locale.languageCode,
              );
            },
          ),
          BlocListener<RecommendationsCubit, RecommendationsState>(
            listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
                current.errorMessage != null,
            listener: (context, state) {
              final message =
              AppExceptionMapper.map(context, state.errorMessage!);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
          ),
          BlocListener<RecommendationsCubit, RecommendationsState>(
            listenWhen: (previous, current) =>
            previous.fallbackNoticeCode != current.fallbackNoticeCode &&
                current.fallbackNoticeCode != null,
            listener: _showFallbackSnackBar,
          ),
        ],
        child: BlocBuilder<RecommendationsCubit, RecommendationsState>(
          builder: (context, state) {
            final showInitialLoader = state.config == null &&
                state.status == RecommendationsStatus.loading;

            final showInitialError = state.config == null &&
                state.status == RecommendationsStatus.failure;

            return Stack(
              children: [
                Column(
                  children: [
                    const _RecommendationsHeader(),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.pageHorizontal,
                          AppSpacing.lg,
                          AppSpacing.pageHorizontal,
                          AppSpacing.xxxl,
                        ),
                        child: showInitialLoader
                            ? const Center(child: AppLoader())
                            : showInitialError
                            ? _RecommendationsErrorView(
                          onRetry: () => _cubit.initialize(
                            localeCode: _localeCode,
                          ),
                        )
                            : _RecommendationsContent(
                          state: state,
                          onOpenTypes: () => _openTypesSheet(state),
                          onDismissCurrent: () =>
                              _cubit.dismissCurrent(
                                localeCode: _localeCode,
                              ),
                          onRateCurrent: (score) =>
                              _cubit.rateCurrent(
                                localeCode: _localeCode,
                                score: score,
                              ),
                          onNeedMore: () => _cubit.loadMore(
                            localeCode: _localeCode,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (kDebugMode)
                  Positioned(
                    right: 20,
                    bottom: AppSpacing.navBarHeight + 14,
                    child: FloatingActionButton.small(
                      tooltip: context.l10n.recommendationDebugClearTooltip,
                      onPressed: state.isClearing ? null : _handleClearAll,
                      child: state.isClearing
                          ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Icon(Icons.cleaning_services_rounded),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RecommendationsHeader extends StatelessWidget {
  const _RecommendationsHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surface,
      elevation: 0,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 78,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(AppRadius.lg),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            context.l10n.recommendationsTab,
            style: theme.appBarTheme.titleTextStyle,
          ),
        ),
      ),
    );
  }
}

class _RecommendationsErrorView extends StatelessWidget {
  const _RecommendationsErrorView({
    required this.onRetry,
  });

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.errorGeneric),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: onRetry,
            child: Text(context.l10n.retryButton),
          ),
        ],
      ),
    );
  }
}

class _RecommendationsContent extends StatelessWidget {
  const _RecommendationsContent({
    required this.state,
    required this.onOpenTypes,
    required this.onDismissCurrent,
    required this.onRateCurrent,
    required this.onNeedMore,
  });

  final RecommendationsState state;
  final VoidCallback onOpenTypes;
  final Future<void> Function() onDismissCurrent;
  final Future<void> Function(int score) onRateCurrent;
  final VoidCallback onNeedMore;

  @override
  Widget build(BuildContext context) {
    final config = state.config;
    if (config == null) {
      return const Center(child: AppLoader());
    }

    final currentItem = state.currentItem;

    return Column(
      children: [
        _RecommendationTypesCard(
          config: config,
          selectedTypeCodes: state.selectedTypeCodes,
          onOpen: onOpenTypes,
        ),
        if (state.isFallbackToPopular) ...[
          const SizedBox(height: AppSpacing.md),
          _FallbackNoticeBanner(
            noticeCode: state.fallbackNoticeCode,
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        Expanded(
          child: currentItem == null
              ? const _RecommendationEmptyView()
              : Column(
            children: [
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 430,
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: Stack(
                        key: ValueKey(currentItem.recommendationId),
                        alignment: Alignment.center,
                        children: [
                          _RecommendationGestureCard(
                            item: currentItem,
                            isBusy: state.isConsuming ||
                                state.isRefreshingFeed,
                            onDismiss: () async {
                              await onDismissCurrent();

                              if (state.items.length <= 3 &&
                                  state.nextOffset != null) {
                                onNeedMore();
                              }
                            },
                            onRate: (score) async {
                              await onRateCurrent(score);

                              if (state.items.length <= 3 &&
                                  state.nextOffset != null) {
                                onNeedMore();
                              }
                            },
                          ),
                          if (state.isRefreshingFeed)
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.28),
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.xl,
                                  ),
                                ),
                                child: const Center(
                                  child: AppLoader(),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _HintsRow(
                isLoadingMore: state.isLoadingMore,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FallbackNoticeBanner extends StatelessWidget {
  const _FallbackNoticeBanner({
    required this.noticeCode,
  });

  final String? noticeCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isLight
            ? theme.colorScheme.primary.withOpacity(0.08)
            : theme.colorScheme.primary.withOpacity(0.14),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(
              Icons.auto_awesome_motion_rounded,
              color: theme.colorScheme.primary,
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _fallbackNoticeText(context, noticeCode),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationTypesCard extends StatelessWidget {
  const _RecommendationTypesCard({
    required this.config,
    required this.selectedTypeCodes,
    required this.onOpen,
  });

  final RecommendationConfigVm config;
  final List<String> selectedTypeCodes;
  final VoidCallback onOpen;

  List<String> _selectedTitles() {
    final map = {
      for (final item in config.mediaTypes) item.code: item.title,
    };

    return selectedTypeCodes
        .map((code) => map[code])
        .whereType<String>()
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final selectedTitles = _selectedTitles();

    final summaryTitles = selectedTitles.take(2).toList();
    final extraCount =
    selectedTitles.length > 2 ? selectedTitles.length - 2 : 0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.section(brightness),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Text(
              context.l10n.recommendationTypesTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: selectedTitles.isEmpty
                  ? [
                _RecommendationSummaryChip(
                  label: context.l10n.recommendationAllTypes,
                  emphasized: true,
                ),
              ]
                  : [
                for (final title in summaryTitles)
                  _RecommendationSummaryChip(label: title),
                if (extraCount > 0)
                  _RecommendationSummaryChip(label: '+$extraCount'),
              ],
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: theme.colorScheme.onSurface,
                iconColor: theme.colorScheme.onSurface,
                backgroundColor: theme.colorScheme.surface,
                side: BorderSide(
                  color: theme.brightness == Brightness.light
                      ? theme.colorScheme.outline.withOpacity(0.72)
                      : theme.colorScheme.outline.withOpacity(0.48),
                ),
              ),
              onPressed: onOpen,
              icon: const Icon(Icons.tune_rounded),
              label: Text(
                selectedTitles.isEmpty
                    ? context.l10n.recommendationTypesOpenButton
                    : '${context.l10n.recommendationTypesOpenButton} · ${selectedTitles.length}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationSummaryChip extends StatelessWidget {
  const _RecommendationSummaryChip({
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
            : theme.colorScheme.surfaceContainerHighest.withOpacity(0.55),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: emphasized
              ? theme.colorScheme.primary.withOpacity(0.22)
              : theme.colorScheme.outline.withOpacity(0.18),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _RecommendationEmptyView extends StatelessWidget {
  const _RecommendationEmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome_rounded,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              context.l10n.recommendationEmptyTitle,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.recommendationEmptySubtitle,
              textAlign: TextAlign.center,
            ),
            if (kDebugMode) ...[
              const SizedBox(height: 8),
              Text(
                context.l10n.recommendationEmptyDebugHint,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HintsRow extends StatelessWidget {
  const _HintsRow({
    required this.isLoadingMore,
  });

  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          context.l10n.recommendationHintSwipeHorizontal,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.recommendationHintSwipeVertical,
          textAlign: TextAlign.center,
        ),
        if (isLoadingMore) ...[
          const SizedBox(height: 12),
          const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ],
      ],
    );
  }
}

class _RecommendationTypesSheet extends StatefulWidget {
  const _RecommendationTypesSheet({
    required this.config,
    required this.initialSelectedTypeCodes,
  });

  final RecommendationConfigVm config;
  final List<String> initialSelectedTypeCodes;

  @override
  State<_RecommendationTypesSheet> createState() =>
      _RecommendationTypesSheetState();
}

class _RecommendationTypesSheetState extends State<_RecommendationTypesSheet> {
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelectedTypeCodes.toSet();
  }

  bool get _isAllTypes => _selected.isEmpty;

  void _selectAllTypes() {
    setState(() {
      _selected.clear();
    });
  }

  void _toggleType(String code) {
    setState(() {
      if (_selected.contains(code)) {
        _selected.remove(code);
      } else {
        _selected.add(code);
      }
    });
  }

  List<String> _result() {
    final result = _selected.toList()..sort();
    return result;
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
            AppSpacing.md,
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
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.recommendationTypesSheetTitle,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                context.l10n.recommendationTypesSheetSubtitle,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.42,
                ),
                child: SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        runAlignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilterChip(
                            label: Text(context.l10n.recommendationAllTypes),
                            selected: _isAllTypes,
                            onSelected: (_) => _selectAllTypes(),
                          ),
                          ...widget.config.mediaTypes.map(
                                (type) => FilterChip(
                              label: Text(type.title),
                              selected: _selected.contains(type.code),
                              onSelected: (_) => _toggleType(type.code),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.onSurface,
                        backgroundColor: theme.colorScheme.surface,
                        side: BorderSide(
                          color: theme.brightness == Brightness.light
                              ? theme.colorScheme.outline.withOpacity(0.72)
                              : theme.colorScheme.outline.withOpacity(0.48),
                        ),
                      ),
                      onPressed: _selectAllTypes,
                      child: Text(
                        context.l10n.recommendationTypesResetButton,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.of(context).pop(_result());
                      },
                      child: Text(
                        context.l10n.recommendationTypesApplyButton,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _GestureAxis {
  horizontal,
  vertical,
}

class _RecommendationGestureCard extends StatefulWidget {
  const _RecommendationGestureCard({
    super.key,
    required this.item,
    required this.isBusy,
    required this.onDismiss,
    required this.onRate,
  });

  final RecommendationItemVm item;
  final bool isBusy;
  final Future<void> Function() onDismiss;
  final Future<void> Function(int score) onRate;

  @override
  State<_RecommendationGestureCard> createState() =>
      _RecommendationGestureCardState();
}

class _RecommendationGestureCardState extends State<_RecommendationGestureCard> {
  late final Object _heroTag;

  Offset _offset = Offset.zero;
  _GestureAxis? _axis;
  bool _isDragging = false;
  bool _isLeaving = false;
  int _liveRating = 0;

  static const _axisLockThreshold = 18.0;

  @override
  void initState() {
    super.initState();
    _heroTag = Object();
  }

  void _reset() {
    if (!mounted) return;

    setState(() {
      _offset = Offset.zero;
      _axis = null;
      _isDragging = false;
      _isLeaving = false;
      _liveRating = 0;
    });
  }

  int _scoreForDistance(double distance) {
    if (distance < 56) return 0;
    if (distance < 96) return 1;
    if (distance < 136) return 2;
    if (distance < 176) return 3;
    if (distance < 216) return 4;
    return 5;
  }

  void _updateLiveRating(double distance) {
    final next = _scoreForDistance(distance);
    if (next != _liveRating) {
      _liveRating = next;
      if (next > 0) {
        HapticFeedback.selectionClick();
      }
    }
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (widget.isBusy || _isLeaving) return;

    final nextOffset = _offset + details.delta;

    if (_axis == null) {
      final dx = nextOffset.dx.abs();
      final dy = nextOffset.dy.abs();

      if (math.max(dx, dy) < _axisLockThreshold) {
        setState(() {
          _offset = nextOffset;
          _isDragging = true;
        });
        return;
      }

      _axis = dx >= dy ? _GestureAxis.horizontal : _GestureAxis.vertical;
    }

    setState(() {
      _isDragging = true;

      if (_axis == _GestureAxis.horizontal) {
        _offset = Offset(nextOffset.dx, 0);
      } else {
        _offset = Offset(0, nextOffset.dy);
        _updateLiveRating(nextOffset.dy.abs());
      }
    });
  }

  Future<void> _handlePanEnd(BoxConstraints constraints) async {
    if (widget.isBusy || _isLeaving) return;

    final width = constraints.maxWidth;
    final height = constraints.maxHeight;

    if (_axis == _GestureAxis.horizontal) {
      final shouldDismiss = _offset.dx.abs() > width * 0.22;

      if (!shouldDismiss) {
        _reset();
        return;
      }

      final direction = _offset.dx >= 0 ? 1 : -1;

      setState(() {
        _isDragging = false;
        _isLeaving = true;
        _offset = Offset(direction * width * 1.35, 0);
      });

      await Future<void>.delayed(const Duration(milliseconds: 180));
      await widget.onDismiss();
      return;
    }

    if (_axis == _GestureAxis.vertical) {
      final score = _scoreForDistance(_offset.dy.abs());

      if (score == 0) {
        _reset();
        return;
      }

      final direction = _offset.dy >= 0 ? 1 : -1;

      setState(() {
        _isDragging = false;
        _isLeaving = true;
        _offset = Offset(0, direction * height * 1.25);
      });

      await Future<void>.delayed(const Duration(milliseconds: 180));
      await widget.onRate(score);
      return;
    }

    _reset();
  }

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MediaDetailPage.route(
        preview: widget.item.toMediaCardVm(),
        heroTag: _heroTag,
      ),
    );
  }

  String _reasonLabel(BuildContext context, String? code) {
    final isEn = Localizations.localeOf(context).languageCode == 'en';

    switch (code) {
      case 'ai_pick':
      case 'ai':
        return isEn ? 'AI pick' : 'AI подборка';
      case 'new':
        return context.l10n.recommendationReasonNew;
      case 'high_rated':
        return context.l10n.recommendationReasonHighRated;
      case 'popular':
      default:
        return context.l10n.recommendationReasonPopular;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final horizontalProgress = (_offset.dx.abs() / 140).clamp(0.0, 1.0);
    final verticalProgress = (_offset.dy.abs() / 220).clamp(0.0, 1.0);
    final stars = widget.item.rating.round().clamp(0, 5);

    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTap: widget.isBusy ? null : () => _openDetail(context),
          onPanUpdate: _handlePanUpdate,
          onPanEnd: (_) => _handlePanEnd(constraints),
          onPanCancel: _reset,
          child: AnimatedContainer(
            duration:
            _isDragging ? Duration.zero : const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            transform: Matrix4.identity()
              ..translate(_offset.dx, _offset.dy)
              ..rotateZ((_offset.dx / constraints.maxWidth) * 0.08),
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: _heroTag,
                      child: MediaPreview(
                        posterUrl: widget.item.imageUrl,
                        trailerUrl: widget.item.trailerUrl,
                        highlighted: true,
                        enableVideo: true,
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x4A000000),
                            Color(0x12000000),
                            Color(0xD9000000),
                          ],
                        ),
                      ),
                    ),
                    if (widget.item.reasonCode != null)
                      Positioned(
                        top: 14,
                        left: 14,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.34),
                            borderRadius:
                            BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Text(
                              _reasonLabel(context, widget.item.reasonCode),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 120),
                          opacity: _axis == _GestureAxis.horizontal &&
                              horizontalProgress > 0
                              ? horizontalProgress
                              : 0,
                          child: Container(
                            color: Colors.black.withOpacity(0.22),
                            alignment: Alignment.center,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.42),
                                borderRadius:
                                BorderRadius.circular(AppRadius.pill),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                child: Text(
                                  context.l10n.recommendationCardSkip,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 120),
                          opacity: _axis == _GestureAxis.vertical &&
                              verticalProgress > 0
                              ? verticalProgress
                              : 0,
                          child: Container(
                            color: Colors.black.withOpacity(0.22),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(5, (index) {
                                    final filled = index < _liveRating;
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                      ),
                                      child: Icon(
                                        filled
                                            ? Icons.star_rounded
                                            : Icons.star_outline_rounded,
                                        size: 34,
                                        color: filled
                                            ? AppColors.brand
                                            : Colors.white.withOpacity(0.8),
                                      ),
                                    );
                                  }),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  _liveRating == 0
                                      ? context.l10n.recommendationCardRate
                                      : '${context.l10n.recommendationCardRate}: $_liveRating/5',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 18,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              for (var i = 0; i < 5; i++)
                                Padding(
                                  padding: const EdgeInsets.only(right: 2),
                                  child: Icon(
                                    Icons.star_rounded,
                                    size: 14,
                                    color: i < stars
                                        ? AppColors.brand
                                        : AppColors.starInactive,
                                  ),
                                ),
                              const SizedBox(width: 8),
                              Text(
                                widget.item.rating.toStringAsFixed(1),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            widget.item.genres.join(', '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.isBusy)
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.08),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

String _fallbackNoticeText(BuildContext context, String? code) {
  final isEn = Localizations.localeOf(context).languageCode == 'en';

  switch (code) {
    case 'ai_provider_missing_fallback_popular':
      return isEn
          ? 'AI provider is not configured now, so I switched recommendations to Popular.'
          : 'AI-провайдер сейчас не настроен, поэтому рекомендации переключены на популярное.';
    case 'ai_provider_failed_fallback_popular':
    case 'ai_request_failed_fallback_popular':
    case 'ai_failed_fallback_popular':
      return isEn
          ? 'AI recommendations are temporarily unavailable, so I am showing Popular instead.'
          : 'AI-рекомендации временно недоступны, поэтому я показываю популярное.';
    case 'ai_no_matches_fallback_popular':
    case 'ai_empty_fallback_popular':
      return isEn
          ? 'AI could not find matching catalog items, so I switched to Popular.'
          : 'AI не нашёл подходящие совпадения в каталоге, поэтому я переключил подборку на популярное.';
    default:
      return isEn
          ? 'AI picks are unavailable right now, so I am showing Popular instead.'
          : 'AI-подборка сейчас недоступна, поэтому я показываю популярное.';
  }
}