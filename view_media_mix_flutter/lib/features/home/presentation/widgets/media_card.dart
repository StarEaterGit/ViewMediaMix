import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_shadows.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/errors/app_exception_mapper.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../media_actions/bloc/library_sync_cubit.dart';
import '../../../media_actions/bloc/media_actions_cubit.dart';
import '../../../media_actions/bloc/media_actions_state.dart';
import '../../../media_actions/bloc/media_favorites_cubit.dart';
import '../../../media_actions/data/media_actions_repository.dart';
import '../../../media_actions/domain/media_action_models.dart';
import '../../../media_actions/presentation/widgets/add_to_list_sheet.dart';
import '../../../media_actions/presentation/widgets/media_action_menu_sheet.dart';
import '../../../media_actions/presentation/widgets/rating_sheet.dart';
import '../../../media_detail/presentation/widgets/media_detail_page.dart';
import '../../domain/home_models.dart';
import 'media_preview.dart';

class MediaCard extends StatefulWidget {
  const MediaCard({
    super.key,
    required this.item,
    required this.highlighted,
    this.parallax = 0,
    this.currentUserListId,
    this.currentUserListTitle,
  });

  final MediaCardVm item;
  final bool highlighted;
  final double parallax;
  final String? currentUserListId;
  final String? currentUserListTitle;

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> {
  late final Object _heroTag;

  @override
  void initState() {
    super.initState();
    _heroTag = Object();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MediaActionsCubit(
        repository: context.read<MediaActionsRepository>(),
        favoritesCubit: context.read<MediaFavoritesCubit>(),
        librarySyncCubit: context.read<LibrarySyncCubit>(),
        mediaId: widget.item.id,
        initialIsFavorite: widget.item.isFavorite,
      ),
      child: _MediaCardBody(
        item: widget.item,
        highlighted: widget.highlighted,
        parallax: widget.parallax,
        currentUserListId: widget.currentUserListId,
        currentUserListTitle: widget.currentUserListTitle,
        heroTag: _heroTag,
      ),
    );
  }
}

class _MediaCardBody extends StatelessWidget {
  const _MediaCardBody({
    required this.item,
    required this.highlighted,
    required this.parallax,
    required this.currentUserListId,
    required this.currentUserListTitle,
    required this.heroTag,
  });

  final MediaCardVm item;
  final bool highlighted;
  final double parallax;
  final String? currentUserListId;
  final String? currentUserListTitle;
  final Object heroTag;

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MediaDetailPage.route(
        preview: item,
        heroTag: heroTag,
      ),
    );
  }

  Future<void> _handleFavoriteTap(BuildContext context) async {
    try {
      await context.read<MediaActionsCubit>().toggleFavorite();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _handleMore(BuildContext context) async {
    final action = await showModalBottomSheet<MediaMenuAction>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MediaActionMenuSheet(
        item: item,
        currentListTitle: currentUserListTitle,
      ),
    );

    if (!context.mounted || action == null) return;

    try {
      switch (action) {
        case MediaMenuAction.hide:
          await context.read<MediaActionsCubit>().hideMedia();
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.mediaActionHideDone)),
          );
          break;

        case MediaMenuAction.excludeFromRecommendations:
          await context.read<MediaActionsCubit>().excludeFromRecommendations();
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.mediaActionExcludeDone)),
          );
          break;

        case MediaMenuAction.rate:
          final score = await showModalBottomSheet<int?>(
            context: context,
            useSafeArea: true,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => const RatingSheet(),
          );

          if (!context.mounted) return;
          await context.read<MediaActionsCubit>().setRating(score);
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.mediaActionRateDone)),
          );
          break;

        case MediaMenuAction.addToList:
          final lists = await context.read<MediaActionsCubit>().loadMyLists();
          if (!context.mounted) return;

          final selected = await showModalBottomSheet<SelectableUserListVm>(
            context: context,
            useSafeArea: true,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => AddToListSheet(items: lists),
          );

          if (!context.mounted || selected == null) return;

          await context.read<MediaActionsCubit>().addToList(
            listId: selected.id,
          );

          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.mediaActionAddToListDone)),
          );
          break;

        case MediaMenuAction.removeFromCurrentList:
          if (currentUserListId == null) return;

          await context.read<MediaActionsCubit>().removeFromList(
            listId: currentUserListId!,
          );

          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.mediaActionRemoveFromListDone)),
          );
          break;
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final theme = Theme.of(context);

    final isFavorite = context.select(
          (MediaFavoritesCubit cubit) => cubit.favoriteOf(
        item.id,
        fallback: item.isFavorite,
      ),
    );

    final filledStars = item.rating.round().clamp(0, 5);

    return BlocBuilder<MediaActionsCubit, MediaActionsState>(
      builder: (context, state) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: AppSpacing.homeCardWidth,
          height: AppSpacing.homeCardHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.card(
              brightness,
              highlighted: highlighted,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      splashColor: Colors.white.withOpacity(0.08),
                      highlightColor: Colors.white.withOpacity(0.04),
                      onTap: () => _openDetail(context),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Hero(
                            tag: heroTag,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              child: MediaPreview(
                                posterUrl: item.imageUrl,
                                trailerUrl: item.trailerUrl,
                                highlighted: highlighted,
                                parallax: parallax,
                              ),
                            ),
                          ),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0x4D000000),
                                  Color(0x00000000),
                                  Color(0xD9000000),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 14,
                            right: 14,
                            bottom: 14,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    for (var i = 0; i < 5; i++)
                                      Padding(
                                        padding: const EdgeInsets.only(right: 2),
                                        child: Icon(
                                          Icons.star_rounded,
                                          size: 14,
                                          color: i < filledStars
                                              ? AppColors.brand
                                              : AppColors.starInactive,
                                        ),
                                      ),
                                    const SizedBox(width: 8),
                                    Text(
                                      item.rating.toStringAsFixed(1),
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.genres.join(', '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withOpacity(0.88),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 8,
                  right: 4,
                  child: Row(
                    children: [
                      _TopActionButton(
                        onTap: state.isBusy
                            ? null
                            : () => _handleFavoriteTap(context),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const Spacer(),
                      _TopActionButton(
                        onTap: state.isBusy ? null : () => _handleMore(context),
                        child: const Icon(
                          Icons.more_vert_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TopActionButton extends StatelessWidget {
  const _TopActionButton({
    required this.child,
    this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: child,
        ),
      ),
    );
  }
}