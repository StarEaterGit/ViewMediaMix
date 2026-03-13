import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';

class CommentComposer extends StatelessWidget {
  const CommentComposer({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isSubmitting,
    required this.containsSpoiler,
    required this.isEditing,
    this.replyToNickname,
    required this.onToggleSpoiler,
    required this.onSubmit,
    required this.onCancelReply,
    required this.onCancelEdit,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isSubmitting;
  final bool containsSpoiler;
  final bool isEditing;
  final String? replyToNickname;
  final VoidCallback onToggleSpoiler;
  final VoidCallback onSubmit;
  final VoidCallback onCancelReply;
  final VoidCallback onCancelEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasReply = replyToNickname != null && replyToNickname!.trim().isNotEmpty;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isEditing || hasReply) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (isEditing)
                    InputChip(
                      label: Text(context.l10n.mediaCommentEditingLabel),
                      onDeleted: onCancelEdit,
                    ),
                  if (hasReply)
                    InputChip(
                      label: Text(
                        context.l10n.mediaCommentReplyingTo(replyToNickname!),
                      ),
                      onDeleted: onCancelReply,
                    ),
                ],
              ),
              const SizedBox(height: 10),
            ],
            TextField(
              controller: controller,
              focusNode: focusNode,
              minLines: 3,
              maxLines: 7,
              textInputAction: TextInputAction.newline,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: context.l10n.mediaCommentFieldHint,
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.56),
                ),
                filled: true,
                fillColor: Colors.black.withOpacity(0.16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.08),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.08),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilterChip(
                  selected: containsSpoiler,
                  onSelected: (_) => onToggleSpoiler(),
                  label: Text(context.l10n.mediaCommentSpoilerToggle),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: isSubmitting ? null : onSubmit,
                  child: Text(
                    isEditing
                        ? context.l10n.mediaCommentSaveButton
                        : context.l10n.mediaCommentSendButton,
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