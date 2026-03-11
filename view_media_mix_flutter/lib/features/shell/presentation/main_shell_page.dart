import 'package:flutter/material.dart';

import '../../../core/design_system/tokens/app_colors.dart';
import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_shadows.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/i18n/l10n.dart';
import '../../home/presentation/home_page.dart';
import '../../home/presentation/widgets/quick_settings_sheet.dart';
import '../../library/presentation/library_page.dart';

class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  late final PageController _controller;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(int index) {
    if (_index == index) return;

    setState(() => _index = index);

    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _openQuickSettings() async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const QuickSettingsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final items = <_ShellItem>[
      _ShellItem(label: l10n.homeTab, icon: Icons.home_rounded),
      _ShellItem(label: l10n.searchTab, icon: Icons.search_rounded),
      _ShellItem(label: l10n.recommendationsTab, icon: Icons.card_giftcard_rounded),
      _ShellItem(label: l10n.listsTab, icon: Icons.article_outlined),
      _ShellItem(label: l10n.profileTab, icon: Icons.person_outline_rounded),
    ];

    return Scaffold(
      extendBody: true,
      floatingActionButton: _index == 0
          ? FloatingActionButton(
        onPressed: _openQuickSettings,
        child: const Icon(Icons.tune_rounded),
      )
          : null,
      body: PageView(
        controller: _controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const HomePage(),
          _ShellPlaceholderPage(
            title: l10n.searchTab,
            icon: Icons.search_rounded,
          ),
          _ShellPlaceholderPage(
            title: l10n.recommendationsTab,
            icon: Icons.card_giftcard_rounded,
          ),
          const LibraryPage(),
          _ShellPlaceholderPage(
            title: l10n.listsTab,
            icon: Icons.article_outlined,
          ),
          _ShellPlaceholderPage(
            title: l10n.profileTab,
            icon: Icons.person_outline_rounded,
          ),
        ],
      ),
      bottomNavigationBar: _MainBottomBar(
        items: items,
        currentIndex: _index,
        onTap: _select,
      ),
    );
  }
}

class _ShellItem {
  const _ShellItem({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

class _MainBottomBar extends StatelessWidget {
  const _MainBottomBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<_ShellItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final activeColor = onSurface.withOpacity(0.90);
    final inactiveColor = AppColors.brand.withOpacity(0.75);

    return Container(
      decoration: BoxDecoration(
        color: surface,
        boxShadow: AppShadows.navigation(brightness),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.navBarHeight,
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final selected = index == currentIndex;

              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedScale(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          scale: selected ? 1.08 : 1,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            child: Icon(
                              item.icon,
                              size: 30,
                              color: selected ? activeColor : inactiveColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected ? activeColor : inactiveColor,
                          ),
                          child: Text(item.label),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _ShellPlaceholderPage extends StatelessWidget {
  const _ShellPlaceholderPage({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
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
          title: Text(title),
        ),
        SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 56,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.35),
                ),
                const SizedBox(height: 12),
                Text(
                  context.l10n.comingSoonTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.comingSoonSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}