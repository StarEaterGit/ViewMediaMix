import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/design_system/tokens/app_radius.dart';
import '../../../core/design_system/tokens/app_shadows.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/settings/app_settings_state.dart';
import '../../../core/widgets/app_loader.dart';
import '../../ai_settings/bloc/ai_settings_cubit.dart';
import '../../ai_settings/data/ai_settings_repository.dart';
import '../../session/bloc/session_bloc.dart';
import '../../session/bloc/session_event.dart';

import '../bloc/profile_cubit.dart';
import '../bloc/profile_state.dart';

import '../data/profile_repository.dart';
import '../domain/profile_models.dart';
import 'profile_media_page.dart';
import 'widgets/ai_provider_editor_sheet.dart';
import 'widgets/ai_settings_section.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin<ProfilePage> {
  late final ProfileCubit _cubit;
  late final AiSettingsCubit _aiCubit;
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _cubit = ProfileCubit(context.read<ProfileRepository>())..load();
    _aiCubit = AiSettingsCubit(context.read<AiSettingsRepository>())..load();
  }

  @override
  void dispose() {
    _cubit.close();
    _aiCubit.close();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> _pickAvatar() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 88,
      maxWidth: 1200,
    );

    if (!mounted || file == null) return;

    try {
      await _cubit.setAvatar(file);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.profileAvatarUpdated)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _removeAvatar() async {
    try {
      await _cubit.removeAvatar();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.profileAvatarRemoved)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _openAvatarMenu(ProfileVm profile) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.photo_library_outlined),
                    title: Text(context.l10n.profileChangeAvatar),
                    onTap: () => Navigator.of(context).pop('change'),
                  ),
                  if (profile.avatarUrl != null)
                    ListTile(
                      leading: const Icon(Icons.delete_outline_rounded),
                      title: Text(context.l10n.profileRemoveAvatar),
                      onTap: () => Navigator.of(context).pop('remove'),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );

    if (!mounted || action == null) return;

    if (action == 'change') {
      await _pickAvatar();
    } else if (action == 'remove') {
      await _removeAvatar();
    }
  }

  Future<void> _savePreferences({
    required ProfileVm profile,
    String? themeMode,
    String? interfaceLocale,
    bool? showSensitiveGenres,
    String? recommendationAlgorithm,
  }) async {
    final nextThemeMode = themeMode ?? profile.themeMode;
    final nextLocale = interfaceLocale ?? profile.interfaceLocale;
    final nextSensitive = showSensitiveGenres ?? profile.showSensitiveGenres;
    final nextAlgorithm =
        recommendationAlgorithm ?? profile.recommendationAlgorithm;

    try {
      await _cubit.saveSettings(
        themeMode: nextThemeMode,
        interfaceLocale: nextLocale,
        showSensitiveGenres: nextSensitive,
        recommendationAlgorithm: nextAlgorithm,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(dialogContext.l10n.profileLogoutTitle),
          content: Text(dialogContext.l10n.profileLogoutMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dialogContext.l10n.cancelButton),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(dialogContext.l10n.signOutButton),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      context.read<SessionBloc>().add(const SessionSignedOutRequested());
    }
  }

  void _openMediaPage(ProfileMediaKind kind, String title) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProfileMediaPage(
          kind: kind,
          title: title,
        ),
      ),
    );
  }

  Future<void> _openAiEditor({
    AiProviderConfigDto? config,
  }) async {
    final data = _aiCubit.state.data;
    if (data == null) return;

    final result = await showModalBottomSheet<AiProviderEditorResult>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AiProviderEditorSheet(
        providers: data.providers,
        initialConfig: config,
        isSubmitting: _aiCubit.state.isSubmitting,
      ),
    );

    if (!mounted || result == null) return;

    try {
      await _aiCubit.saveConfig(
        configId: result.configId,
        providerCode: result.providerCode,
        modelCode: result.modelCode,
        secretJson: result.secretJson,
        additionalInstructions: result.additionalInstructions,
        isEnabled: result.isEnabled,
        isDefault: result.isDefault,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.saveButton)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _deleteAiConfig(AiProviderConfigDto config) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete AI config?'),
          content: Text(
            'Configuration for ${config.providerCode} will be removed.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dialogContext.l10n.cancelButton),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(dialogContext.l10n.deleteButton),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await _aiCubit.deleteConfig(config.id);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.libraryListDeleted)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  Future<void> _testAiConfig(AiProviderConfigDto config) async {
    try {
      final result = await _aiCubit.testConfig(
        configId: config.id,
        providerCode: config.providerCode,
        modelCode: config.modelCode,
        secretJson: const {},
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _cubit),
        BlocProvider.value(value: _aiCubit),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppSettingsCubit, AppSettingsState>(
            listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
            listener: (context, state) {
              _cubit.load();
              _aiCubit.load();
            },
          ),
        ],
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final aiState = context.watch<AiSettingsCubit>().state;

            return switch (state.status) {
              ProfileStatus.initial || ProfileStatus.loading =>
              const _LoadingView(),
              ProfileStatus.failure => _ErrorView(
                message: state.errorMessage,
                onRetry: _cubit.load,
              ),
              ProfileStatus.success => _ContentView(
                profile: state.profile!,
                aiState: aiState,
                isSaving: state.isSaving,
                isUpdatingAvatar: state.isUpdatingAvatar,
                onAvatarTap: () => _openAvatarMenu(state.profile!),
                onThemeChanged: (mode) async {
                  await context.read<AppSettingsCubit>().setThemeMode(
                    switch (mode) {
                      'light' => ThemeMode.light,
                      'dark' => ThemeMode.dark,
                      _ => ThemeMode.system,
                    },
                  );

                  if (!mounted) return;

                  await _savePreferences(
                    profile: state.profile!,
                    themeMode: mode,
                  );
                },
                onLocaleChanged: (localeCode) async {
                  await context
                      .read<AppSettingsCubit>()
                      .setLocale(Locale(localeCode));

                  if (!mounted) return;

                  await _savePreferences(
                    profile: state.profile!,
                    interfaceLocale: localeCode,
                  );
                },
                onSensitiveChanged: (value) => _savePreferences(
                  profile: state.profile!,
                  showSensitiveGenres: value,
                ),
                onRecommendationChanged: (value) => _savePreferences(
                  profile: state.profile!,
                  recommendationAlgorithm: value,
                ),
                onOpenHidden: () => _openMediaPage(
                  ProfileMediaKind.hidden,
                  context.l10n.profileHiddenTitle,
                ),
                onOpenExcluded: () => _openMediaPage(
                  ProfileMediaKind.excluded,
                  context.l10n.profileExcludedTitle,
                ),
                onOpenHistory: () => _openMediaPage(
                  ProfileMediaKind.history,
                  context.l10n.profileHistoryTitle,
                ),
                onSignOut: _confirmSignOut,
                onAddAiConfig: () => _openAiEditor(),
                onEditAiConfig: (config) => _openAiEditor(config: config),
                onDeleteAiConfig: _deleteAiConfig,
                onTestAiConfig: _testAiConfig,
              ),
            };
          },
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        _ProfileAppBar(),
        SliverFillRemaining(
          child: Center(child: AppLoader()),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String? message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const _ProfileAppBar(),
        SliverFillRemaining(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message ?? context.l10n.errorGeneric),
                  const SizedBox(height: 12),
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

class _ContentView extends StatelessWidget {
  const _ContentView({
    required this.profile,
    required this.aiState,
    required this.isSaving,
    required this.isUpdatingAvatar,
    required this.onAvatarTap,
    required this.onThemeChanged,
    required this.onLocaleChanged,
    required this.onSensitiveChanged,
    required this.onRecommendationChanged,
    required this.onOpenHidden,
    required this.onOpenExcluded,
    required this.onOpenHistory,
    required this.onSignOut,
    required this.onAddAiConfig,
    required this.onEditAiConfig,
    required this.onDeleteAiConfig,
    required this.onTestAiConfig,
  });

  final ProfileVm profile;
  final AiSettingsState aiState;
  final bool isSaving;
  final bool isUpdatingAvatar;
  final VoidCallback onAvatarTap;
  final ValueChanged<String> onThemeChanged;
  final ValueChanged<String> onLocaleChanged;
  final ValueChanged<bool> onSensitiveChanged;
  final ValueChanged<String> onRecommendationChanged;
  final VoidCallback onOpenHidden;
  final VoidCallback onOpenExcluded;
  final VoidCallback onOpenHistory;
  final VoidCallback onSignOut;
  final VoidCallback onAddAiConfig;
  final ValueChanged<AiProviderConfigDto> onEditAiConfig;
  final ValueChanged<AiProviderConfigDto> onDeleteAiConfig;
  final ValueChanged<AiProviderConfigDto> onTestAiConfig;

  String _normalizedRecommendationAlgorithm(String value) {
    return switch (value) {
      'popular' => 'popular_v1',
      'ai' => 'ai_picks_v1',
      'ai_picks' => 'ai_picks_v1',
      'taste' => 'auto',
      _ => value,
    };
  }

  @override
  Widget build(BuildContext context) {
    final recommendationAlgorithm =
    _normalizedRecommendationAlgorithm(profile.recommendationAlgorithm);

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      slivers: [
        const _ProfileAppBar(),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              AppSpacing.lg,
              AppSpacing.pageHorizontal,
              120,
            ),
            child: Column(
              children: [
                _ProfileSummaryCard(
                  profile: profile,
                  isUpdatingAvatar: isUpdatingAvatar,
                  onAvatarTap: onAvatarTap,
                ),
                const SizedBox(height: AppSpacing.lg),
                _ProfileSectionCard(
                  title: context.l10n.profileAccountSectionTitle,
                  child: Column(
                    children: [
                      _InfoRow(
                        title: context.l10n.nicknameLabel,
                        value: profile.nickname ?? '—',
                      ),
                      _InfoRow(
                        title: context.l10n.emailLabel,
                        value: profile.email ?? '—',
                      ),
                      _InfoRow(
                        title: context.l10n.countryLabel,
                        value: profile.countryCode ?? '—',
                      ),
                      _InfoRow(
                        title: context.l10n.birthDateLabel,
                        value: profile.birthDate == null
                            ? '—'
                            : '${profile.birthDate!.day.toString().padLeft(2, '0')}.'
                            '${profile.birthDate!.month.toString().padLeft(2, '0')}.'
                            '${profile.birthDate!.year}',
                      ),
                      const SizedBox(height: 8),
                      const Divider(),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.logout_rounded,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        title: Text(
                          context.l10n.signOutButton,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          context.l10n.profileLogoutTileSubtitle,
                        ),
                        onTap: onSignOut,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _ProfileSectionCard(
                  title: context.l10n.profileAppSectionTitle,
                  subtitle: context.l10n.profileAppSectionSubtitle,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.profileThemeTitle),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _ChoiceChip(
                            label: context.l10n.themeSystem,
                            selected: profile.themeMode == 'system',
                            onTap: () => onThemeChanged('system'),
                          ),
                          _ChoiceChip(
                            label: context.l10n.themeLight,
                            selected: profile.themeMode == 'light',
                            onTap: () => onThemeChanged('light'),
                          ),
                          _ChoiceChip(
                            label: context.l10n.themeDark,
                            selected: profile.themeMode == 'dark',
                            onTap: () => onThemeChanged('dark'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(context.l10n.profileLanguageTitle),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _ChoiceChip(
                            label: 'Русский',
                            selected: profile.interfaceLocale == 'ru',
                            onTap: () => onLocaleChanged('ru'),
                          ),
                          _ChoiceChip(
                            label: 'English',
                            selected: profile.interfaceLocale == 'en',
                            onTap: () => onLocaleChanged('en'),
                          ),
                        ],
                      ),
                      if (isSaving) ...[
                        const SizedBox(height: 14),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (aiState.status == AiSettingsStatus.loading &&
                    aiState.data == null)
                  const _ProfileSectionCard(
                    title: 'AI assistant',
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                  )
                else if (aiState.data != null)
                  AiSettingsSection(
                    providers: aiState.data!.providers,
                    configs: aiState.data!.configs,
                    activeConnectionMode: profile.aiConnectionMode,
                    serverRegionLabel: profile.aiServerRegionLabel,
                    isSubmitting: aiState.isSubmitting,
                    onAdd: onAddAiConfig,
                    onEdit: onEditAiConfig,
                    onDelete: onDeleteAiConfig,
                    onTest: onTestAiConfig,
                  ),
                const SizedBox(height: AppSpacing.lg),
                _ProfileSectionCard(
                  title: context.l10n.profileContentSectionTitle,
                  subtitle: context.l10n.profileContentSectionSubtitle,
                  child: Column(
                    children: [
                      if (profile.isAdult)
                        SwitchListTile.adaptive(
                          value: profile.showSensitiveGenres,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            context.l10n.profileSensitiveContentTitle,
                          ),
                          subtitle: Text(
                            context.l10n.profileSensitiveContentSubtitle,
                          ),
                          onChanged: onSensitiveChanged,
                        ),
                      const SizedBox(height: 8),
                      _SettingDropdownTile(
                        title: context.l10n.profileRecommendationAlgorithmTitle,
                        subtitle:
                        context.l10n.profileRecommendationAlgorithmSubtitle,
                        value: recommendationAlgorithm,
                        items: [
                          DropdownMenuItem(
                            value: 'auto',
                            child: Text(
                              context.l10n.profileRecommendationAlgorithmAuto,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'popular_v1',
                            child: Text(
                              context
                                  .l10n.profileRecommendationAlgorithmPopular,
                            ),
                          ),
                          const DropdownMenuItem(
                            value: 'ai_picks_v1',
                            child: Text('AI подборка'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            onRecommendationChanged(value);
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      _NavigationTile(
                        title: context.l10n.profileHiddenTitle,
                        subtitle: context.l10n.profileHiddenSubtitle,
                        count: profile.hiddenCount,
                        onTap: onOpenHidden,
                      ),
                      _NavigationTile(
                        title: context.l10n.profileExcludedTitle,
                        subtitle: context.l10n.profileExcludedSubtitle,
                        count: profile.excludedCount,
                        onTap: onOpenExcluded,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _ProfileSectionCard(
                  title: context.l10n.profileActivitySectionTitle,
                  subtitle: context.l10n.profileActivitySectionSubtitle,
                  child: Column(
                    children: [
                      _NavigationTile(
                        title: context.l10n.profileHistoryTitle,
                        subtitle: context.l10n.profileHistorySubtitle,
                        count: profile.historyCount,
                        onTap: onOpenHistory,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _StatChip(
                            label: context.l10n.favoriteListTitle,
                            value: profile.favoritesCount,
                          ),
                          _StatChip(
                            label: context.l10n.librarySectionRatings,
                            value: profile.ratedCount,
                          ),
                          _StatChip(
                            label: context.l10n.librarySectionUserLists,
                            value: profile.listsCount,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileAppBar extends StatelessWidget {
  const _ProfileAppBar();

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
      title: Text(context.l10n.profileTab),
    );
  }
}

class _ProfileSummaryCard extends StatelessWidget {
  const _ProfileSummaryCard({
    required this.profile,
    required this.isUpdatingAvatar,
    required this.onAvatarTap,
  });

  final ProfileVm profile;
  final bool isUpdatingAvatar;
  final VoidCallback onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;

    final initials = (profile.nickname?.trim().isNotEmpty ?? false)
        ? profile.nickname!.trim().characters.first.toUpperCase()
        : '?';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.section(brightness),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Row(
          children: [
            Material(
              color: Colors.transparent,
              child: InkResponse(
                onTap: isUpdatingAvatar ? null : onAvatarTap,
                customBorder: const CircleBorder(),
                radius: 42,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundImage: profile.avatarUrl != null
                          ? NetworkImage(profile.avatarUrl!)
                          : null,
                      child: profile.avatarUrl == null ? Text(initials) : null,
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Material(
                        color: theme.colorScheme.primary,
                        shape: const CircleBorder(),
                        child: InkResponse(
                          onTap: isUpdatingAvatar ? null : onAvatarTap,
                          radius: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: isUpdatingAvatar
                                ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                                : Icon(
                              Icons.camera_alt_rounded,
                              size: 16,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.nickname ?? context.l10n.profileAnonymousTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile.email ?? '—',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (profile.countryCode != null)
                        _MiniBadge(label: profile.countryCode!),
                      if (profile.age != null)
                        _MiniBadge(
                          label: context.l10n.profileAgeValue(profile.age!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileSectionCard extends StatelessWidget {
  const _ProfileSectionCard({
    required this.title,
    required this.child,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.section(brightness),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: theme.textTheme.bodyMedium),
            ],
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _NavigationTile extends StatelessWidget {
  const _NavigationTile({
    required this.title,
    required this.subtitle,
    required this.count,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$count'),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
      onTap: onTap,
    );
  }
}

class _SettingDropdownTile extends StatelessWidget {
  const _SettingDropdownTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final String value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final safeValue = items.any((item) => item.value == value)
        ? value
        : (items.isNotEmpty ? items.first.value : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 4),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: safeValue,
          items: items,
          onChanged: onChanged,
          decoration: const InputDecoration(),
        ),
      ],
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
  });

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text('$label · $value'),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      label: Text(label),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 104,
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.72),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.visible,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}