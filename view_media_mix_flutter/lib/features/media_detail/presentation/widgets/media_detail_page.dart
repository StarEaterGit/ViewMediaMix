import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/errors/app_exception_mapper.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../../core/settings/app_settings_cubit.dart';
import '../../../../core/settings/app_settings_state.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../home/domain/home_models.dart';
import '../../../home/presentation/widgets/home_section_carousel.dart';
import '../../../home/presentation/widgets/media_preview.dart';
import '../../../media_actions/bloc/library_sync_cubit.dart';
import '../../../media_actions/bloc/media_actions_cubit.dart';
import '../../../media_actions/bloc/media_actions_state.dart';
import '../../../media_actions/bloc/media_favorites_cubit.dart';
import '../../../media_actions/data/media_actions_repository.dart';
import '../../../media_actions/domain/media_action_models.dart';
import '../../../media_actions/presentation/widgets/add_to_list_sheet.dart';
import '../../../media_actions/presentation/widgets/media_action_menu_sheet.dart';
import '../../../media_actions/presentation/widgets/rating_sheet.dart';
import '../../bloc/media_comments_cubit.dart';
import '../../bloc/media_comments_state.dart';
import '../../bloc/media_detail_cubit.dart';
import '../../bloc/media_detail_state.dart';
import '../../data/media_comments_repository.dart';
import '../../data/media_detail_repository.dart';
import '../../domain/media_comment_models.dart';
import '../../domain/media_detail_models.dart';
import 'detail_background_media.dart';
import 'media_comments_section.dart';

class MediaDetailPage extends StatefulWidget {
  const MediaDetailPage._({
    required this.preview,
    required this.heroTag,
    required this.routeAnimation,
  });

  final MediaCardVm preview;
  final Object heroTag;
  final Animation<double> routeAnimation;

  static Route<void> route({
    required MediaCardVm preview,
    required Object heroTag,
  }) {
    return PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 460),
      reverseTransitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (context, animation, secondaryAnimation) {
        return MediaDetailPage._(
          preview: preview,
          heroTag: heroTag,
          routeAnimation: animation,
        );
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
          reverseCurve: Curves.easeIn,
        );

        return FadeTransition(
          opacity: fade,
          child: child,
        );
      },
    );
  }

  @override
  State<MediaDetailPage> createState() => _MediaDetailPageState();
}

class _MediaDetailPageState extends State<MediaDetailPage> {
  late final MediaDetailCubit _detailCubit;
  late final MediaCommentsCubit _commentsCubit;
  late final MediaActionsCubit _actionsCubit;
  late final TextEditingController _commentController;
  late final FocusNode _commentFocusNode;

  bool _descriptionExpanded = false;
  int? _myRatingOverride;

  String? _replyToCommentId;
  String? _replyToNickname;
  MediaCommentVm? _editingComment;
  bool _commentContainsSpoiler = false;

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  @override
  void initState() {
    super.initState();

    _detailCubit = MediaDetailCubit(context.read<MediaDetailRepository>());

    unawaited(
      _detailCubit.load(
        mediaId: widget.preview.id,
        localeCode: _localeCode,
        markOpened: true,
      ),
    );

    unawaited(
      _detailCubit.loadAiSimilarMedia(
        mediaId: widget.preview.id,
        localeCode: _localeCode,
      ),
    );

    _commentsCubit = MediaCommentsCubit(
      context.read<MediaCommentsRepository>(),
    )..load(mediaId: widget.preview.id);

    _actionsCubit = MediaActionsCubit(
      repository: context.read<MediaActionsRepository>(),
      favoritesCubit: context.read<MediaFavoritesCubit>(),
      librarySyncCubit: context.read<LibrarySyncCubit>(),
      mediaId: widget.preview.id,
      initialIsFavorite: widget.preview.isFavorite,
    );

    _commentController = TextEditingController();
    _commentFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _detailCubit.close();
    _commentsCubit.close();
    _actionsCubit.close();
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.pixels >
        notification.metrics.maxScrollExtent - 420) {
      unawaited(_commentsCubit.loadMore());
    }
    return false;
  }

  int? _effectiveMyRating(MediaDetailVm? detail) {
    return _myRatingOverride ?? detail?.myRating;
  }

  void _resetComposer() {
    setState(() {
      _replyToCommentId = null;
      _replyToNickname = null;
      _editingComment = null;
      _commentContainsSpoiler = false;
    });
    _commentController.clear();
  }

  void _startReply(MediaCommentVm comment) {
    setState(() {
      _editingComment = null;
      _replyToCommentId = comment.parentCommentId ?? comment.id;
      _replyToNickname = comment.authorNickname;
      _commentContainsSpoiler = false;
    });

    _commentController.clear();
    _commentFocusNode.requestFocus();
  }

  void _startEdit(MediaCommentVm comment) {
    setState(() {
      _replyToCommentId = null;
      _replyToNickname = null;
      _editingComment = comment;
      _commentContainsSpoiler = comment.containsSpoiler;
    });

    _commentController.text = comment.body;
    _commentFocusNode.requestFocus();
  }

  Future<void> _submitComment(BuildContext context) async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    try {
      if (_editingComment != null) {
        await _commentsCubit.updateComment(
          commentId: _editingComment!.id,
          body: text,
          containsSpoiler: _commentContainsSpoiler,
        );
      } else {
        await _commentsCubit.createComment(
          body: text,
          containsSpoiler: _commentContainsSpoiler,
          parentCommentId: _replyToCommentId,
        );
      }

      if (!mounted) return;
      _resetComposer();
      FocusScope.of(context).unfocus();
    } catch (e) {
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _deleteComment(
      BuildContext context,
      MediaCommentVm comment,
      ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(dialogContext.l10n.mediaCommentDeleteConfirmTitle),
          content: Text(dialogContext.l10n.mediaCommentDeleteConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dialogContext.l10n.cancelButton),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(dialogContext.l10n.mediaCommentDeleteButton),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      await _commentsCubit.deleteComment(commentId: comment.id);

      if (!mounted || !context.mounted) return;

      if (_editingComment?.id == comment.id) {
        _resetComposer();
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.mediaCommentDeletedDone)),
      );
    } catch (e) {
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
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

  Future<void> _setRating(BuildContext context, int? score) async {
    try {
      await context.read<MediaActionsCubit>().setRating(score);

      if (!mounted || !context.mounted) return;

      setState(() {
        _myRatingOverride = score;
      });

      unawaited(
        _detailCubit.load(
          mediaId: widget.preview.id,
          localeCode: _localeCode,
          markOpened: false,
        ),
      );

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.mediaActionRateDone)),
      );
    } catch (e) {
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _openRatingSheet(BuildContext context) async {
    final score = await showModalBottomSheet<int?>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RatingSheet(
        initialScore: _effectiveMyRating(_detailCubit.state.detail),
      ),
    );

    if (!mounted || !context.mounted) return;

    await _setRating(context, score);
  }

  Future<void> _handleMore(
      BuildContext context,
      MediaCardVm item,
      ) async {
    final action = await showModalBottomSheet<MediaMenuAction>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MediaActionMenuSheet(item: item),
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
          await _openRatingSheet(context);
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
          break;
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _openExternalLink(
      BuildContext context,
      String rawUrl,
      ) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.mediaDetailOpenSourceFailed)),
      );
      return;
    }

    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!context.mounted) return;

    if (!launched) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.mediaDetailOpenSourceFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgAnimation = CurvedAnimation(
      parent: widget.routeAnimation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    final contentAnimation = CurvedAnimation(
      parent: widget.routeAnimation,
      curve: const Interval(0.18, 1, curve: Curves.easeOutCubic),
      reverseCurve: Curves.easeInCubic,
    );

    final posterOverlayAnimation = CurvedAnimation(
      parent: widget.routeAnimation,
      curve: const Interval(0.08, 0.55, curve: Curves.easeOutCubic),
      reverseCurve: Curves.easeInCubic,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _detailCubit),
        BlocProvider.value(value: _commentsCubit),
        BlocProvider.value(value: _actionsCubit),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppSettingsCubit, AppSettingsState>(
            listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
            listener: (context, state) {
              unawaited(
                _detailCubit.load(
                  mediaId: widget.preview.id,
                  localeCode: state.locale.languageCode,
                  markOpened: false,
                ),
              );

              unawaited(
                _detailCubit.loadAiSimilarMedia(
                  mediaId: widget.preview.id,
                  localeCode: state.locale.languageCode,
                ),
              );
            },
          ),
          BlocListener<MediaDetailCubit, MediaDetailState>(
            listener: (context, state) {
              final detail = state.detail;
              if (detail == null) return;

              context.read<MediaFavoritesCubit>().setFavorite(
                detail.id,
                detail.isFavorite,
              );

              _myRatingOverride ??= detail.myRating;
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BlocBuilder<MediaDetailCubit, MediaDetailState>(
            builder: (context, state) {
              final detail = state.detail;
              final posterUrl = detail?.posterUrl ?? widget.preview.imageUrl;

              final previewVm = MediaCardVm(
                id: widget.preview.id,
                mediaTypeCode:
                detail?.mediaTypeCode ?? widget.preview.mediaTypeCode,
                title: detail?.title ?? widget.preview.title,
                imageUrl: posterUrl,
                trailerUrl: detail?.trailerUrl ?? widget.preview.trailerUrl,
                rating: detail?.averageRating ?? widget.preview.rating,
                genres: detail?.genres ?? widget.preview.genres,
                isFavorite: detail?.isFavorite ?? widget.preview.isFavorite,
              );

              return Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: FadeTransition(
                      opacity: bgAnimation,
                      child: DetailBackgroundMedia(
                        posterUrl: posterUrl,
                        trailerUrl:
                        detail?.trailerUrl ?? widget.preview.trailerUrl,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: AnimatedBuilder(
                      animation: bgAnimation,
                      builder: (context, child) {
                        final blur = 18 * bgAnimation.value;

                        return BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: blur,
                            sigmaY: blur,
                          ),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(
                                    0.06 + (0.12 * bgAnimation.value),
                                  ),
                                  Colors.black.withOpacity(
                                    0.10 + (0.14 * bgAnimation.value),
                                  ),
                                  Colors.black.withOpacity(
                                    0.32 + (0.18 * bgAnimation.value),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned.fill(
                    child: AnimatedBuilder(
                      animation: contentAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(
                            0,
                            24 * (1 - contentAnimation.value),
                          ),
                          child: Opacity(
                            opacity: contentAnimation.value,
                            child: child,
                          ),
                        );
                      },
                      child: NotificationListener<ScrollNotification>(
                        onNotification: _onScroll,
                        child: CustomScrollView(
                          physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics(),
                          ),
                          slivers: [
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  AppSpacing.pageHorizontal,
                                  92,
                                  AppSpacing.pageHorizontal,
                                  AppSpacing.xxxl,
                                ),
                                child: Column(
                                  children: [
                                    _DetailContent(
                                      heroTag: widget.heroTag,
                                      posterOverlayAnimation:
                                      posterOverlayAnimation,
                                      previewVm: previewVm,
                                      detail: detail,
                                      status: state.status,
                                      errorMessage: state.errorMessage,
                                      descriptionExpanded: _descriptionExpanded,
                                      myRating: _effectiveMyRating(detail),
                                      similarStatus: state.similarStatus,
                                      similarItems: state.similarItems,
                                      similarUsedMode: state.similarUsedMode,
                                      similarFallbackNoticeCode:
                                      state.similarFallbackNoticeCode,
                                      similarErrorMessage:
                                      state.similarErrorMessage,
                                      onSimilarRetry: () {
                                        unawaited(
                                          _detailCubit.loadAiSimilarMedia(
                                            mediaId: widget.preview.id,
                                            localeCode: _localeCode,
                                          ),
                                        );
                                      },
                                      onToggleDescription: () {
                                        setState(() {
                                          _descriptionExpanded =
                                          !_descriptionExpanded;
                                        });
                                      },
                                      onFavoriteTap: () =>
                                          _handleFavoriteTap(context),
                                      onMoreTap: () =>
                                          _handleMore(context, previewVm),
                                      onExternalLinkTap: (url) =>
                                          _openExternalLink(context, url),
                                      onRateTap: (score) =>
                                          _setRating(context, score),
                                    ),
                                    const SizedBox(height: 16),
                                    BlocBuilder<MediaCommentsCubit,
                                        MediaCommentsState>(
                                      builder: (context, commentsState) {
                                        return MediaCommentsSection(
                                          state: commentsState,
                                          controller: _commentController,
                                          focusNode: _commentFocusNode,
                                          containsSpoiler:
                                          _commentContainsSpoiler,
                                          isEditing: _editingComment != null,
                                          replyToNickname: _replyToNickname,
                                          onToggleSpoiler: () {
                                            setState(() {
                                              _commentContainsSpoiler =
                                              !_commentContainsSpoiler;
                                            });
                                          },
                                          onSubmit: () =>
                                              _submitComment(context),
                                          onCancelReply: () {
                                            setState(() {
                                              _replyToCommentId = null;
                                              _replyToNickname = null;
                                            });
                                          },
                                          onCancelEdit: () {
                                            setState(() {
                                              _editingComment = null;
                                            });
                                            _commentController.clear();
                                          },
                                          onReplyTap: _startReply,
                                          onEditTap: _startEdit,
                                          onDeleteTap: (comment) =>
                                              _deleteComment(context, comment),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: _GlassCircleButton(
                          icon: Icons.arrow_back_rounded,
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                    ),
                  ),
                  if (state.status == MediaDetailStatus.loading &&
                      state.detail == null)
                    const Center(
                      child: AppLoader(),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({
    required this.heroTag,
    required this.posterOverlayAnimation,
    required this.previewVm,
    required this.detail,
    required this.status,
    required this.errorMessage,
    required this.descriptionExpanded,
    required this.myRating,
    required this.similarStatus,
    required this.similarItems,
    required this.similarUsedMode,
    required this.similarFallbackNoticeCode,
    required this.similarErrorMessage,
    required this.onSimilarRetry,
    required this.onToggleDescription,
    required this.onFavoriteTap,
    required this.onMoreTap,
    required this.onExternalLinkTap,
    required this.onRateTap,
  });

  final Object heroTag;
  final Animation<double> posterOverlayAnimation;
  final MediaCardVm previewVm;
  final MediaDetailVm? detail;
  final MediaDetailStatus status;
  final String? errorMessage;
  final bool descriptionExpanded;
  final int? myRating;

  final MediaDetailSimilarStatus similarStatus;
  final List<MediaCardVm> similarItems;
  final String? similarUsedMode;
  final String? similarFallbackNoticeCode;
  final String? similarErrorMessage;
  final VoidCallback onSimilarRetry;

  final VoidCallback onToggleDescription;
  final VoidCallback onFavoriteTap;
  final VoidCallback onMoreTap;
  final ValueChanged<String> onExternalLinkTap;
  final ValueChanged<int?> onRateTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final posterWidth = math.min(width * 0.76, 340.0);

    final isFavorite = context.select(
          (MediaFavoritesCubit cubit) => cubit.favoriteOf(
        previewVm.id,
        fallback: previewVm.isFavorite,
      ),
    );

    if (status == MediaDetailStatus.failure && detail == null) {
      return Column(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: posterWidth,
              child: AspectRatio(
                aspectRatio: 2 / 3,
                child: _PosterHeroCard(
                  heroTag: heroTag,
                  overlayAnimation: posterOverlayAnimation,
                  item: previewVm,
                  isFavorite: isFavorite,
                  onFavoriteTap: onFavoriteTap,
                  onMoreTap: onMoreTap,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _GlassPanel(
            child: Text(
              errorMessage ?? context.l10n.errorGeneric,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }

    final title = detail?.title ?? previewVm.title;
    final originalTitle = detail?.originalTitle;
    final averageRating = detail?.averageRating ?? previewVm.rating;
    final ratingsCount = detail?.ratingsCount ?? 0;
    final commentsCount = detail?.commentsCount ?? 0;
    final typeName = detail?.mediaTypeName;
    final year = detail?.releaseYear;
    final ageRatingMin = detail?.ageRatingMin;
    final genres = detail?.genres ?? previewVm.genres;
    final description = detail?.fullDescription ?? detail?.shortDescription;
    final externalLinks =
        detail?.externalLinks ?? const <MediaDetailExternalLinkVm>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: posterWidth,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: _PosterHeroCard(
                heroTag: heroTag,
                overlayAnimation: posterOverlayAnimation,
                item: previewVm,
                isFavorite: isFavorite,
                onFavoriteTap: onFavoriteTap,
                onMoreTap: onMoreTap,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        _GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RatingSummary(
                rating: averageRating,
                ratingsCount: ratingsCount,
                commentsCount: commentsCount,
              ),
              const SizedBox(height: 18),
              _MyRatingPanel(
                currentRating: myRating,
                onRateTap: onRateTap,
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (originalTitle != null && originalTitle.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  originalTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white.withOpacity(0.82),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (typeName != null && typeName.trim().isNotEmpty)
                    _MetaChip(label: typeName),
                  if (year != null) _MetaChip(label: year.toString()),
                  if (ageRatingMin != null)
                    _MetaChip(
                      label: context.l10n.mediaDetailAgeChip(ageRatingMin),
                    ),
                  ...genres.map((genre) => _MetaChip(label: genre)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.mediaDetailAboutTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              if (description == null || description.trim().isEmpty)
                Text(
                  context.l10n.mediaDetailNoDescription,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.84),
                  ),
                )
              else ...[
                Text(
                  description,
                  maxLines: descriptionExpanded ? null : 7,
                  overflow: descriptionExpanded ? null : TextOverflow.fade,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.92),
                    height: 1.45,
                  ),
                ),
                if (description.length > 220) ...[
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: onToggleDescription,
                    child: Text(
                      descriptionExpanded
                          ? context.l10n.mediaDetailReadLess
                          : context.l10n.mediaDetailReadMore,
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
        if (externalLinks.isNotEmpty) ...[
          const SizedBox(height: 16),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.mediaDetailSourcesTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...externalLinks.map(
                      (link) => _ExternalLinkTile(
                    link: link,
                    onTap: () => onExternalLinkTap(link.url),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        _AiSimilarMediaSection(
          currentMediaId: previewVm.id,
          status: similarStatus,
          items: similarItems,
          usedMode: similarUsedMode,
          fallbackNoticeCode: similarFallbackNoticeCode,
          errorMessage: similarErrorMessage,
          onRetry: onSimilarRetry,
        ),
      ],
    );
  }
}

class _AiSimilarMediaSection extends StatelessWidget {
  const _AiSimilarMediaSection({
    required this.currentMediaId,
    required this.status,
    required this.items,
    required this.usedMode,
    required this.fallbackNoticeCode,
    required this.errorMessage,
    required this.onRetry,
  });

  final String currentMediaId;
  final MediaDetailSimilarStatus status;
  final List<MediaCardVm> items;
  final String? usedMode;
  final String? fallbackNoticeCode;
  final String? errorMessage;
  final VoidCallback onRetry;

  bool get _isAiResult {
    final normalizedMode = usedMode?.trim().toLowerCase();
    final normalizedNotice = fallbackNoticeCode?.trim();

    return normalizedMode == 'ai' &&
        (normalizedNotice == null || normalizedNotice.isEmpty);
  }

  String _title(BuildContext context) {
    final isEn = Localizations.localeOf(context).languageCode == 'en';

    if (_isAiResult) {
      return isEn ? 'AI picked similar media' : 'AI подобрал похожее';
    }

    return isEn ? 'Similar by genres' : 'Похожие по жанрам';
  }

  String _loadingText(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'en'
        ? 'Looking for similar media...'
        : 'Ищем похожие медиа...';
  }

  String _errorText(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'en'
        ? 'Could not load similar media.'
        : 'Не удалось загрузить похожие медиа.';
  }

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MediaDetailSimilarStatus.initial:
        return const SizedBox.shrink();

      case MediaDetailSimilarStatus.loading:
        return _GlassPanel(
          child: Row(
            children: [
              const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _loadingText(context),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.88),
                  ),
                ),
              ),
            ],
          ),
        );

      case MediaDetailSimilarStatus.failure:
        final message = errorMessage?.trim().isNotEmpty == true
            ? AppExceptionMapper.map(context, errorMessage!)
            : _errorText(context);

        return _GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _title(context),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.78),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: onRetry,
                child: Text(context.l10n.retryButton),
              ),
            ],
          ),
        );

      case MediaDetailSimilarStatus.success:
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }

        return HomeSectionCarousel(
          title: _title(context),
          items: items,
          pageStorageKey: 'similar_$currentMediaId',
        );
    }
  }
}

class _PosterHeroCard extends StatelessWidget {
  const _PosterHeroCard({
    required this.heroTag,
    required this.overlayAnimation,
    required this.item,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onMoreTap,
  });

  final Object heroTag;
  final Animation<double> overlayAnimation;
  final MediaCardVm item;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MediaActionsCubit, MediaActionsState>(
      builder: (context, state) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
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
                    highlighted: true,
                    enableVideo: true,
                  ),
                ),
              ),
              Positioned.fill(
                child: FadeTransition(
                  opacity: overlayAnimation,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x30000000),
                          Color(0x12000000),
                          Color(0xA6000000),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: FadeTransition(
                  opacity: overlayAnimation,
                  child: Row(
                    children: [
                      _GlassCircleButton(
                        icon: isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        onPressed: state.isBusy ? null : onFavoriteTap,
                      ),
                      const Spacer(),
                      _GlassCircleButton(
                        icon: Icons.more_vert_rounded,
                        onPressed: state.isBusy ? null : onMoreTap,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RatingSummary extends StatelessWidget {
  const _RatingSummary({
    required this.rating,
    required this.ratingsCount,
    required this.commentsCount,
  });

  final double rating;
  final int ratingsCount;
  final int commentsCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filled = rating.round().clamp(0, 5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < 5; i++)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Icon(
                  Icons.star_rounded,
                  size: 20,
                  color: i < filled ? AppColors.brand : AppColors.starInactive,
                ),
              ),
            const SizedBox(width: 8),
            Text(
              rating.toStringAsFixed(1),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${context.l10n.mediaDetailRatingsCount(ratingsCount)} · ${context.l10n.mediaDetailCommentsCount(commentsCount)}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

class _MyRatingPanel extends StatelessWidget {
  const _MyRatingPanel({
    required this.currentRating,
    required this.onRateTap,
  });

  final int? currentRating;
  final ValueChanged<int?> onRateTap;

  String _label(BuildContext context, int value) {
    switch (value) {
      case 1:
        return context.l10n.ratingValue1;
      case 2:
        return context.l10n.ratingValue2;
      case 3:
        return context.l10n.ratingValue3;
      case 4:
        return context.l10n.ratingValue4;
      case 5:
        return context.l10n.ratingValue5;
      default:
        return context.l10n.ratingChooseHint;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = currentRating ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.mediaDetailMyRatingTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value == 0
              ? context.l10n.mediaDetailMyRatingHint
              : _label(context, value),
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white.withOpacity(0.76),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var i = 1; i <= 5; i++)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Material(
                  color: Colors.transparent,
                  child: InkResponse(
                    radius: 24,
                    onTap: () => onRateTap(i),
                    onLongPress: i == value ? () => onRateTap(null) : null,
                    child: Icon(
                      i <= value
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      size: 30,
                      color: i <= value
                          ? AppColors.brand
                          : Colors.white.withOpacity(0.72),
                    ),
                  ),
                ),
              ),
            if (currentRating != null) ...[
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => onRateTap(null),
                child: Text(context.l10n.mediaDetailClearMyRating),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _ExternalLinkTile extends StatelessWidget {
  const _ExternalLinkTile({
    required this.link,
    required this.onTap,
  });

  final MediaDetailExternalLinkVm link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final subtitleParts = <String>[
      if (link.label != null && link.label!.trim().isNotEmpty)
        link.label!.trim(),
      if (link.countryCode != null && link.countryCode!.trim().isNotEmpty)
        link.countryCode!.trim().toUpperCase(),
    ];

    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Colors.white.withOpacity(0.12),
        child: const Icon(
          Icons.open_in_new_rounded,
          color: Colors.white,
        ),
      ),
      title: Text(
        link.providerName,
        style: theme.textTheme.titleMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: subtitleParts.isEmpty
          ? null
          : Text(
        subtitleParts.join(' · '),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: Colors.white.withOpacity(0.72),
        ),
      ),
      trailing: TextButton(
        onPressed: onTap,
        child: Text(context.l10n.mediaDetailOpenSourceButton),
      ),
      onTap: onTap,
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.30),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: child,
      ),
    );
  }
}

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.34),
      shape: const CircleBorder(),
      child: InkResponse(
        onTap: onPressed,
        radius: 24,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}