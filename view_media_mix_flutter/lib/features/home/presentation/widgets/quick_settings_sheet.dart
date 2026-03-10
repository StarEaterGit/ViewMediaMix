import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/design_system/tokens/app_radius.dart';
import '../../../../core/design_system/tokens/app_spacing.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../../core/settings/app_settings_cubit.dart';
import '../../../session/bloc/session_bloc.dart';
import '../../../session/bloc/session_event.dart';

class QuickSettingsSheet extends StatelessWidget {
  const QuickSettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsCubit>().state;
    final theme = Theme.of(context);
    final l10n = context.l10n;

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
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 5,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurface.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.quickSettingsTitle,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.quickSettingsSubtitle,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                Card(
                  child: Column(
                    children: [
                      RadioListTile<ThemeMode>(
                        title: Text(l10n.themeSystem),
                        value: ThemeMode.system,
                        groupValue: settings.themeMode,
                        onChanged: (value) {
                          if (value != null) {
                            context.read<AppSettingsCubit>().setThemeMode(value);
                          }
                        },
                      ),
                      RadioListTile<ThemeMode>(
                        title: Text(l10n.themeLight),
                        value: ThemeMode.light,
                        groupValue: settings.themeMode,
                        onChanged: (value) {
                          if (value != null) {
                            context.read<AppSettingsCubit>().setThemeMode(value);
                          }
                        },
                      ),
                      RadioListTile<ThemeMode>(
                        title: Text(l10n.themeDark),
                        value: ThemeMode.dark,
                        groupValue: settings.themeMode,
                        onChanged: (value) {
                          if (value != null) {
                            context.read<AppSettingsCubit>().setThemeMode(value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        title: const Text('Русский'),
                        value: 'ru',
                        groupValue: settings.locale.languageCode,
                        onChanged: (value) {
                          if (value != null) {
                            context.read<AppSettingsCubit>().setLocale(Locale(value));
                          }
                        },
                      ),
                      RadioListTile<String>(
                        title: const Text('English'),
                        value: 'en',
                        groupValue: settings.locale.languageCode,
                        onChanged: (value) {
                          if (value != null) {
                            context.read<AppSettingsCubit>().setLocale(Locale(value));
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.tonal(
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.read<SessionBloc>().add(const SessionSignedOutRequested());
                  },
                  child: Text(l10n.signOutButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}