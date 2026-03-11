import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/settings/app_settings_state.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/i18n/l10n.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';
import '../data/home_repository.dart';
import '../domain/home_models.dart';
import 'widgets/home_section_carousel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin<HomePage> {
  late final HomeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = HomeCubit(context.read<HomeRepository>())
      ..load(
        localeCode: context.read<AppSettingsCubit>().state.locale.languageCode,
      );
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider.value(
      value: _cubit,
      child: BlocListener<AppSettingsCubit, AppSettingsState>(
        listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
        listener: (context, state) {
          context.read<HomeCubit>().load(
            localeCode: state.locale.languageCode,
          );
        },
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return switch (state.status) {
              HomeStatus.initial ||
              HomeStatus.loading => const _HomeLoadingView(),
              HomeStatus.failure => _HomeErrorView(
                message: state.errorMessage,
                onRetry: () => context.read<HomeCubit>().load(
                  localeCode: context
                      .read<AppSettingsCubit>()
                      .state
                      .locale
                      .languageCode,
                ),
              ),
              HomeStatus.success => _HomeContentView(
                sections: state.sections,
              ),
            };
          },
        ),
      ),
    );
  }
}

class _HomeLoadingView extends StatelessWidget {
  const _HomeLoadingView();

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        _HomeAppBar(),
        SliverFillRemaining(
          child: Center(child: AppLoader()),
        ),
      ],
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  const _HomeErrorView({
    required this.message,
    required this.onRetry,
  });

  final String? message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const _HomeAppBar(),
        SliverFillRemaining(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message ?? context.l10n.errorGeneric),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: onRetry,
                    child: Text(context.l10n.retryButton),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeContentView extends StatelessWidget {
  const _HomeContentView({
    required this.sections,
  });

  final List<HomeSectionVm> sections;

  @override
  Widget build(BuildContext context) {
    if (sections.isEmpty) {
      return CustomScrollView(
        slivers: [
          const _HomeAppBar(),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.movie_filter_outlined, size: 56),
                    const SizedBox(height: 12),
                    Text(
                      context.l10n.noMediaAvailable,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),

                  ],
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      return CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const _HomeAppBar(),
          SliverPadding(
            padding: const EdgeInsets.only(top: AppSpacing.lg),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final section = sections[index];

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == sections.length - 1
                          ? 120
                          : AppSpacing.sectionGap,
                    ),
                    child: HomeSectionCarousel(
                      title: section.title,
                      items: section.items,
                    ),
                  );
                },
                childCount: sections.length,
              ),
            ),
          ),
        ],
      );
    }
  }
}

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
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
      title: Text(context.l10n.homeScreenTitle),
    );
  }
}
