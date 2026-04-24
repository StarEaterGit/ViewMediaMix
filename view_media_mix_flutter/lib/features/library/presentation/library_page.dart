import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/settings/app_settings_state.dart';
import '../../../core/widgets/app_loader.dart';
import '../../ai_assistant/presentation/widgets/ai_assistant_fab.dart';
import '../../media_actions/bloc/library_sync_cubit.dart';
import '../bloc/library_items_cubit.dart';
import '../bloc/library_items_state.dart';
import '../bloc/library_overview_cubit.dart';
import '../bloc/library_overview_state.dart';
import '../data/library_repository.dart';
import '../domain/library_models.dart';
import 'widgets/library_bucket_chip.dart';
import 'widgets/library_media_grid.dart';
import 'widgets/library_section_card.dart';
import 'widgets/user_list_editor_sheet.dart';
import 'widgets/user_list_manage_sheet.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage>
    with AutomaticKeepAliveClientMixin<LibraryPage> {
  late final LibraryOverviewCubit _overviewCubit;
  late final LibraryItemsCubit _itemsCubit;

  bool _listsExpanded = true;
  bool _ratingsExpanded = false;
  bool _typesExpanded = false;

  @override
  void initState() {
    super.initState();

    final repository = context.read<LibraryRepository>();

    _overviewCubit = LibraryOverviewCubit(repository)
      ..load(
        localeCode: context.read<AppSettingsCubit>().state.locale.languageCode,
      );

    _itemsCubit = LibraryItemsCubit(repository);
  }

  @override
  void dispose() {
    _overviewCubit.close();
    _itemsCubit.close();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  Future<void> _refreshAll() async {
    await _overviewCubit.load(localeCode: _localeCode);
    await _itemsCubit.reload(localeCode: _localeCode);
  }

  bool _isSelected(
      LibraryItemsState state,
      LibraryBucketVm bucket,
      ) {
    final active = state.activeBucket;
    if (active == null) return false;

    return active.kind == bucket.kind &&
        active.id == bucket.id &&
        active.code == bucket.code;
  }

  void _toggleSection(LibraryBucketKind kind) {
    setState(() {
      switch (kind) {
        case LibraryBucketKind.userList:
          _listsExpanded = !_listsExpanded;
          break;
        case LibraryBucketKind.rating:
          _ratingsExpanded = !_ratingsExpanded;
          break;
        case LibraryBucketKind.mediaType:
          _typesExpanded = !_typesExpanded;
          break;
      }
    });
  }

  Future<void> _selectBucket(LibraryBucketVm bucket) {
    return _itemsCubit.selectBucket(
      bucket: bucket,
      localeCode: _localeCode,
    );
  }

  Future<void> _createUserList() async {
    final name = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => UserListEditorSheet(
        title: context.l10n.libraryCreateListTitle,
        submitLabel: context.l10n.createButton,
      ),
    );

    if (!mounted || name == null) return;

    try {
      await _overviewCubit.createUserList(
        localeCode: _localeCode,
        name: name,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.libraryListCreated)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _manageUserList(LibraryBucketVm bucket) async {
    final isFavorites = bucket.code == 'favorites';

    final action = await showModalBottomSheet<UserListManageAction>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => UserListManageSheet(
        title: bucket.title,
        allowShare: true,
        allowRename: !isFavorites,
        allowDelete: !isFavorites,
      ),
    );

    if (!mounted || action == null) return;

    switch (action) {
      case UserListManageAction.share:
        try {
          final text = await _overviewCubit.buildShareText(
            localeCode: _localeCode,
            bucket: bucket,
          );

          await SharePlus.instance.share(
            ShareParams(
              text: text,
              subject: bucket.title,
            ),
          );
        } catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppExceptionMapper.map(context, e))),
          );
        }
        break;

      case UserListManageAction.rename:
        final newName = await showModalBottomSheet<String>(
          context: context,
          useSafeArea: true,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => UserListEditorSheet(
            title: context.l10n.libraryRenameListTitle,
            submitLabel: context.l10n.saveButton,
            initialName: bucket.title,
          ),
        );

        if (!mounted || newName == null) return;

        try {
          await _overviewCubit.renameUserList(
            localeCode: _localeCode,
            listId: bucket.id,
            name: newName,
          );

          if (_itemsCubit.state.activeBucket?.id == bucket.id) {
            await _itemsCubit.reload(localeCode: _localeCode);
          }

          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.libraryListRenamed)),
          );
        } catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppExceptionMapper.map(context, e))),
          );
        }
        break;

      case UserListManageAction.delete:
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(context.l10n.libraryDeleteListTitle),
              content: Text(
                context.l10n.libraryDeleteListMessage(bucket.title),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(context.l10n.cancelButton),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(context.l10n.deleteButton),
                ),
              ],
            );
          },
        );

        if (!mounted || confirmed != true) return;

        try {
          await _overviewCubit.deleteUserList(
            localeCode: _localeCode,
            listId: bucket.id,
          );

          if (_itemsCubit.state.activeBucket?.id == bucket.id) {
            _itemsCubit.clearSelection();
          }

          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.libraryListDeleted)),
          );
        } catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppExceptionMapper.map(context, e))),
          );
        }
        break;
    }
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.pixels >
        notification.metrics.maxScrollExtent - 500) {
      _itemsCubit.loadMore(localeCode: _localeCode);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _overviewCubit),
        BlocProvider.value(value: _itemsCubit),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppSettingsCubit, AppSettingsState>(
            listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
            listener: (context, state) {
              _overviewCubit.load(localeCode: state.locale.languageCode);
              _itemsCubit.reload(localeCode: state.locale.languageCode);
            },
          ),
          BlocListener<LibrarySyncCubit, int>(
            listener: (context, _) async {
              await _overviewCubit.load(localeCode: _localeCode);
              if (_itemsCubit.state.activeBucket != null) {
                await _itemsCubit.reload(localeCode: _localeCode);
              }
            },
          ),
        ],
        child: Stack(
          children: [
            NotificationListener<ScrollNotification>(
              onNotification: _onScroll,
              child: RefreshIndicator.adaptive(
                onRefresh: _refreshAll,
                child: BlocBuilder<LibraryOverviewCubit, LibraryOverviewState>(
                  builder: (context, overviewState) {
                    return BlocBuilder<LibraryItemsCubit, LibraryItemsState>(
                      builder: (context, itemsState) {
                        return CustomScrollView(
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          slivers: [
                            SliverAppBar(
                              pinned: true,
                              toolbarHeight: 78,
                              centerTitle: true,
                              elevation: 0,
                              scrolledUnderElevation: 0,
                              surfaceTintColor: Colors.transparent,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.circular(AppRadius.lg),
                                ),
                              ),
                              title: Text(context.l10n.listsTab),
                            ),
                            if (overviewState.status ==
                                LibraryOverviewStatus.loading)
                              const SliverFillRemaining(
                                child: Center(child: AppLoader()),
                              )
                            else ...[
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.all(
                                    AppSpacing.pageHorizontal,
                                  ),
                                  child: Column(
                                    children: [
                                      LibrarySectionCard(
                                        title: context
                                            .l10n.librarySectionUserLists,
                                        subtitle: context.l10n
                                            .librarySectionUserListsSubtitle,
                                        expanded: _listsExpanded,
                                        onToggle: () => _toggleSection(
                                          LibraryBucketKind.userList,
                                        ),
                                        headerAction: IconButton(
                                          onPressed: _createUserList,
                                          icon: const Icon(Icons.add_rounded),
                                          tooltip: context
                                              .l10n.libraryCreateListButton,
                                        ),
                                        child: Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          children: overviewState
                                              .overview?.userLists
                                              .map(
                                                (bucket) =>
                                                LibraryBucketChip(
                                                  bucket: bucket,
                                                  selected: _isSelected(
                                                    itemsState,
                                                    bucket,
                                                  ),
                                                  onTap: () =>
                                                      _selectBucket(bucket),
                                                  onMore: () =>
                                                      _manageUserList(
                                                        bucket,
                                                      ),
                                                ),
                                          )
                                              .toList() ??
                                              [],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: AppSpacing.lg,
                                      ),
                                      LibrarySectionCard(
                                        title: context
                                            .l10n.librarySectionRatings,
                                        subtitle: context.l10n
                                            .librarySectionRatingsSubtitle,
                                        expanded: _ratingsExpanded,
                                        onToggle: () => _toggleSection(
                                          LibraryBucketKind.rating,
                                        ),
                                        child: Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          children: overviewState
                                              .overview?.ratings
                                              .map(
                                                (bucket) =>
                                                LibraryBucketChip(
                                                  bucket: LibraryBucketVm(
                                                    id: bucket.id,
                                                    code: bucket.code,
                                                    title:
                                                    '${bucket.title}★',
                                                    count: bucket.count,
                                                    kind: bucket.kind,
                                                  ),
                                                  selected: _isSelected(
                                                    itemsState,
                                                    bucket,
                                                  ),
                                                  onTap: () =>
                                                      _selectBucket(bucket),
                                                ),
                                          )
                                              .toList() ??
                                              [],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: AppSpacing.lg,
                                      ),
                                      LibrarySectionCard(
                                        title:
                                        context.l10n.librarySectionTypes,
                                        subtitle: context
                                            .l10n.librarySectionTypesSubtitle,
                                        expanded: _typesExpanded,
                                        onToggle: () => _toggleSection(
                                          LibraryBucketKind.mediaType,
                                        ),
                                        child: Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          children: overviewState
                                              .overview?.mediaTypes
                                              .map(
                                                (bucket) =>
                                                LibraryBucketChip(
                                                  bucket: bucket,
                                                  selected: _isSelected(
                                                    itemsState,
                                                    bucket,
                                                  ),
                                                  onTap: () =>
                                                      _selectBucket(bucket),
                                                ),
                                          )
                                              .toList() ??
                                              [],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    AppSpacing.pageHorizontal,
                                    AppSpacing.lg,
                                    AppSpacing.pageHorizontal,
                                    AppSpacing.xxxl +
                                        AppSpacing.navBarHeight +
                                        72,
                                  ),
                                  child: _buildItemsContent(
                                    context,
                                    itemsState,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            Positioned(
              right: 20,
              bottom: AppSpacing.navBarHeight + 14,
              child: const AiAssistantFab(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsContent(
      BuildContext context,
      LibraryItemsState state,
      ) {
    if (state.status == LibraryItemsStatus.initial) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(context.l10n.libraryChooseSectionHint),
        ),
      );
    }

    if (state.status == LibraryItemsStatus.loading) {
      return const Center(child: AppLoader());
    }

    if (state.status == LibraryItemsStatus.failure) {
      return Column(
        children: [
          Text(state.errorMessage ?? context.l10n.errorGeneric),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {
              final bucket = state.activeBucket;
              if (bucket == null) return;
              _selectBucket(bucket);
            },
            child: Text(context.l10n.retryButton),
          ),
        ],
      );
    }

    if (state.items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(context.l10n.libraryEmptyBucket),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          state.activeBucket?.title ?? '',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        LibraryMediaGrid(
          items: state.items,
          isLoadingMore: state.status == LibraryItemsStatus.loadingMore,
          currentListBucket: state.activeBucket,
        ),
      ],
    );
  }
}