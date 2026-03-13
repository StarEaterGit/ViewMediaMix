import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';
import '../../domain/media_comment_models.dart';

class CommentCard extends StatefulWidget {
  const CommentCard({
    super.key,
    required this.comment,
    required this.replies,
    required this.onReplyTap,
    required this.onEditTap,
    required this.onDeleteTap,
    this.isReply = false,
  });

  final MediaCommentVm comment;
  final List<MediaCommentVm> replies;
  final ValueChanged<MediaCommentVm> onReplyTap;
  final ValueChanged<MediaCommentVm> onEditTap;
  final ValueChanged<MediaCommentVm> onDeleteTap;
  final bool isReply;

  @override
  State<CommentCard> createState() => _CommentCardState();
}

class _CommentCardState extends State<CommentCard> {
  bool _spoilerRevealed = false;
  bool _repliesExpanded = false;

  String _formatDate(BuildContext context, DateTime value) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DateFormat.yMMMd(locale).add_Hm().format(value.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final comment = widget.comment;

    final bodyWidget = comment.isDeleted
        ? Text(
      context.l10n.mediaCommentDeleted,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: Colors.white.withOpacity(0.56),
        fontStyle: FontStyle.italic,
      ),
    )
        : comment.containsSpoiler && !_spoilerRevealed
        ? TextButton.icon(
      onPressed: () {
        setState(() {
          _spoilerRevealed = true;
        });
      },
      icon: const Icon(Icons.visibility_outlined),
      label: Text(context.l10n.mediaCommentRevealSpoiler),
    )
        : Text(
      comment.body,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: Colors.white.withOpacity(0.92),
        height: 1.38,
      ),
    );

    final initial = comment.authorNickname.trim().isNotEmpty
        ? comment.authorNickname.trim().characters.first.toUpperCase()
        : '?';

    final repliesCount = widget.replies.length;

    return Padding(
      padding: EdgeInsets.only(
        left: widget.isReply ? 24 : 0,
        top: widget.isReply ? 10 : 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: Colors.white.withOpacity(0.06),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: widget.isReply ? 16 : 18,
                        backgroundColor: Colors.white.withOpacity(0.12),
                        child: Text(
                          initial,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                Text(
                                  comment.authorNickname,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (comment.authorRating != null)
                                  DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.08),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.pill,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.star_rounded,
                                            size: 14,
                                            color: AppColors.brand,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${comment.authorRating}/5',
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Wrap(
                              spacing: 6,
                              children: [
                                Text(
                                  _formatDate(context, comment.createdAt),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withOpacity(0.62),
                                  ),
                                ),
                                if (comment.updatedAt != null &&
                                    comment.deletedAt == null)
                                  Text(
                                    context.l10n.mediaCommentEditedLabel,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white.withOpacity(0.62),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (comment.isMine && !comment.isDeleted)
                        PopupMenuButton<String>(
                          icon: const Icon(
                            Icons.more_horiz_rounded,
                            color: Colors.white,
                          ),
                          itemBuilder: (context) => [
                            PopupMenuItem<String>(
                              value: 'edit',
                              child: Text(context.l10n.mediaCommentEditButton),
                            ),
                            PopupMenuItem<String>(
                              value: 'delete',
                              child: Text(context.l10n.mediaCommentDeleteButton),
                            ),
                          ],
                          onSelected: (value) {
                            switch (value) {
                              case 'edit':
                                widget.onEditTap(comment);
                                break;
                              case 'delete':
                                widget.onDeleteTap(comment);
                                break;
                            }
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  bodyWidget,
                  if (!comment.isDeleted) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () => widget.onReplyTap(comment),
                          child: Text(context.l10n.mediaCommentReplyButton),
                        ),
                        if (!widget.isReply && repliesCount > 0)
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _repliesExpanded = !_repliesExpanded;
                              });
                            },
                            child: Text(
                              _repliesExpanded
                                  ? context.l10n.mediaCommentHideReplies
                                  : context.l10n
                                  .mediaCommentShowReplies(repliesCount),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (!widget.isReply && repliesCount > 0 && _repliesExpanded) ...[
            const SizedBox(height: 10),
            Column(
              children: widget.replies
                  .map(
                    (reply) => CommentCard(
                  comment: reply,
                  replies: const [],
                  isReply: true,
                  onReplyTap: widget.onReplyTap,
                  onEditTap: widget.onEditTap,
                  onDeleteTap: widget.onDeleteTap,
                ),
              )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}