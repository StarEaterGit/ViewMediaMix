import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/widgets/app_loader.dart';
import '../../home/domain/home_models.dart';
import '../../media_detail/presentation/widgets/media_detail_page.dart';
import '../data/profile_repository.dart';
import '../domain/profile_models.dart';

class ProfileMediaPage extends StatefulWidget {
  const ProfileMediaPage({
    super.key,
    required this.kind,
    required this.title,
  });

  final ProfileMediaKind kind;
  final String title;

  @override
  State<ProfileMediaPage> createState() => _ProfileMediaPageState();
}

class _ProfileMediaPageState extends State<ProfileMediaPage> {
  static const _pageSize = 20;

  final _items = <MediaCardVm>[];
  int? _nextOffset;
  bool _loading = true;
  bool _loadingMore = false;
  String? _error;

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  ProfileRepository get _repository => context.read<ProfileRepository>();

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({required bool reset}) async {
    if (reset) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }

    try {
      final page = switch (widget.kind) {
        ProfileMediaKind.hidden => await _repository.fetchHiddenPage(
          localeCode: _localeCode,
          offset: reset ? 0 : (_nextOffset ?? 0),
          limit: _pageSize,
        ),
        ProfileMediaKind.history => await _repository.fetchHistoryPage(
          localeCode: _localeCode,
          offset: reset ? 0 : (_nextOffset ?? 0),
          limit: _pageSize,
        ),
        ProfileMediaKind.excluded => await _repository.fetchExcludedPage(
          localeCode: _localeCode,
          offset: reset ? 0 : (_nextOffset ?? 0),
          limit: _pageSize,
        ),
      };

      if (!mounted) return;

      setState(() {
        if (reset) {
          _items
            ..clear()
            ..addAll(page.items);
        } else {
          _items.addAll(page.items);
        }
        _nextOffset = page.nextOffset;
        _loading = false;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || _nextOffset == null) return;

    setState(() => _loadingMore = true);
    await _load(reset: false);
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.pixels >
        notification.metrics.maxScrollExtent - 500) {
      _loadMore();
    }
    return false;
  }

  Future<void> _runItemAction(MediaCardVm item) async {
    try {
      switch (widget.kind) {
        case ProfileMediaKind.hidden:
          await _repository.unhideMedia(item.id);
          break;
        case ProfileMediaKind.excluded:
          await _repository.includeInRecommendations(item.id);
          break;
        case ProfileMediaKind.history:
          return;
      }

      if (!mounted) return;
      setState(() {
        _items.removeWhere((e) => e.id == item.id);
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  void _openDetail(MediaCardVm item) {
    Navigator.of(context).push(
      MediaDetailPage.route(
        preview: item,
        heroTag: Object(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: CustomScrollView(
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
              title: Text(widget.title),
            ),
            if (_loading)
              const SliverFillRemaining(
                child: Center(child: AppLoader()),
              )
            else if (_error != null)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => _load(reset: true),
                          child: Text(context.l10n.retryButton),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else if (_items.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Text(context.l10n.libraryEmptyBucket),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    AppSpacing.lg,
                    AppSpacing.pageHorizontal,
                    AppSpacing.xxxl,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final item = _items[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _ProfileMediaTile(
                            item: item,
                            kind: widget.kind,
                            onTap: () => _openDetail(item),
                            onActionTap: () => _runItemAction(item),
                          ),
                        );
                      },
                      childCount: _items.length,
                    ),
                  ),
                ),
            if (_loadingMore)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 24),
                  child: Center(child: AppLoader()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMediaTile extends StatelessWidget {
  const _ProfileMediaTile({
    required this.item,
    required this.kind,
    required this.onTap,
    required this.onActionTap,
  });

  final MediaCardVm item;
  final ProfileMediaKind kind;
  final VoidCallback onTap;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final actionLabel = switch (kind) {
      ProfileMediaKind.hidden => context.l10n.profileUnhideAction,
      ProfileMediaKind.excluded => context.l10n.profileIncludeInRecommendations,
      ProfileMediaKind.history => null,
    };

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  item.imageUrl,
                  width: 72,
                  height: 108,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(
                    width: 72,
                    height: 108,
                    child: ColoredBox(color: Colors.black12),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.genres.join(', '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${context.l10n.mediaActionRate}: ${item.rating.toStringAsFixed(1)}',
                    ),
                    if (actionLabel != null) ...[
                      const SizedBox(height: 12),
                      FilledButton.tonal(
                        onPressed: onActionTap,
                        child: Text(actionLabel),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}