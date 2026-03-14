import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../session/bloc/session_bloc.dart';
import '../../session/bloc/session_event.dart';
import '../bloc/profile_setup_cubit.dart';
import '../data/profile_repository_setup.dart';

class ProfileSetupPage extends StatelessWidget {
  const ProfileSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileSetupCubit(context.read<ProfileRepositorySetup>()),
      child: const _ProfileSetupView(),
    );
  }
}

class _ProfileSetupView extends StatefulWidget {
  const _ProfileSetupView();

  @override
  State<_ProfileSetupView> createState() => _ProfileSetupViewState();
}

class _ProfileSetupViewState extends State<_ProfileSetupView> {
  final _nicknameController = TextEditingController();
  Country? _country;
  DateTime? _birthDate;

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final result = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(now.year - 120),
      lastDate: DateTime(now.year - 13),
    );

    if (result != null) {
      setState(() => _birthDate = result);
    }
  }

  void _pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      onSelect: (country) {
        setState(() => _country = country);
      },
    );
  }

  Future<void> _submit() async {
    final nickname = _nicknameController.text.trim();

    if (nickname.isEmpty || _country == null || _birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.fillAllFields)),
      );
      return;
    }

    await context.read<ProfileSetupCubit>().submit(
      nickname: nickname,
      countryCode: _country!.countryCode,
      birthDate: _birthDate!,
      preferredLocale: context.read<AppSettingsCubit>().state.locale.languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: BlocConsumer<ProfileSetupCubit, ProfileSetupState>(
                listener: (context, state) {
                  if (state.status == ProfileSetupStatus.success) {
                    context.read<SessionBloc>().add(const SessionRefreshRequested());
                  }

                  if (state.status == ProfileSetupStatus.failure) {
                    final message = state.errorMessage == 'nickname_taken'
                        ? l10n.errorNicknameTaken
                        : AppExceptionMapper.map(
                      context,
                      Exception(state.errorMessage),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
                  }
                },
                builder: (context, state) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.completeProfileTitle,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(l10n.completeProfileSubtitle),
                          const SizedBox(height: 24),
                          AppTextField(
                            controller: _nicknameController,
                            label: l10n.nicknameLabel,
                            hint: l10n.nicknameHint,
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            controller: TextEditingController(
                              text: _country?.displayNameNoCountryCode ?? '',
                            ),
                            label: l10n.countryLabel,
                            readOnly: true,
                            onTap: _pickCountry,
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            controller: TextEditingController(
                              text: _birthDate == null
                                  ? ''
                                  : '${_birthDate!.day.toString().padLeft(2, '0')}.'
                                  '${_birthDate!.month.toString().padLeft(2, '0')}.'
                                  '${_birthDate!.year}',
                            ),
                            label: l10n.birthDateLabel,
                            readOnly: true,
                            onTap: _pickBirthDate,
                          ),
                          const SizedBox(height: 20),
                          PrimaryButton(
                            label: l10n.continueButton,
                            isLoading: state.status == ProfileSetupStatus.submitting,
                            onPressed: _submit,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.avatarCanBeAddedLater,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}