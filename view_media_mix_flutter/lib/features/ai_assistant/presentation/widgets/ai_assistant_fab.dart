import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../../core/client/serverpod_client_factory.dart';
import '../../../../core/design_system/tokens/app_colors.dart';
import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_shadows.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/errors/app_exception_mapper.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../../core/settings/app_settings_cubit.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../home/domain/home_models.dart';
import '../../../library/bloc/library_overview_cubit.dart';
import '../../../media_detail/presentation/widgets/media_detail_page.dart';

class AiAssistantFab extends StatelessWidget {
  const AiAssistantFab({super.key});

  static const _heroTag = 'ai-assistant-fab-hero';

  LibraryOverviewCubit? _tryReadLibraryOverviewCubit(BuildContext context) {
    try {
      return context.read<LibraryOverviewCubit>();
    } catch (_) {
      return null;
    }
  }

  List<_AiSourceOption> _readInitialSources(BuildContext context) {
    try {
      final overview = context.read<LibraryOverviewCubit>().state.overview;
      if (overview == null) return const [];

      final l10n = context.l10n;
      final sources = <_AiSourceOption>[];

      for (final bucket in overview.userLists) {
        final isFavorites = bucket.code == 'favorites';
        final backendCode = isFavorites ? 'favorites' : 'list:${bucket.id}';

        sources.add(
          _AiSourceOption(
            id: backendCode,
            title: bucket.title,
            subtitle: bucket.count == 0
                ? l10n.aiAssistantEmptyListSubtitle
                : l10n.aiAssistantMediaCountSubtitle(bucket.count),
            count: bucket.count,
            kind: _AiSourceKind.userList,
            backendId: bucket.id,
            backendCode: backendCode,
          ),
        );
      }

      final ratedCount = overview.ratings.fold<int>(
        0,
            (sum, bucket) => sum + bucket.count,
      );

      sources.add(
        _AiSourceOption(
          id: 'rated',
          title: l10n.aiAssistantRatedSourceTitle,
          subtitle: ratedCount == 0
              ? l10n.aiAssistantNoRatingsSubtitle
              : l10n.aiAssistantRatedSourceSubtitle(ratedCount),
          count: ratedCount,
          kind: _AiSourceKind.rated,
          backendId: 'rated',
          backendCode: 'rated',
        ),
      );

      return sources;
    } catch (_) {
      return const [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final libraryOverviewCubit = _tryReadLibraryOverviewCubit(context);

    return Hero(
      tag: _heroTag,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            HapticFeedback.selectionClick();

            Navigator.of(context).push(
              _AiAssistantChatPage.route(
                heroTag: _heroTag,
                initialSources: _readInitialSources(context),
                libraryOverviewCubit: libraryOverviewCubit,
              ),
            );
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.brand,
                  AppColors.accent,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brand.withOpacity(
                    theme.brightness == Brightness.dark ? 0.28 : 0.22,
                  ),
                  blurRadius: 24,
                  spreadRadius: 2,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              Icons.auto_awesome_rounded,
              color: Colors.black.withOpacity(0.86),
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}

class _AiAssistantChatPage extends StatefulWidget {
  const _AiAssistantChatPage._({
    required this.heroTag,
    required this.initialSources,
    required this.libraryOverviewCubit,
  });

  final Object heroTag;
  final List<_AiSourceOption> initialSources;
  final LibraryOverviewCubit? libraryOverviewCubit;

  static Route<void> route({
    required Object heroTag,
    required List<_AiSourceOption> initialSources,
    required LibraryOverviewCubit? libraryOverviewCubit,
  }) {
    return PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 520),
      reverseTransitionDuration: const Duration(milliseconds: 360),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _AiAssistantChatPage._(
          heroTag: heroTag,
          initialSources: initialSources,
          libraryOverviewCubit: libraryOverviewCubit,
        );
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        final slide = Tween<Offset>(
          begin: const Offset(0.04, 0.05),
          end: Offset.zero,
        ).animate(curved);

        final scale = Tween<double>(
          begin: 0.94,
          end: 1,
        ).animate(curved);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: slide,
            child: ScaleTransition(
              scale: scale,
              alignment: Alignment.bottomRight,
              child: child,
            ),
          ),
        );
      },
    );
  }

  @override
  State<_AiAssistantChatPage> createState() => _AiAssistantChatPageState();
}

class _AiAssistantChatPageState extends State<_AiAssistantChatPage> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  late List<_AiSourceOption> _sources;
  late Set<String> _selectedSourceIds;

  List<_AiProviderOption> _providers = [
    _AiProviderOption.notConfigured(),
  ];

  String _selectedProviderId = 'not_configured';

  _AiSearchMode _searchMode = _AiSearchMode.library;

  final List<_AiChatMessage> _messages = [];

  bool _welcomeMessageAdded = false;
  bool _isSending = false;
  bool _isLoadingProviders = true;
  bool _isLoadingSources = true;
  int _textLength = 0;

  _AiAssistantCopy get _copy => _AiAssistantCopy.of(context);

  String get _localeCode =>
      context.read<AppSettingsCubit>().state.locale.languageCode;

  _AiProviderOption get _selectedProvider {
    return _providers.firstWhere(
          (provider) => provider.id == _selectedProviderId,
      orElse: () => _providers.first,
    );
  }

  List<_AiSourceOption> get _selectedSources {
    return _sources
        .where((source) => _selectedSourceIds.contains(source.id))
        .toList();
  }

  bool get _canSend {
    return !_isSending && _textController.text.trim().isNotEmpty;
  }

  @override
  void initState() {
    super.initState();

    _sources = widget.initialSources;
    _selectedSourceIds = _initialSelectedSourceIds(_sources);

    _textController.addListener(() {
      if (!mounted) return;

      setState(() {
        _textLength = _textController.text.length;
      });
    });

    unawaited(_loadProviders());
    unawaited(_loadBootstrapSources());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_welcomeMessageAdded) return;

    _welcomeMessageAdded = true;
    _messages.add(
      _AiChatMessage.assistant(
        text: _copy.welcomeMessage,
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Set<String> _initialSelectedSourceIds(List<_AiSourceOption> sources) {
    final nonEmptySources = sources.where((e) => e.count > 0).toList();

    final selected = {
      for (final source in nonEmptySources.take(2)) source.id,
    };

    if (selected.isEmpty && sources.isNotEmpty) {
      selected.add(sources.first.id);
    }

    return selected;
  }

  Future<void> _loadBootstrapSources() async {
    setState(() {
      _isLoadingSources = true;
    });

    try {
      final factory = context.read<ServerpodClientFactory>();
      final localeCode = _localeCode;
      final copy = _copy;

      final bootstrap = await factory.client.aiAssistant.getBootstrap(
        locale: localeCode,
      );

      if (!mounted) return;

      final mapped = bootstrap.sources
          .map((source) => _mapBootstrapSource(source, copy))
          .toList();

      final nextSourceIds = mapped.map((e) => e.id).toSet();
      final retainedSelectedIds =
      _selectedSourceIds.where((id) => nextSourceIds.contains(id)).toSet();

      setState(() {
        _sources = mapped;
        _selectedSourceIds = retainedSelectedIds.isEmpty
            ? _initialSelectedSourceIds(mapped)
            : retainedSelectedIds;
        _isLoadingSources = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoadingSources = false;
      });
    }
  }

  _AiSourceOption _mapBootstrapSource(
      AiChatSourceDto source,
      _AiAssistantCopy copy,
      ) {
    final code = source.code.trim();
    final isRated = code == 'rated';

    final subtitle = source.count == 0
        ? copy.emptySourceSubtitle
        : isRated
        ? copy.ratedSourceSubtitle(source.count)
        : copy.mediaCountSubtitle(source.count);

    return _AiSourceOption(
      id: code,
      title: source.title,
      subtitle: subtitle,
      count: source.count,
      kind: isRated ? _AiSourceKind.rated : _AiSourceKind.userList,
      backendId: source.id,
      backendCode: code,
    );
  }

  Future<void> _loadProviders() async {
    setState(() {
      _isLoadingProviders = true;
    });

    try {
      final factory = context.read<ServerpodClientFactory>();
      final settings = await factory.client.aiSettings.getSettings();

      if (!mounted) return;

      final providers = _buildProviderOptions(settings);

      setState(() {
        _providers = providers;
        _selectedProviderId = providers
            .firstWhere(
              (e) => e.isDefault && e.isEnabled,
          orElse: () => providers.firstWhere(
                (e) => e.isEnabled,
            orElse: () => providers.first,
          ),
        )
            .id;
        _isLoadingProviders = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _providers = [
          _AiProviderOption.notConfigured(),
        ];
        _selectedProviderId = 'not_configured';
        _isLoadingProviders = false;
      });
    }
  }

  List<_AiProviderOption> _buildProviderOptions(
      AiProviderSettingsBundle settings,
      ) {
    final providerByCode = {
      for (final provider in settings.providers) provider.code: provider,
    };

    final configs = [...settings.configs]
      ..sort((a, b) {
        final defaultCompare =
        (b.isDefault ? 1 : 0).compareTo(a.isDefault ? 1 : 0);
        if (defaultCompare != 0) return defaultCompare;

        final enabledCompare =
        (b.isEnabled ? 1 : 0).compareTo(a.isEnabled ? 1 : 0);
        if (enabledCompare != 0) return enabledCompare;

        return b.updatedAt.compareTo(a.updatedAt);
      });

    final result = <_AiProviderOption>[];

    for (final config in configs) {
      final descriptor = providerByCode[config.providerCode];

      result.add(
        _AiProviderOption(
          id: config.id,
          title: descriptor?.title ?? config.providerCode,
          providerCode: config.providerCode,
          modelCode: config.modelCode,
          isEnabled: config.isEnabled,
          isDefault: config.isDefault,
          isPlaceholder: false,
          connectionMode: descriptor?.connectionMode ?? 'server_proxy',
          serverRegionLabel: descriptor?.serverRegionLabel,
        ),
      );
    }

    if (result.isEmpty) {
      return [
        _AiProviderOption.notConfigured(),
      ];
    }

    return result;
  }

  Future<void> _openProviderPicker() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ProviderPickerSheet(
        providers: _providers,
        selectedProviderId: _selectedProviderId,
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      _selectedProviderId = result;
    });
  }

  Future<void> _openSourcePicker() async {
    final result = await showModalBottomSheet<Set<String>>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SourcePickerSheet(
        sources: _sources,
        selectedIds: _selectedSourceIds,
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      _selectedSourceIds = result;
    });
  }

  void _applySuggestion(String text) {
    _textController.text = text;
    _textController.selection = TextSelection.collapsed(
      offset: _textController.text.length,
    );
  }

  Future<_AiBackendChatResult> _requestRecommendations(
      String message,
      ) async {
    final factory = context.read<ServerpodClientFactory>();
    final localeCode = _localeCode;
    final defaultReason = _searchMode == _AiSearchMode.catalog
        ? _copy.defaultCatalogRecommendationReason
        : _copy.defaultRecommendationReason;

    final sourceCodes = _searchMode == _AiSearchMode.library
        ? _selectedSources
        .map((source) => source.backendCode.trim())
        .where((code) => code.isNotEmpty)
        .toSet()
        .toList()
        : const <String>[];

    final response = await factory.client.aiAssistant.chat(
      AiChatRequest(
        message: message,
        sourceCodes: sourceCodes,
        providerConfigId: _selectedProvider.id,
        searchMode: _searchMode.backendCode,
        limit: 15,
      ),
      locale: localeCode,
    );

    final recommendations = response.items.map((item) {
      final media = item.media;

      return _AiRecommendedMedia(
        card: MediaCardVm(
          id: media.id,
          mediaTypeCode: media.mediaTypeCode,
          title: media.title,
          imageUrl: media.imageUrl,
          trailerUrl: media.trailerUrl,
          rating: media.rating,
          genres: media.genres,
          isFavorite: media.isFavorite,
        ),
        reason: item.reason?.trim().isNotEmpty == true
            ? item.reason!.trim()
            : defaultReason,
      );
    }).toList();

    return _AiBackendChatResult(
      answerText: response.answerText,
      recommendations: recommendations,
    );
  }

  Future<void> _send() async {
    final text = _textController.text.trim();
    if (text.isEmpty || _isSending) return;

    if (_searchMode == _AiSearchMode.library && _selectedSourceIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_copy.chooseSourcesFirst)),
      );
      return;
    }

    if (_selectedProvider.isPlaceholder) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_copy.noProviderSnackbar)),
      );
      return;
    }

    if (!_selectedProvider.isEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_copy.providerDisabled)),
      );
      return;
    }

    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();

    final suggestedListName = _suggestListName(text);

    final userMessage = _AiChatMessage.user(text: text);
    final loadingMessage = _AiChatMessage.assistant(
      text: _copy.aiThinking(_selectedProvider.displayTitle(_copy)),
      isLoading: true,
    );

    setState(() {
      _messages.add(userMessage);
      _messages.add(loadingMessage);
      _isSending = true;
      _textController.clear();
    });

    _scrollToBottom();

    try {
      final result = await _requestRecommendations(text);

      if (!mounted) return;

      setState(() {
        _messages.removeWhere((message) => message.id == loadingMessage.id);
        _messages.add(
          _AiChatMessage.assistant(
            text: result.answerText,
            recommendations: result.recommendations,
            suggestedListName: suggestedListName,
          ),
        );
        _isSending = false;
      });

      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _messages.removeWhere((message) => message.id == loadingMessage.id);
        _isSending = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppExceptionMapper.map(context, e))),
      );
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 280,
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    });
  }

  String _suggestListName(String prompt) {
    final lower = prompt.toLowerCase();

    if (lower.contains('аниме') || lower.contains('anime')) {
      return _copy.aiAnimeListName;
    }

    if (lower.contains('фильм') || lower.contains('movie')) {
      return _copy.aiMovieListName;
    }

    return _copy.aiDefaultListName;
  }

  Future<void> _saveRecommendationList(_AiChatMessage message) async {
    final recommendations = message.recommendations;
    if (recommendations.isEmpty) return;

    final name = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SaveAiListSheet(
        initialName: message.suggestedListName ?? _copy.aiDefaultListName,
        items: recommendations,
      ),
    );

    if (!mounted || name == null) return;

    final factory = context.read<ServerpodClientFactory>();
    final libraryOverviewCubit = widget.libraryOverviewCubit;
    final localeCode = _localeCode;
    final successMessage = _copy.savedRealList(name);

    try {
      await factory.client.aiAssistant.saveResultAsList(
        SaveAiChatResultRequest(
          title: name,
          mediaIds: recommendations.map((e) => e.card.id).toList(),
        ),
      );

      if (!mounted) return;

      if (libraryOverviewCubit != null) {
        unawaited(
          libraryOverviewCubit.load(localeCode: localeCode),
        );
      }

      HapticFeedback.selectionClick();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(successMessage),
        ),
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
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: theme.colorScheme.surface,
      body: Stack(
        children: [
          const _AssistantBackground(),
          SafeArea(
            child: Column(
              children: [
                _AssistantHeader(
                  heroTag: widget.heroTag,
                  isLoadingProviders: _isLoadingProviders,
                  selectedProvider: _selectedProvider,
                  onBack: () => Navigator.of(context).maybePop(),
                  onProviderTap: _openProviderPicker,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    0,
                    AppSpacing.pageHorizontal,
                    AppSpacing.md,
                  ),
                  child: _SearchModeSelectorTile(
                    selectedMode: _searchMode,
                    onChanged: (mode) {
                      setState(() {
                        _searchMode = mode;
                      });
                    },
                  ),
                ),
                if (_searchMode == _AiSearchMode.library)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      0,
                      AppSpacing.pageHorizontal,
                      AppSpacing.md,
                    ),
                    child: _SourceSelectorTile(
                      selectedSources: _selectedSources,
                      allSourcesCount: _sources.length,
                      isLoading: _isLoadingSources,
                      onTap: _openSourcePicker,
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      0,
                      AppSpacing.pageHorizontal,
                      AppSpacing.md,
                    ),
                    child: const _CatalogModeInfoTile(),
                  ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      AppSpacing.md,
                      AppSpacing.pageHorizontal,
                      AppSpacing.lg,
                    ),
                    itemCount: _messages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _PromptSuggestions(
                          onSelected: _applySuggestion,
                        );
                      }

                      final message = _messages[index - 1];

                      return _ChatBubble(
                        message: message,
                        onSaveAsList: () => _saveRecommendationList(message),
                      );
                    },
                  ),
                ),
                _Composer(
                  controller: _textController,
                  textLength: _textLength,
                  canSend: _canSend,
                  isSending: _isSending,
                  onSend: _send,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AssistantHeader extends StatelessWidget {
  const _AssistantHeader({
    required this.heroTag,
    required this.isLoadingProviders,
    required this.selectedProvider,
    required this.onBack,
    required this.onProviderTap,
  });

  final Object heroTag;
  final bool isLoadingProviders;
  final _AiProviderOption selectedProvider;
  final VoidCallback onBack;
  final VoidCallback onProviderTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        AppSpacing.md,
        AppSpacing.pageHorizontal,
        AppSpacing.md,
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 6),
              Hero(
                tag: heroTag,
                child: const _AssistantOrb(size: 48),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      copy.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      copy.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.62),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _ProviderSelectorTile(
            isLoading: isLoadingProviders,
            provider: selectedProvider,
            onTap: onProviderTap,
          ),
        ],
      ),
    );
  }
}

class _ProviderSelectorTile extends StatelessWidget {
  const _ProviderSelectorTile({
    required this.isLoading,
    required this.provider,
    required this.onTap,
  });

  final bool isLoading;
  final _AiProviderOption provider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: isLoading ? null : onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.14),
            ),
            boxShadow: AppShadows.section(theme.brightness),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.brand.withOpacity(0.14),
                ),
                child: Icon(
                  Icons.smart_toy_outlined,
                  color: theme.colorScheme.onSurface,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: isLoading
                    ? Text(copy.loadingProviders)
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider.displayTitle(copy),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      provider.displayModel(copy),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface
                            .withOpacity(0.62),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _MiniStatusChip(
                label: provider.isPlaceholder
                    ? copy.disabled
                    : copy.connectionMode(provider.connectionMode),
                emphasized: !provider.isPlaceholder && provider.isEnabled,
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchModeSelectorTile extends StatelessWidget {
  const _SearchModeSelectorTile({
    required this.selectedMode,
    required this.onChanged,
  });

  final _AiSearchMode selectedMode;
  final ValueChanged<_AiSearchMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: theme.colorScheme.outline.withOpacity(0.14),
          ),
          boxShadow: AppShadows.section(theme.brightness),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.travel_explore_rounded,
                  color: theme.colorScheme.onSurface.withOpacity(0.76),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    copy.searchModeTitle,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SearchModeButton(
                    selected: selectedMode == _AiSearchMode.library,
                    title: copy.searchModeLibraryTitle,
                    subtitle: copy.searchModeLibrarySubtitle,
                    icon: Icons.library_books_outlined,
                    onTap: () => onChanged(_AiSearchMode.library),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SearchModeButton(
                    selected: selectedMode == _AiSearchMode.catalog,
                    title: copy.searchModeCatalogTitle,
                    subtitle: copy.searchModeCatalogSubtitle,
                    icon: Icons.public_rounded,
                    onTap: () => onChanged(_AiSearchMode.catalog),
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

class _SearchModeButton extends StatelessWidget {
  const _SearchModeButton({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: selected
          ? AppColors.accent.withOpacity(
        theme.brightness == Brightness.dark ? 0.18 : 0.24,
      )
          : theme.colorScheme.surfaceContainerHighest.withOpacity(0.34),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 20,
                color: selected
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.onSurface.withOpacity(0.62),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.62),
                  height: 1.18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceSelectorTile extends StatelessWidget {
  const _SourceSelectorTile({
    required this.selectedSources,
    required this.allSourcesCount,
    required this.isLoading,
    required this.onTap,
  });

  final List<_AiSourceOption> selectedSources;
  final int allSourcesCount;
  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    final summary = isLoading
        ? copy.loadingSources
        : selectedSources.isEmpty
        ? copy.noSourcesSelected
        : selectedSources.length <= 2
        ? selectedSources.map((e) => e.title).join(' · ')
        : '${selectedSources.take(2).map((e) => e.title).join(' · ')} +${selectedSources.length - 2}';

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.14),
            ),
            boxShadow: AppShadows.section(theme.brightness),
          ),
          child: Row(
            children: [
              Icon(
                Icons.library_books_outlined,
                color: theme.colorScheme.onSurface.withOpacity(0.76),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      copy.sourcesTitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.62),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _MiniStatusChip(
                label: selectedSources.isEmpty
                    ? '$allSourcesCount'
                    : '${selectedSources.length}/$allSourcesCount',
                emphasized: selectedSources.isNotEmpty,
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _CatalogModeInfoTile extends StatelessWidget {
  const _CatalogModeInfoTile();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.14),
        ),
        boxShadow: AppShadows.section(theme.brightness),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: theme.colorScheme.onSurface.withOpacity(0.76),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              copy.catalogModeInfo,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.68),
                height: 1.28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromptSuggestions extends StatelessWidget {
  const _PromptSuggestions({
    required this.onSelected,
  });

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final copy = _AiAssistantCopy.of(context);

    final items = [
      copy.suggestionAnime,
      copy.suggestionMovie,
      copy.suggestionEvening,
      copy.suggestionCatalog,
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final item in items)
            ActionChip(
              label: Text(item),
              avatar: const Icon(Icons.auto_awesome_rounded, size: 16),
              onPressed: () => onSelected(item),
            ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.message,
    required this.onSaveAsList,
  });

  final _AiChatMessage message;
  final VoidCallback onSaveAsList;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    final isUser = message.role == _AiMessageRole.user;

    final bubbleColor = isUser
        ? AppColors.brand.withOpacity(
      theme.brightness == Brightness.dark ? 0.22 : 0.26,
    )
        : theme.colorScheme.surface;

    final borderColor = isUser
        ? AppColors.brand.withOpacity(0.28)
        : theme.colorScheme.outline.withOpacity(0.14);

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.86,
        ),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 12 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(AppRadius.lg),
                topRight: const Radius.circular(AppRadius.lg),
                bottomLeft: Radius.circular(
                  isUser ? AppRadius.lg : AppRadius.sm,
                ),
                bottomRight: Radius.circular(
                  isUser ? AppRadius.sm : AppRadius.lg,
                ),
              ),
              border: Border.all(color: borderColor),
              boxShadow: isUser ? null : AppShadows.section(theme.brightness),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (message.isLoading)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: 10),
                      Flexible(child: Text(message.text)),
                    ],
                  )
                else
                  Text(
                    message.text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.38,
                      fontWeight: isUser ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                if (message.recommendations.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Column(
                    children: [
                      for (final item in message.recommendations)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _RecommendationCard(item: item),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onSaveAsList,
                      icon: const Icon(Icons.playlist_add_check_rounded),
                      label: Text(copy.saveAsAiList),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.black.withOpacity(0.86),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatefulWidget {
  const _RecommendationCard({
    required this.item,
  });

  final _AiRecommendedMedia item;

  @override
  State<_RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<_RecommendationCard> {
  late final Object _heroTag;

  @override
  void initState() {
    super.initState();
    _heroTag = Object();
  }

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MediaDetailPage.route(
        preview: widget.item.card,
        heroTag: _heroTag,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = widget.item.card;
    final stars = card.rating.round().clamp(0, 5);

    final surfaceColor = theme.brightness == Brightness.dark
        ? AppColors.darkCard
        : AppColors.lightCard;

    final borderColor = theme.brightness == Brightness.dark
        ? AppColors.brand.withOpacity(0.16)
        : Colors.black.withOpacity(0.07);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        splashColor: AppColors.brand.withOpacity(0.08),
        highlightColor: AppColors.brand.withOpacity(0.04),
        onTap: () => _openDetail(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: borderColor),
            boxShadow: AppShadows.card(
              theme.brightness,
              highlighted: false,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 4,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.brand,
                          AppColors.accent,
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Hero(
                        tag: _heroTag,
                        child: _PosterPreview(
                          title: card.title,
                          mediaTypeCode: card.mediaTypeCode,
                          imageUrl: card.imageUrl,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      card.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                      theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Icon(
                                    Icons.open_in_new_rounded,
                                    size: 16,
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.42),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  for (var i = 0; i < 5; i++)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 1),
                                      child: Icon(
                                        Icons.star_rounded,
                                        size: 14,
                                        color: i < stars
                                            ? AppColors.accent
                                            : AppColors.starInactive,
                                      ),
                                    ),
                                  const SizedBox(width: 6),
                                  Text(
                                    card.rating.toStringAsFixed(1),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: theme.colorScheme.onSurface
                                          .withOpacity(0.78),
                                    ),
                                  ),
                                ],
                              ),
                              if (card.genres.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  card.genres.join(' · '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.58),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 9),
                              Text(
                                widget.item.reason,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  height: 1.32,
                                  color: theme.colorScheme.onSurface
                                      .withOpacity(0.74),
                                ),
                              ),
                            ],
                          ),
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
    );
  }
}

class _PosterPreview extends StatelessWidget {
  const _PosterPreview({
    required this.title,
    required this.mediaTypeCode,
    required this.imageUrl,
  });

  final String title;
  final String mediaTypeCode;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final colors = switch (mediaTypeCode) {
      'anime' => const [AppColors.accent, Color(0xFFFF6B8A)],
      'movie' => const [AppColors.brand, Color(0xFF5C7CFA)],
      'series' => const [Color(0xFF9775FA), AppColors.brand],
      _ => const [AppColors.brand, AppColors.accent],
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: SizedBox(
        width: 72,
        height: 104,
        child: imageUrl.trim().isNotEmpty
            ? Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _PosterPlaceholder(
            title: title,
            colors: colors,
          ),
        )
            : _PosterPlaceholder(
          title: title,
          colors: colors,
        ),
      ),
    );
  }
}

class _PosterPlaceholder extends StatelessWidget {
  const _PosterPlaceholder({
    required this.title,
    required this.colors,
  });

  final String title;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    final shortTitle = title.trim().isEmpty
        ? '?'
        : title.trim().split(RegExp(r'\s+')).take(2).join('\n');

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            shortTitle,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.black.withOpacity(0.82),
              fontWeight: FontWeight.w900,
              height: 1.05,
            ),
          ),
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.textLength,
    required this.canSend,
    required this.isSending,
    required this.onSend,
  });

  final TextEditingController controller;
  final int textLength;
  final bool canSend;
  final bool isSending;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageHorizontal,
          AppSpacing.md,
          AppSpacing.pageHorizontal,
          AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.outline.withOpacity(0.12),
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLength: 150,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) {
                  if (canSend) onSend();
                },
                decoration: InputDecoration(
                  hintText: copy.inputHint,
                  counterText: '',
                  suffixText: '$textLength/150',
                  suffixStyle: theme.textTheme.bodySmall?.copyWith(
                    color: textLength > 130
                        ? AppColors.accent
                        : theme.colorScheme.onSurface.withOpacity(0.44),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            AnimatedScale(
              scale: canSend ? 1 : 0.94,
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOutCubic,
              child: SizedBox(
                width: 52,
                height: 52,
                child: FilledButton(
                  onPressed: canSend ? onSend : null,
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: AppColors.brand,
                    foregroundColor: Colors.black.withOpacity(0.86),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                  ),
                  child: isSending
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.arrow_upward_rounded),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProviderPickerSheet extends StatelessWidget {
  const _ProviderPickerSheet({
    required this.providers,
    required this.selectedProviderId,
  });

  final List<_AiProviderOption> providers;
  final String selectedProviderId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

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
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const _SheetHandle(),
              const SizedBox(height: 16),
              Text(
                copy.providerSheetTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                copy.providerSheetSubtitle,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: providers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final provider = providers[index];
                    final selected = provider.id == selectedProviderId;
                    final enabled =
                        provider.isEnabled && !provider.isPlaceholder;

                    return _ProviderPickerTile(
                      provider: provider,
                      selected: selected,
                      enabled: enabled,
                      onTap: enabled
                          ? () => Navigator.of(context).pop(provider.id)
                          : null,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderPickerTile extends StatelessWidget {
  const _ProviderPickerTile({
    required this.provider,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final _AiProviderOption provider;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Material(
      color: selected
          ? AppColors.accent.withOpacity(
        theme.brightness == Brightness.dark ? 0.20 : 0.26,
      )
          : theme.colorScheme.surfaceContainerHighest.withOpacity(0.36),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected
                    ? AppColors.accent
                    : theme.colorScheme.onSurface.withOpacity(0.56),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Opacity(
                  opacity: enabled || selected ? 1 : 0.48,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.displayTitle(copy),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        provider.displayModel(copy),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _MiniStatusChip(
                            label: provider.isPlaceholder
                                ? copy.disabled
                                : copy.connectionMode(provider.connectionMode),
                            emphasized:
                            !provider.isPlaceholder && provider.isEnabled,
                          ),
                          if (provider.isDefault)
                            _MiniStatusChip(
                              label: copy.defaultProvider,
                              emphasized: true,
                            ),
                          if (!provider.isEnabled && !provider.isPlaceholder)
                            _MiniStatusChip(
                              label: copy.disabled,
                              emphasized: false,
                            ),
                          if (provider.serverRegionLabel != null)
                            _MiniStatusChip(
                              label:
                              '${copy.serverRegion}: ${provider.serverRegionLabel}',
                              emphasized: false,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourcePickerSheet extends StatefulWidget {
  const _SourcePickerSheet({
    required this.sources,
    required this.selectedIds,
  });

  final List<_AiSourceOption> sources;
  final Set<String> selectedIds;

  @override
  State<_SourcePickerSheet> createState() => _SourcePickerSheetState();
}

class _SourcePickerSheetState extends State<_SourcePickerSheet> {
  late Set<String> _selectedIds;
  final _searchController = TextEditingController();

  String _query = '';

  List<_AiSourceOption> get _filteredSources {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return widget.sources;

    return widget.sources.where((source) {
      return source.title.toLowerCase().contains(query) ||
          source.subtitle.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void initState() {
    super.initState();

    _selectedIds = {...widget.selectedIds};

    _searchController.addListener(() {
      if (!mounted) return;

      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggle(_AiSourceOption source) {
    if (source.count == 0) return;

    setState(() {
      if (_selectedIds.contains(source.id)) {
        _selectedIds.remove(source.id);
      } else {
        _selectedIds.add(source.id);
      }
    });
  }

  void _selectRecommended() {
    final next = widget.sources
        .where((source) => source.count > 0)
        .take(3)
        .map((source) => source.id)
        .toSet();

    setState(() {
      _selectedIds = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    final filtered = _filteredSources;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        top: false,
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.only(
            left: AppSpacing.xl,
            right: AppSpacing.xl,
            top: AppSpacing.md,
            bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const _SheetHandle(),
              const SizedBox(height: 16),
              Text(
                copy.sourcesSheetTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                copy.sourcesSheetSubtitle,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: copy.sourcesSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _MiniStatusChip(
                    label: copy.selectedCount(_selectedIds.length),
                    emphasized: _selectedIds.isNotEmpty,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _selectRecommended,
                    child: Text(copy.recommendedSources),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedIds.clear();
                      });
                    },
                    child: Text(copy.clear),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.48,
                ),
                child: filtered.isEmpty
                    ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 42),
                  child: Text(copy.sourcesNotFound),
                )
                    : ListView.separated(
                  shrinkWrap: true,
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final source = filtered[index];
                    final selected = _selectedIds.contains(source.id);
                    final enabled = source.count > 0;

                    return _SourcePickerTile(
                      source: source,
                      selected: selected,
                      enabled: enabled,
                      onTap: () => _toggle(source),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop(widget.selectedIds);
                      },
                      child: Text(copy.cancel),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(_selectedIds),
                      child: Text(copy.apply),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourcePickerTile extends StatelessWidget {
  const _SourcePickerTile({
    required this.source,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final _AiSourceOption source;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final icon = switch (source.kind) {
      _AiSourceKind.userList => Icons.list_alt_rounded,
      _AiSourceKind.rated => Icons.star_rounded,
    };

    return Material(
      color: selected
          ? AppColors.accent.withOpacity(
        theme.brightness == Brightness.dark ? 0.20 : 0.28,
      )
          : theme.colorScheme.surfaceContainerHighest.withOpacity(0.34),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: enabled ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Checkbox(
                value: selected,
                onChanged: enabled ? (_) => onTap() : null,
                activeColor: AppColors.accent,
                checkColor: Colors.black,
              ),
              const SizedBox(width: 4),
              Icon(
                icon,
                color: enabled
                    ? theme.colorScheme.onSurface.withOpacity(0.74)
                    : theme.colorScheme.onSurface.withOpacity(0.32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Opacity(
                  opacity: enabled ? 1 : 0.48,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        source.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        source.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.62),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _MiniStatusChip(
                label: '${source.count}',
                emphasized: selected,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SaveAiListSheet extends StatefulWidget {
  const _SaveAiListSheet({
    required this.initialName,
    required this.items,
  });

  final String initialName;
  final List<_AiRecommendedMedia> items;

  @override
  State<_SaveAiListSheet> createState() => _SaveAiListSheetState();
}

class _SaveAiListSheetState extends State<_SaveAiListSheet> {
  late final TextEditingController _controller;

  bool get _canSave => _controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(text: widget.initialName)
      ..addListener(() {
        if (!mounted) return;
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = _AiAssistantCopy.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        top: false,
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.only(
            left: AppSpacing.xl,
            right: AppSpacing.xl,
            top: AppSpacing.md,
            bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
          ),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _SheetHandle(),
                const SizedBox(height: 16),
                Text(
                  copy.saveSheetTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  copy.saveSheetSubtitle(widget.items.length),
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  maxLength: 42,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: copy.listNameLabel,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final item in widget.items)
                        Chip(
                          label: Text(item.card.title),
                          materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _canSave ? _submit : null,
                    icon: const Icon(Icons.playlist_add_check_rounded),
                    label: Text(copy.saveList),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.black.withOpacity(0.86),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AssistantBackground extends StatelessWidget {
  const _AssistantBackground();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
        ),
        child: Stack(
          children: [
            Positioned(
              right: -80,
              top: -70,
              child: _GlowCircle(
                size: 220,
                color: AppColors.brand.withOpacity(
                  theme.brightness == Brightness.dark ? 0.16 : 0.22,
                ),
              ),
            ),
            Positioned(
              left: -90,
              bottom: 140,
              child: _GlowCircle(
                size: 240,
                color: AppColors.accent.withOpacity(
                  theme.brightness == Brightness.dark ? 0.10 : 0.16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}

class _AssistantOrb extends StatefulWidget {
  const _AssistantOrb({
    required this.size,
  });

  final double size;

  @override
  State<_AssistantOrb> createState() => _AssistantOrbState();
}

class _AssistantOrbState extends State<_AssistantOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final y = math.sin(t * math.pi * 2) * 2.5;

          return Transform.translate(
            offset: Offset(0, y),
            child: child,
          );
        },
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.brand,
                AppColors.accent,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.brand.withOpacity(0.22),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            Icons.auto_awesome_rounded,
            color: Colors.black.withOpacity(0.86),
            size: widget.size * 0.48,
          ),
        ),
      ),
    );
  }
}

class _MiniStatusChip extends StatelessWidget {
  const _MiniStatusChip({
    required this.label,
    required this.emphasized,
  });

  final String label;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: emphasized
            ? AppColors.accent.withOpacity(
          theme.brightness == Brightness.dark ? 0.18 : 0.24,
        )
            : theme.colorScheme.surfaceContainerHighest.withOpacity(0.46),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: emphasized
              ? AppColors.accent.withOpacity(0.36)
              : theme.colorScheme.outline.withOpacity(0.14),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 5,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: emphasized
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurface.withOpacity(0.70),
          ),
        ),
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 42,
      height: 5,
      decoration: BoxDecoration(
        color: theme.colorScheme.outlineVariant,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

enum _AiSearchMode {
  library('library'),
  catalog('catalog');

  const _AiSearchMode(this.backendCode);

  final String backendCode;
}

enum _AiSourceKind {
  userList,
  rated,
}

class _AiSourceOption {
  const _AiSourceOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.kind,
    required this.backendId,
    required this.backendCode,
  });

  final String id;
  final String title;
  final String subtitle;
  final int count;
  final _AiSourceKind kind;
  final String backendId;
  final String backendCode;
}

class _AiProviderOption {
  const _AiProviderOption({
    required this.id,
    required this.title,
    required this.providerCode,
    required this.modelCode,
    required this.isEnabled,
    required this.isDefault,
    required this.isPlaceholder,
    required this.connectionMode,
    required this.serverRegionLabel,
  });

  factory _AiProviderOption.notConfigured() {
    return const _AiProviderOption(
      id: 'not_configured',
      title: '',
      providerCode: '',
      modelCode: '',
      isEnabled: false,
      isDefault: false,
      isPlaceholder: true,
      connectionMode: 'server_proxy',
      serverRegionLabel: null,
    );
  }

  final String id;
  final String title;
  final String providerCode;
  final String modelCode;
  final bool isEnabled;
  final bool isDefault;
  final bool isPlaceholder;
  final String connectionMode;
  final String? serverRegionLabel;

  String displayTitle(_AiAssistantCopy copy) {
    if (isPlaceholder) return copy.noProviderTitle;
    return title;
  }

  String displayModel(_AiAssistantCopy copy) {
    if (isPlaceholder) return copy.noProviderSubtitle;
    return modelCode;
  }
}

enum _AiMessageRole {
  user,
  assistant,
}

class _AiChatMessage {
  _AiChatMessage._({
    required this.id,
    required this.role,
    required this.text,
    required this.isLoading,
    required this.recommendations,
    required this.suggestedListName,
  });

  factory _AiChatMessage.user({
    required String text,
  }) {
    return _AiChatMessage._(
      id: UniqueKey().toString(),
      role: _AiMessageRole.user,
      text: text,
      isLoading: false,
      recommendations: const [],
      suggestedListName: null,
    );
  }

  factory _AiChatMessage.assistant({
    required String text,
    bool isLoading = false,
    List<_AiRecommendedMedia> recommendations = const [],
    String? suggestedListName,
  }) {
    return _AiChatMessage._(
      id: UniqueKey().toString(),
      role: _AiMessageRole.assistant,
      text: text,
      isLoading: isLoading,
      recommendations: recommendations,
      suggestedListName: suggestedListName,
    );
  }

  final String id;
  final _AiMessageRole role;
  final String text;
  final bool isLoading;
  final List<_AiRecommendedMedia> recommendations;
  final String? suggestedListName;
}

class _AiRecommendedMedia {
  const _AiRecommendedMedia({
    required this.card,
    required this.reason,
  });

  final MediaCardVm card;
  final String reason;
}

class _AiBackendChatResult {
  const _AiBackendChatResult({
    required this.answerText,
    required this.recommendations,
  });

  final String answerText;
  final List<_AiRecommendedMedia> recommendations;
}

class _AiAssistantCopy {
  const _AiAssistantCopy(this.l10n);

  final AppLocalizations l10n;

  static _AiAssistantCopy of(BuildContext context) {
    return _AiAssistantCopy(context.l10n);
  }

  bool get _isEn => l10n.localeName.toLowerCase().startsWith('en');

  String pick({
    required String ru,
    required String en,
  }) {
    return _isEn ? en : ru;
  }

  String get title => l10n.aiAssistantTitle;

  String get subtitle => l10n.aiAssistantSubtitle;

  String get welcomeMessage => l10n.aiAssistantWelcomeMessage;

  String get loadingProviders => l10n.aiAssistantLoadingProviders;

  String get loadingSources => l10n.aiAssistantLoadingSources;

  String get defaultProvider => l10n.aiAssistantDefaultProvider;

  String get disabled => l10n.aiAssistantDisabled;

  String get serverRegion => l10n.aiAssistantServerRegion;

  String get noProviderTitle => l10n.aiAssistantNoProviderTitle;

  String get noProviderSubtitle => l10n.aiAssistantNoProviderSubtitle;

  String get noProviderSnackbar => l10n.aiAssistantNoProviderSnackbar;

  String get providerSheetTitle => l10n.aiAssistantProviderSheetTitle;

  String get providerSheetSubtitle => l10n.aiAssistantProviderSheetSubtitle;

  String get sourcesTitle => l10n.aiAssistantSourcesTitle;

  String get noSourcesSelected => l10n.aiAssistantNoSourcesSelected;

  String get sourcesSheetTitle => l10n.aiAssistantSourcesSheetTitle;

  String get sourcesSheetSubtitle => l10n.aiAssistantSourcesSheetSubtitle;

  String get sourcesSearchHint => l10n.aiAssistantSourcesSearchHint;

  String get recommendedSources => l10n.aiAssistantRecommendedSources;

  String get clear => l10n.aiAssistantClear;

  String get cancel => l10n.aiAssistantCancel;

  String get apply => l10n.aiAssistantApply;

  String get sourcesNotFound => l10n.aiAssistantSourcesNotFound;

  String get emptySourceSubtitle => l10n.aiAssistantEmptySourceSubtitle;

  String get searchModeTitle {
    return pick(
      ru: 'Где искать',
      en: 'Search mode',
    );
  }

  String get searchModeLibraryTitle {
    return pick(
      ru: 'Моя библиотека',
      en: 'My library',
    );
  }

  String get searchModeLibrarySubtitle {
    return pick(
      ru: 'По спискам и оценкам',
      en: 'Lists and ratings',
    );
  }

  String get searchModeCatalogTitle {
    return pick(
      ru: 'Каталог',
      en: 'Catalog',
    );
  }

  String get searchModeCatalogSubtitle {
    return pick(
      ru: 'По всей базе',
      en: 'Full database',
    );
  }

  String get catalogModeInfo {
    return pick(
      ru:
      'AI предложит реальные названия по запросу, а приложение попробует найти совпадения в твоём каталоге.',
      en:
      'AI will suggest real titles based on your request, and the app will try to find matches in your catalog.',
    );
  }

  String get defaultCatalogRecommendationReason {
    return pick(
      ru: 'Нашёл это в каталоге по твоему запросу.',
      en: 'I found this in the catalog based on your request.',
    );
  }

  String get suggestionCatalog {
    return pick(
      ru: 'Найди в каталоге мрачный фильм на вечер',
      en: 'Find a dark movie in the catalog for tonight',
    );
  }

  String mediaCountSubtitle(int count) {
    return l10n.aiAssistantMediaCountSubtitle(count);
  }

  String ratedSourceSubtitle(int count) {
    return l10n.aiAssistantRatedSourceSubtitle(count);
  }

  String selectedCount(int count) {
    return l10n.aiAssistantSelectedCount(count);
  }

  String connectionMode(String mode) {
    return switch (mode) {
      'server_proxy' => l10n.aiAssistantConnectionModeServerProxy,
      'direct' => l10n.aiAssistantConnectionModeDirect,
      _ => mode,
    };
  }

  String get suggestionAnime => l10n.aiAssistantSuggestionRewatch;

  String get suggestionMovie => l10n.aiAssistantSuggestionMovie;

  String get suggestionEvening => l10n.aiAssistantSuggestionEvening;

  String get inputHint => l10n.aiAssistantInputHint;

  String get chooseSourcesFirst => l10n.aiAssistantChooseSourcesFirst;

  String get providerDisabled => l10n.aiAssistantProviderDisabled;

  String aiThinking(String providerTitle) {
    return l10n.aiAssistantThinking(providerTitle);
  }

  String get defaultRecommendationReason {
    return l10n.aiAssistantDefaultRecommendationReason;
  }

  String get saveAsAiList => l10n.aiAssistantSaveAsAiList;

  String get saveSheetTitle => l10n.aiAssistantSaveSheetTitle;

  String saveSheetSubtitle(int count) {
    return l10n.aiAssistantSaveSheetSubtitle(count);
  }

  String get listNameLabel => l10n.aiAssistantListNameLabel;

  String get saveList => l10n.aiAssistantSaveList;

  String get aiAnimeListName => l10n.aiAssistantAnimeListName;

  String get aiMovieListName => l10n.aiAssistantMovieListName;

  String get aiDefaultListName => l10n.aiAssistantDefaultListName;

  String savedRealList(String name) {
    return l10n.aiAssistantSavedRealList(name);
  }
}