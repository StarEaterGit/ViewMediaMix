import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/settings/app_settings_cubit.dart';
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
  final _formKey = GlobalKey<FormState>();

  final _nicknameController = TextEditingController();
  final _countryController = TextEditingController();
  final _birthDateController = TextEditingController();

  Country? _country;
  bool _submittedOnce = false;

  @override
  void dispose() {
    _nicknameController.dispose();
    _countryController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  void _pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      onSelect: (country) {
        setState(() {
          _country = country;
          _countryController.text =
          '${country.flagEmoji}  ${country.displayNameNoCountryCode}';
        });
      },
    );
  }

  DateTime? _parseBirthDate(String raw) {
    final value = raw.trim();
    final match = RegExp(r'^(\d{2})\.(\d{2})\.(\d{4})$').firstMatch(value);
    if (match == null) return null;

    final day = int.tryParse(match.group(1)!);
    final month = int.tryParse(match.group(2)!);
    final year = int.tryParse(match.group(3)!);

    if (day == null || month == null || year == null) return null;

    final parsed = DateTime.utc(year, month, day);

    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      return null;
    }

    return parsed;
  }

  int _calculateAge(DateTime birthDate) {
    final now = DateTime.now().toUtc();
    var age = now.year - birthDate.year;

    final hadBirthdayThisYear = now.month > birthDate.month ||
        (now.month == birthDate.month && now.day >= birthDate.day);

    if (!hadBirthdayThisYear) {
      age -= 1;
    }

    return age;
  }

  String? _validateNickname(String? value) {
    final l10n = context.l10n;
    final trimmed = value?.trim() ?? '';

    if (trimmed.isEmpty) {
      return l10n.fillAllFields;
    }

    if (trimmed.length < 3 || trimmed.length > 24) {
      return l10n.errorNicknameInvalid;
    }

    final pattern = RegExp(r'^[a-zA-Z0-9._]+$');
    if (!pattern.hasMatch(trimmed)) {
      return l10n.errorNicknameInvalid;
    }

    return null;
  }

  String? _validateCountry(String? _) {
    if (_country == null) {
      return context.l10n.errorCountryInvalid;
    }
    return null;
  }

  String? _validateBirthDate(String? value) {
    final l10n = context.l10n;
    final parsed = _parseBirthDate(value ?? '');

    if (parsed == null) {
      return l10n.errorBirthDateInvalid;
    }

    final age = _calculateAge(parsed);
    if (age < 13 || age > 120) {
      return l10n.errorBirthDateInvalid;
    }

    return null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _submittedOnce = true;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final birthDate = _parseBirthDate(_birthDateController.text.trim());
    if (birthDate == null || _country == null) return;

    await context.read<ProfileSetupCubit>().submit(
      nickname: _nicknameController.text.trim(),
      countryCode: _country!.countryCode,
      birthDate: birthDate,
      preferredLocale:
      context.read<AppSettingsCubit>().state.locale.languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 24,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: BlocConsumer<ProfileSetupCubit, ProfileSetupState>(
                listener: (context, state) {
                  if (state.status == ProfileSetupStatus.success) {
                    context
                        .read<SessionBloc>()
                        .add(const SessionRefreshRequested());
                  }

                  if (state.status == ProfileSetupStatus.failure) {
                    final raw = state.errorMessage ?? '';
                    final message = raw == 'nickname_taken'
                        ? l10n.errorNicknameTaken
                        : AppExceptionMapper.map(context, raw);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
                  }
                },
                builder: (context, state) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: _submittedOnce
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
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
                            TextFormField(
                              controller: _nicknameController,
                              textInputAction: TextInputAction.next,
                              validator: _validateNickname,
                              decoration: InputDecoration(
                                labelText: l10n.nicknameLabel,
                                hintText: l10n.nicknameHint,
                                helperText: l10n.nicknameHint,
                                prefixIcon:
                                const Icon(Icons.alternate_email_rounded),
                              ),
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _countryController,
                              readOnly: true,
                              validator: _validateCountry,
                              onTap: _pickCountry,
                              decoration: InputDecoration(
                                labelText: l10n.countryLabel,
                                hintText: l10n.profileCountryPickerHint,
                                prefixIcon: const Icon(Icons.public_rounded),
                                suffixIcon:
                                const Icon(Icons.expand_more_rounded),
                              ),
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _birthDateController,
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.number,
                              validator: _validateBirthDate,
                              onFieldSubmitted: (_) => _submit(),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                DateTextInputFormatter(),
                              ],
                              decoration: InputDecoration(
                                labelText: l10n.birthDateLabel,
                                hintText: 'DD.MM.YYYY',
                                helperText: l10n.profileBirthDateManualHint,
                                prefixIcon:
                                const Icon(Icons.calendar_today_outlined),
                              ),
                            ),
                            const SizedBox(height: 22),
                            PrimaryButton(
                              label: l10n.continueButton,
                              isLoading: state.status ==
                                  ProfileSetupStatus.submitting,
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

class DateTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);

      if ((i == 1 || i == 3) && i != digits.length - 1) {
        buffer.write('.');
      }
    }

    final text = buffer.toString();

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}