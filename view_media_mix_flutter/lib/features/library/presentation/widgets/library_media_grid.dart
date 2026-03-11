import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../home/domain/home_models.dart';
import '../../../home/presentation/widgets/media_card.dart';
import '../../domain/library_models.dart';

class LibraryMediaGrid extends StatelessWidget {
  const LibraryMediaGrid({
    super.key,
    required this.items,
    required this.isLoadingMore,
    this.currentListBucket,
  });

  final List<MediaCardVm> items;
  final bool isLoadingMore;
  final LibraryBucketVm? currentListBucket;

  @override
  Widget build(BuildContext context) {
    final removableList = currentListBucket != null &&
        currentListBucket!.kind == LibraryBucketKind.userList &&
        currentListBucket!.code != 'favorites';

    return Column(
      children: [
        GridView.builder(
          itemCount: items.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: AppSpacing.lg,
            crossAxisSpacing: AppSpacing.lg,
            childAspectRatio: 0.66,
          ),
          itemBuilder: (context, index) {
            final item = items[index];

            return Align(
              alignment: Alignment.topCenter,
              child: MediaCard(
                item: item,
                highlighted: false,
                currentUserListId:
                removableList ? currentListBucket!.id : null,
                currentUserListTitle:
                removableList ? currentListBucket!.title : null,
              ),
            );
          },
        ),
        if (isLoadingMore)
          const Padding(
            padding: EdgeInsets.only(top: AppSpacing.lg),
            child: SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
      ],
    );
  }
}