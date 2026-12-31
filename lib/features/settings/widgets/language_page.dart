import 'package:ecommerce_frontend/features/settings/bloc/settings_bloc.dart';
import 'package:ecommerce_frontend/core/util/constants/app.colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColor.primaryBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'Language',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColor.primary, Color(0xFF6E82FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.primary.withValues(alpha: 0.20),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.translate_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Choose your language',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'The app will use this language',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Available languages',
                  style: TextStyle(
                    color: AppColor.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 12),
                _LanguageTile(
                  locale: const Locale('en'),
                  language: 'English',
                  nativeName: 'English',
                  code: 'EN',
                  accent: const Color(0xFF4B68FF),
                  selectedLocale: state.locale,
                  onTap: () => context.read<SettingsBloc>().add(
                    const ChangeLocaleEvent(Locale('en')),
                  ),
                ),
                const SizedBox(height: 10),
                _LanguageTile(
                  locale: const Locale('am'),
                  language: 'Amharic',
                  nativeName: 'አማርኛ',
                  code: 'አ',
                  accent: const Color(0xFF16A085),
                  selectedLocale: state.locale,
                  onTap: () => context.read<SettingsBloc>().add(
                    const ChangeLocaleEvent(Locale('am')),
                  ),
                ),
                const SizedBox(height: 10),
                _LanguageTile(
                  locale: const Locale('fr'),
                  language: 'French',
                  nativeName: 'Français',
                  code: 'FR',
                  accent: const Color(0xFF7456B7),
                  selectedLocale: state.locale,
                  onTap: () => context.read<SettingsBloc>().add(
                    const ChangeLocaleEvent(Locale('fr')),
                  ),
                ),
                const SizedBox(height: 10),
                _LanguageTile(
                  locale: const Locale('om'),
                  language: 'Oromo',
                  nativeName: 'Afaan Oromoo',
                  code: 'OM',
                  accent: const Color(0xFFE67E22),
                  selectedLocale: state.locale,
                  onTap: () => context.read<SettingsBloc>().add(
                    const ChangeLocaleEvent(Locale('om')),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'You can change this again at any time.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.textSecondary.withValues(alpha: 0.85),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.locale,
    required this.language,
    required this.nativeName,
    required this.code,
    required this.accent,
    required this.selectedLocale,
    required this.onTap,
  });

  final Locale locale;
  final String language;
  final String nativeName;
  final String code;
  final Color accent;
  final Locale selectedLocale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedLocale.languageCode == locale.languageCode;
    final borderColor = isSelected
        ? AppColor.primary
        : AppColor.borderSecondary;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$language, $nativeName',
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 20),
            curve: Curves.easeInOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColor.primary.withValues(alpha: 0.055)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: borderColor,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    code,
                    style: TextStyle(
                      color: accent,
                      fontSize: code.length > 2 ? 20 : 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        language,
                        style: const TextStyle(
                          color: AppColor.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        nativeName,
                        style: TextStyle(
                          color: AppColor.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeInOutCubic,
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColor.primary : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? AppColor.primary
                          : AppColor.borderPrimary,
                      width: 2,
                    ),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, animation) =>
                        FadeTransition(opacity: animation, child: child),
                    child: isSelected
                        ? const Icon(
                            Icons.check_rounded,
                            key: ValueKey('selected'),
                            size: 16,
                            color: Colors.white,
                          )
                        : const SizedBox(
                            key: ValueKey('unselected'),
                            width: 16,
                            height: 16,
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
