import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_shadows.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../domain/home_models.dart';
import 'media_card.dart';

class HomeSectionCarousel extends StatefulWidget {
  const HomeSectionCarousel({
    super.key,
    required this.title,
    required this.items,
    this.pageStorageKey,
  });

  final String title;
  final List<MediaCardVm> items;
  final String? pageStorageKey;

  @override
  State<HomeSectionCarousel> createState() => _HomeSectionCarouselState();
}

class _HomeSectionCarouselState extends State<HomeSectionCarousel>
    with AutomaticKeepAliveClientMixin<HomeSectionCarousel> {
  late final PageController _controller;
  late final int _initialPage;
  double _page = 0;

  @override
  void initState() {
    super.initState();

    final base = widget.items.isEmpty ? 0 : widget.items.length * 10000;
    _initialPage = base;
    _page = _initialPage.toDouble();

    _controller = PageController(
      viewportFraction: 0.48,
      initialPage: _initialPage,
      keepPage: true,
    )..addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncPageFromController();
    });
  }

  void _onScroll() {
    if (!_controller.hasClients) return;

    final newPage = _controller.page ?? _page;
    if ((newPage - _page).abs() < 0.0001) return;

    setState(() {
      _page = newPage;
    });
  }

  void _syncPageFromController() {
    if (!mounted || !_controller.hasClients) return;

    final restoredPage = _controller.page ?? _initialPage.toDouble();
    if ((restoredPage - _page).abs() < 0.0001) return;

    setState(() {
      _page = restoredPage;
    });
  }

  void _snapToNearest() {
    if (!_controller.hasClients) return;

    final current = _controller.page;
    if (current == null) return;

    final target = current.round();
    if ((current - target).abs() < 0.001) return;

    _controller.animateToPage(
      target,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void didUpdateWidget(covariant HomeSectionCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.items.length != widget.items.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _syncPageFromController();
      });
    }
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    final brightness = Theme.of(context).brightness;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          child: Container(
            height: AppSpacing.sectionHeaderHeight,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              boxShadow: AppShadows.section(brightness),
            ),
            child: Text(
              widget.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: AppSpacing.homeCarouselHeight,
          child: NotificationListener<ScrollEndNotification>(
            onNotification: (_) {
              _snapToNearest();
              return false;
            },
            child: PageView.builder(
              key: PageStorageKey<String>(
                widget.pageStorageKey ?? 'carousel_${widget.title}',
              ),
              controller: _controller,
              physics: const PageScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              pageSnapping: true,
              clipBehavior: Clip.none,
              itemBuilder: (context, index) {
                final item = widget.items[index % widget.items.length];

                final signedDelta = (_page - index).clamp(-1.2, 1.2);
                final distance = signedDelta.abs();

                final scale = 1 - (0.18 * distance);
                final translateY = 24 * distance;
                final opacity = 1 - (0.20 * distance);

                final parallax = signedDelta * 18;

                return Transform.translate(
                  offset: Offset(0, translateY),
                  child: Transform.scale(
                    scale: scale,
                    alignment: Alignment.topCenter,
                    child: Opacity(
                      opacity: opacity,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: MediaCard(
                          item: item,
                          highlighted: distance < 0.45,
                          parallax: parallax,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}