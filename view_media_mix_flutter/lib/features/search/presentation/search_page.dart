import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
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
import '../../home/presentation/widgets/media_card.dart';
import '../bloc/media_search_cubit.dart';
import '../bloc/media_search_state.dart';
import '../data/media_search_repository.dart';
import '../domain/media_search_models.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with AutomaticKeepAliveClientMixin<SearchPage> {
  static const double _headerBaseHeight = 132;
  static const double _headerFiltersHeight = 52;

  late final MediaSearchCubit _cubit;
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;
  late final ValueNotifier<double> _headerScrollOffset;

  Timer? _debounce;
  DateTime? _lastLoadMoreRequestAt;

  @override
  void initState() {
    super.initState();

    _cubit = MediaSearchCubit(context.read<MediaSearchRepository>())
      ..initialize(localeCode: _localeCode);

    _searchController = TextEditingController();
    _headerScrollOffset = ValueNotifier<double>(0);
    _scrollController = ScrollController()..addListener(_handleScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _headerScrollOffset.dispose();
    _cubit.close();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    final next = _scrollController.offset.clamp(0.0, 180.0);

    if ((next - _headerScrollOffset.value).abs() < 0.5) return;

    _headerScrollOffset.value = next;
  }

  @override
  bool get wantKeepAlive => true;

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;

    final state = _cubit.state;

    if (state.status == MediaSearchStatus.loading) return false;
    if (state.isLoadingMore) return false;

    if (notification.metrics.extentAfter >= 700) return false;

    final now = DateTime.now();

    if (_lastLoadMoreRequestAt != null &&
        now.difference(_lastLoadMoreRequestAt!) <
            const Duration(milliseconds: 500)) {
      return false;
    }

    _lastLoadMoreRequestAt = now;

    unawaited(
      _cubit.loadMore(localeCode: _localeCode),
    );

    return false;
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 320), () {
      _lastLoadMoreRequestAt = null;
      _cubit.setQuery(value, localeCode: _localeCode);
    });
  }

  Future<void> _openFilters(
      BuildContext context,
      MediaSearchState state,
      ) async {
    final filters = state.filters;
    if (filters == null) return;

    final selection = await showModalBottomSheet<SearchSelectionVm>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SearchFilterSheet(
        filters: filters,
        initialSelection: state.selection,
      ),
    );

    if (!mounted || selection == null) return;

    _lastLoadMoreRequestAt = null;

    await _cubit.applySelection(
      selection,
      localeCode: _localeCode,
    );
  }

  double _headerHeight(BuildContext context, MediaSearchState state) {
    final safeTop = MediaQuery.of(context).padding.top;

    return safeTop +
        _headerBaseHeight +
        (state.selection.hasActiveFilters ? _headerFiltersHeight : 0);
  }

  int _activeFiltersCount(SearchSelectionVm selection) {
    var count = 0;

    if (selection.mediaTypeCodes.isNotEmpty) count++;
    if (selection.genreCodes.isNotEmpty) count++;

    if (selection.releaseYearFrom != null || selection.releaseYearTo != null) {
      count++;
    }

    if (selection.minRating != null) count++;
    if (selection.maxAgeRating != null) count++;

    return count;
  }

  Future<void> _refresh() async {
    _lastLoadMoreRequestAt = null;

    await _cubit.refresh(
      localeCode: _localeCode,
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
              _lastLoadMoreRequestAt = null;

              _cubit.initialize(
                localeCode: state.locale.languageCode,
              );
            },
          ),
          BlocListener<MediaSearchCubit, MediaSearchState>(
            listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
                current.errorMessage != null,
            listener: (context, state) {
              final message = AppExceptionMapper.map(
                context,
                state.errorMessage!,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
          ),
        ],
        child: BlocBuilder<MediaSearchCubit, MediaSearchState>(
          builder: (context, state) {
            final brightness = Theme.of(context).brightness;
            final headerHeight = _headerHeight(context, state);

            return Stack(
              children: [
                Positioned.fill(
                  child: RefreshIndicator.adaptive(
                    onRefresh: _refresh,
                    child: NotificationListener<ScrollNotification>(
                      onNotification: _onScroll,
                      child: CustomScrollView(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        slivers: [
                          SliverToBoxAdapter(
                            child: SizedBox(height: headerHeight),
                          ),
                          if (state.status == MediaSearchStatus.loading &&
                              state.items.isEmpty)
                            const SliverFillRemaining(
                              child: Center(
                                child: AppLoader(),
                              ),
                            )
                          else if (state.status == MediaSearchStatus.failure &&
                              state.items.isEmpty)
                            SliverFillRemaining(
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(vertical: 56),
                                child: Center(
                                  child: Text(context.l10n.errorGeneric),
                                ),
                              ),
                            )
                          else if (state.items.isEmpty)
                              SliverFillRemaining(
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 56),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.travel_explore_rounded,
                                        size: 54,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .outline,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        context.l10n.searchEmptyTitle,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        context.l10n.searchEmptySubtitle,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else ...[
                                SliverPadding(
                                  padding: const EdgeInsets.fromLTRB(
                                    AppSpacing.pageHorizontal,
                                    18,
                                    AppSpacing.pageHorizontal,
                                    AppSpacing.xxxl,
                                  ),
                                  sliver: SliverGrid(
                                    delegate: SliverChildBuilderDelegate(
                                          (context, index) {
                                        final item = state.items[index];

                                        return MediaCard(
                                          item: item.toMediaCardVm(),
                                          highlighted: false,
                                        );
                                      },
                                      childCount: state.items.length,
                                    ),
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 16,
                                      crossAxisSpacing: 12,
                                      childAspectRatio: 0.68,
                                    ),
                                  ),
                                ),
                                if (state.isLoadingMore)
                                  const SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 20),
                                      child: Center(
                                        child: AppLoader(),
                                      ),
                                    ),
                                  ),
                              ],
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ValueListenableBuilder<double>(
                    valueListenable: _headerScrollOffset,
                    builder: (context, scrollOffset, _) {
                      return _FloatingSearchHeader(
                        scrollOffset: scrollOffset,
                        brightness: brightness,
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        onOpenFilters: () => _openFilters(context, state),
                        activeFiltersCount:
                        _activeFiltersCount(state.selection),
                        selectedSortMode: state.sortMode,
                        onSortSelected: (mode) {
                          _lastLoadMoreRequestAt = null;

                          _cubit.setSortMode(
                            mode,
                            localeCode: _localeCode,
                          );
                        },
                        filters: state.filters,
                        selection: state.selection,
                      );
                    },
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

class _FloatingSearchHeader extends StatelessWidget {
  const _FloatingSearchHeader({
    required this.scrollOffset,
    required this.brightness,
    required this.controller,
    required this.onChanged,
    required this.onOpenFilters,
    required this.activeFiltersCount,
    required this.selectedSortMode,
    required this.onSortSelected,
    required this.filters,
    required this.selection,
  });

  final double scrollOffset;
  final Brightness brightness;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onOpenFilters;
  final int activeFiltersCount;
  final SearchSortMode selectedSortMode;
  final ValueChanged<SearchSortMode> onSortSelected;
  final SearchFiltersVm? filters;
  final SearchSelectionVm selection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final safeTop = MediaQuery.of(context).padding.top;
    final t = (scrollOffset / 120).clamp(0.0, 1.0);

    final backgroundOpacity = (0.98 - t * 0.22).clamp(0.76, 0.98);
    final contentOpacity = (1 - t * 0.28).clamp(0.72, 1.0);
    final translateY = -(t * 10);

    final filtersFactor = selection.hasActiveFilters
        ? (1.0 - Curves.easeIn.transform((t / 0.8).clamp(0.0, 1.0)))
        : 0.0;

    return Material(
      color: theme.scaffoldBackgroundColor.withOpacity(backgroundOpacity),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.pageHorizontal,
          safeTop + 8,
          AppSpacing.pageHorizontal,
          12,
        ),
        child: Transform.translate(
          offset: Offset(0, translateY),
          child: Opacity(
            opacity: contentOpacity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SearchHeader(
                  controller: controller,
                  onChanged: onChanged,
                  onOpenFilters: onOpenFilters,
                  activeFiltersCount: activeFiltersCount,
                  brightness: brightness,
                  compact: t > 0.45,
                ),
                const SizedBox(height: 10),
                _SortBar(
                  selected: selectedSortMode,
                  onSelected: onSortSelected,
                ),
                if (selection.hasActiveFilters)
                  ClipRect(
                    child: Align(
                      alignment: Alignment.topCenter,
                      heightFactor: filtersFactor,
                      child: Opacity(
                        opacity: filtersFactor,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: _ActiveFiltersWrap(
                            filters: filters,
                            selection: selection,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchHeader extends StatelessWidget {
  const _SearchHeader({
    required this.controller,
    required this.onChanged,
    required this.onOpenFilters,
    required this.activeFiltersCount,
    required this.brightness,
    required this.compact,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onOpenFilters;
  final int activeFiltersCount;
  final Brightness brightness;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(compact ? 10 : AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withOpacity(0.92),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.section(brightness),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SizedBox(
              height: compact ? 44 : 48,
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                textAlignVertical: TextAlignVertical.center,
                maxLines: 1,
                decoration: InputDecoration(
                  hintText: context.l10n.searchFieldHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 4,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              FilledButton.tonalIcon(
                onPressed: onOpenFilters,
                icon: const Icon(Icons.tune_rounded),
                label: Text(context.l10n.searchFilterButton),
                style: FilledButton.styleFrom(
                  minimumSize: Size(0, compact ? 44 : 48),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              if (activeFiltersCount > 0)
                Positioned(
                  right: -4,
                  top: -4,
                  child: CircleAvatar(
                    radius: 10,
                    child: Text(
                      activeFiltersCount.toString(),
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SortBar extends StatelessWidget {
  const _SortBar({
    required this.selected,
    required this.onSelected,
  });

  final SearchSortMode selected;
  final ValueChanged<SearchSortMode> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _SortChip(
            label: context.l10n.searchSortPopular,
            selected: selected == SearchSortMode.popular,
            onTap: () => onSelected(SearchSortMode.popular),
          ),
          const SizedBox(width: 8),
          _SortChip(
            label: context.l10n.searchSortNewest,
            selected: selected == SearchSortMode.newest,
            onTap: () => onSelected(SearchSortMode.newest),
          ),
          const SizedBox(width: 8),
          _SortChip(
            label: context.l10n.searchSortRating,
            selected: selected == SearchSortMode.rating,
            onTap: () => onSelected(SearchSortMode.rating),
          ),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  const _SortChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _ActiveFiltersWrap extends StatelessWidget {
  const _ActiveFiltersWrap({
    required this.filters,
    required this.selection,
  });

  final SearchFiltersVm? filters;
  final SearchSelectionVm selection;

  @override
  Widget build(BuildContext context) {
    final chips = <String>[];

    if (filters != null) {
      final typeTitles = filters!.mediaTypes
          .where((e) => selection.mediaTypeCodes.contains(e.code))
          .map((e) => e.title);

      chips.addAll(typeTitles);

      final genreTitles = filters!.genres
          .where((e) => selection.genreCodes.contains(e.code))
          .map((e) => e.title);

      chips.addAll(genreTitles.take(3));
    }

    if (selection.releaseYearFrom != null || selection.releaseYearTo != null) {
      chips.add(
        '${selection.releaseYearFrom ?? '…'}–${selection.releaseYearTo ?? '…'}',
      );
    }

    if (selection.minRating != null) {
      chips.add(
        context.l10n.searchFilterMinRatingChip(
          selection.minRating!.toStringAsFixed(1),
        ),
      );
    }

    if (selection.maxAgeRating != null) {
      chips.add(
        context.l10n.searchFilterAgeChip(selection.maxAgeRating!),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: chips
          .map(
            (e) => Chip(
          label: Text(e),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      )
          .toList(),
    );
  }
}

class _SearchFilterSheet extends StatefulWidget {
  const _SearchFilterSheet({
    required this.filters,
    required this.initialSelection,
  });

  final SearchFiltersVm filters;
  final SearchSelectionVm initialSelection;

  @override
  State<_SearchFilterSheet> createState() => _SearchFilterSheetState();
}

class _SearchFilterSheetState extends State<_SearchFilterSheet> {
  late SearchSelectionVm _selection;
  late RangeValues _yearValues;

  String _genreQuery = '';

  @override
  void initState() {
    super.initState();

    _selection = widget.initialSelection;

    final minYear = widget.filters.minReleaseYear?.toDouble() ?? 2000;
    final maxYear = widget.filters.maxReleaseYear?.toDouble() ?? minYear + 1;

    _yearValues = RangeValues(
      (_selection.releaseYearFrom ?? minYear.toInt()).toDouble(),
      (_selection.releaseYearTo ?? maxYear.toInt()).toDouble(),
    );
  }

  void _applyYearValues(RangeValues values) {
    final normalized = RangeValues(
      values.start.round().toDouble(),
      values.end.round().toDouble(),
    );

    setState(() {
      _yearValues = normalized;
      _selection = _selection.copyWith(
        releaseYearFrom: normalized.start.round(),
        releaseYearTo: normalized.end.round(),
      );
    });
  }

  Future<void> _pickYear({
    required bool isFrom,
    required int minYear,
    required int maxYear,
  }) async {
    final currentValue =
    isFrom ? _yearValues.start.round() : _yearValues.end.round();

    final selectedYear = await showModalBottomSheet<int>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _YearSelectionSheet(
        title: widget.filters.minReleaseYear != null &&
            widget.filters.maxReleaseYear != null
            ? context.l10n.searchFiltersYears
            : context.l10n.searchFilterPickYearTitle,
        minYear: minYear,
        maxYear: maxYear,
        selectedYear: currentValue,
      ),
    );

    if (!mounted || selectedYear == null) return;

    if (isFrom) {
      final nextStart = selectedYear;
      final nextEnd = math.max(selectedYear, _yearValues.end.round());

      _applyYearValues(
        RangeValues(nextStart.toDouble(), nextEnd.toDouble()),
      );
    } else {
      final nextEnd = selectedYear;
      final nextStart = math.min(_yearValues.start.round(), selectedYear);

      _applyYearValues(
        RangeValues(nextStart.toDouble(), nextEnd.toDouble()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final minYear = widget.filters.minReleaseYear;
    final maxYear = widget.filters.maxReleaseYear;
    final theme = Theme.of(context);

    final filteredGenres = widget.filters.genres.where((genre) {
      final query = _genreQuery.trim().toLowerCase();

      if (query.isEmpty) return true;

      return genre.title.toLowerCase().contains(query);
    }).toList();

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
            children: [
              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView(
                  children: [
                    Text(
                      context.l10n.searchFiltersTitle,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: context.l10n.searchFiltersTypes,
                      initiallyExpanded: false,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.filters.mediaTypes.map((type) {
                          final selected =
                          _selection.mediaTypeCodes.contains(type.code);

                          return FilterChip(
                            label: Text(type.title),
                            selected: selected,
                            onSelected: (value) {
                              final next = Set<String>.from(
                                _selection.mediaTypeCodes,
                              );

                              if (value) {
                                next.add(type.code);
                              } else {
                                next.remove(type.code);
                              }

                              setState(() {
                                _selection = _selection.copyWith(
                                  mediaTypeCodes: next,
                                );
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _FilterSection(
                      title: context.l10n.searchFiltersGenres,
                      initiallyExpanded: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            onChanged: (value) {
                              setState(() {
                                _genreQuery = value;
                              });
                            },
                            decoration: InputDecoration(
                              hintText: context.l10n.searchGenresFieldHint,
                              prefixIcon: const Icon(Icons.search_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: filteredGenres.map((genre) {
                              final selected =
                              _selection.genreCodes.contains(genre.code);

                              return FilterChip(
                                label: Text(genre.title),
                                selected: selected,
                                onSelected: (value) {
                                  final next = Set<String>.from(
                                    _selection.genreCodes,
                                  );

                                  if (value) {
                                    next.add(genre.code);
                                  } else {
                                    next.remove(genre.code);
                                  }

                                  setState(() {
                                    _selection = _selection.copyWith(
                                      genreCodes: next,
                                    );
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    if (minYear != null && maxYear != null) ...[
                      const SizedBox(height: 12),
                      _FilterSection(
                        title: context.l10n.searchFiltersYears,
                        initiallyExpanded: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.searchFilterYearExactHint,
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _YearValueButton(
                                    label: context.l10n.searchFilterYearFrom,
                                    value: _yearValues.start.round(),
                                    onTap: () => _pickYear(
                                      isFrom: true,
                                      minYear: minYear,
                                      maxYear: maxYear,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _YearValueButton(
                                    label: context.l10n.searchFilterYearTo,
                                    value: _yearValues.end.round(),
                                    onTap: () => _pickYear(
                                      isFrom: false,
                                      minYear: minYear,
                                      maxYear: maxYear,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: AppColors.accent,
                                inactiveTrackColor:
                                theme.colorScheme.outline.withOpacity(0.18),
                                thumbColor: AppColors.accent,
                                overlayColor:
                                AppColors.accent.withOpacity(0.16),
                                valueIndicatorColor:
                                theme.colorScheme.surface,
                                valueIndicatorTextStyle:
                                theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                                valueIndicatorStrokeColor: AppColors.accent,
                                rangeValueIndicatorShape:
                                const RoundedRectRangeSliderValueIndicatorShape(),
                                rangeTrackShape:
                                const RoundedRectRangeSliderTrackShape(),
                                trackHeight: 4,
                              ),
                              child: RangeSlider(
                                values: _yearValues,
                                min: minYear.toDouble(),
                                max: maxYear.toDouble(),
                                divisions: math.max(1, maxYear - minYear),
                                labels: RangeLabels(
                                  _yearValues.start.round().toString(),
                                  _yearValues.end.round().toString(),
                                ),
                                onChanged: _applyYearValues,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    _FilterSection(
                      title: context.l10n.searchFiltersRating,
                      initiallyExpanded: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selection.minRating == null
                                ? context.l10n.searchFilterAny
                                : context.l10n.searchFilterMinRatingChip(
                              _selection.minRating!.toStringAsFixed(1),
                            ),
                          ),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: AppColors.accent,
                              inactiveTrackColor:
                              theme.colorScheme.outline.withOpacity(0.18),
                              thumbColor: AppColors.accent,
                              overlayColor: AppColors.accent.withOpacity(0.16),
                              valueIndicatorColor: theme.colorScheme.surface,
                              valueIndicatorTextStyle:
                              theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.w700,
                              ),
                              valueIndicatorStrokeColor: AppColors.accent,
                              valueIndicatorShape:
                              const RoundedRectSliderValueIndicatorShape(),
                              trackHeight: 4,
                            ),
                            child: Slider(
                              value: _selection.minRating ?? 0,
                              min: 0,
                              max: 10,
                              divisions: 20,
                              label: (_selection.minRating ?? 0)
                                  .toStringAsFixed(1),
                              onChanged: (value) {
                                setState(() {
                                  if (value <= 0.1) {
                                    _selection = _selection.copyWith(
                                      clearMinRating: true,
                                    );
                                  } else {
                                    _selection = _selection.copyWith(
                                      minRating: value,
                                    );
                                  }
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _FilterSection(
                      title: context.l10n.searchFiltersAge,
                      initiallyExpanded: false,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [6, 12, 16, 18].map((age) {
                          return _AgeChip(
                            age: age,
                            selected: _selection.maxAgeRating == age,
                            onChanged: (value) {
                              setState(() {
                                _selection = value
                                    ? _selection.copyWith(
                                  maxAgeRating: age,
                                )
                                    : _selection.copyWith(
                                  clearMaxAgeRating: true,
                                );
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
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
                      onPressed: () {
                        Navigator.of(context).pop(
                          const SearchSelectionVm.empty(),
                        );
                      },
                      child: Text(context.l10n.searchResetFilters),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.of(context).pop(_selection);
                      },
                      child: Text(context.l10n.searchApplyFilters),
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

class _AgeChip extends StatelessWidget {
  const _AgeChip({
    required this.age,
    required this.selected,
    required this.onChanged,
  });

  final int age;
  final bool selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(context.l10n.searchFilterAgeChip(age)),
      selected: selected,
      onSelected: onChanged,
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
  });

  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color:
        Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(
          0.45,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        tilePadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 2,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        title: Text(title),
        children: [child],
      ),
    );
  }
}

class _YearValueButton extends StatelessWidget {
  const _YearValueButton({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final int value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.42),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: theme.colorScheme.outline.withOpacity(0.22),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: Text(
                    value.toString(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(Icons.expand_more_rounded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _YearSelectionSheet extends StatelessWidget {
  const _YearSelectionSheet({
    required this.title,
    required this.minYear,
    required this.maxYear,
    required this.selectedYear,
  });

  final String title;
  final int minYear;
  final int maxYear;
  final int selectedYear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final years = List<int>.generate(
      maxYear - minYear + 1,
          (index) => maxYear - index,
    );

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
                title,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.55,
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: years.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: theme.colorScheme.outline.withOpacity(0.10),
                  ),
                  itemBuilder: (context, index) {
                    final year = years[index];
                    final selected = year == selectedYear;

                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                      ),
                      title: Text(
                        year.toString(),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                      trailing: selected
                          ? Icon(
                        Icons.check_rounded,
                        color: theme.colorScheme.primary,
                      )
                          : null,
                      onTap: () => Navigator.of(context).pop(year),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}