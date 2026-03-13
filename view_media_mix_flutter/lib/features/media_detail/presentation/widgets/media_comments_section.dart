import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';
import '../../bloc/media_comments_state.dart';
import '../../domain/media_comment_models.dart';
import 'comment_card.dart';
import 'comment_composer.dart';

class MediaCommentsSection extends StatelessWidget {
  const MediaCommentsSection({
    super.key,
    required this.state,
    required this.controller,
    required this.focusNode,
    required this.containsSpoiler,
    required this.isEditing,
    this.replyToNickname,
    required this.onToggleSpoiler,
    required this.onSubmit,
    required this.onCancelReply,
    required this.onCancelEdit,
    required this.onReplyTap,
    required this.onEditTap,
    required this.onDeleteTap,
  });

  final MediaCommentsState state;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool containsSpoiler;
  final bool isEditing;
  final String? replyToNickname;
  final VoidCallback onToggleSpoiler;
  final VoidCallback onSubmit;
  final VoidCallback onCancelReply;
  final VoidCallback onCancelEdit;
  final ValueChanged<MediaCommentVm> onReplyTap;
  final ValueChanged<MediaCommentVm> onEditTap;
  final ValueChanged<MediaCommentVm> onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final roots = state.items.where((e) => e.parentCommentId == null).toList();

    final repliesByParent = <String, List<MediaCommentVm>>{};
    for (final item in state.items.where((e) => e.parentCommentId != null)) {
      repliesByParent.putIfAbsent(item.parentCommentId!, () => []).add(item);
    }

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.mediaCommentsTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            CommentComposer(
              controller: controller,
              focusNode: focusNode,
              isSubmitting: state.isSubmitting,
              containsSpoiler: containsSpoiler,
              isEditing: isEditing,
              replyToNickname: replyToNickname,
              onToggleSpoiler: onToggleSpoiler,
              onSubmit: onSubmit,
              onCancelReply: onCancelReply,
              onCancelEdit: onCancelEdit,
            ),
            const SizedBox(height: 16),
            if (state.status == MediaCommentsStatus.loading &&
                state.items.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else if (roots.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  context.l10n.mediaCommentsEmpty,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.74),
                  ),
                ),
              )
            else
              Column(
                children: [
                  for (final root in roots) ...[
                    CommentCard(
                      comment: root,
                      replies: repliesByParent[root.id] ?? const [],
                      onReplyTap: onReplyTap,
                      onEditTap: onEditTap,
                      onDeleteTap: onDeleteTap,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (state.isLoadingMore)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}