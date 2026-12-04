import 'package:ecommerce_frontend/features/settings/bloc/settings_bloc.dart';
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
      appBar: AppBar(title: Text('Select Language')),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: EdgeInsets.all(24),
            children: [
              const Text(
                'Choose your preferred language',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 8),

              Text(
                'Select a language for the application.',
                style: TextStyle(color: Colors.grey.shade600),
              ),

              const SizedBox(height: 24),

              _languageTile(
                locale: const Locale('en'),
                language: 'English',
                nativeName: 'English',
                selectedLocale: state.locale,
                onTap: () {
                  context.read<SettingsBloc>().add(
                    changeLocaleEvent(Locale('en')),
                  );
                },
              ),
              const SizedBox(height: 12),

              _languageTile(
                locale: const Locale('am'),
                language: 'Amharic',
                nativeName: 'አማርኛ',
                selectedLocale: state.locale,
                onTap: () {
                  context.read<SettingsBloc>().add(
                    changeLocaleEvent(Locale('am')),
                  );
                },
              ),
              const SizedBox(height: 12),
              _languageTile(
                locale: const Locale('fr'),
                language: 'French',
                nativeName: 'Francais',
                selectedLocale: state.locale,
                onTap: () {
                  context.read<SettingsBloc>().add(
                    changeLocaleEvent(Locale('fr')),
                  );
                },
              ),
              const SizedBox(height: 12),

              _languageTile(
                locale: const Locale('om'),
                language: 'Oromo',
                nativeName: 'Afaan Oromoo',
                selectedLocale: state.locale,
                onTap: () {
                  context.read<SettingsBloc>().add(
                    changeLocaleEvent(Locale('om')),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class _languageTile extends StatelessWidget {
  const _languageTile({
    required this.locale,
    required this.language,
    required this.nativeName,
    required this.selectedLocale,
    required this.onTap,
  });
  final Locale locale;
  final String language;
  final String nativeName;
  final Locale selectedLocale;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final isSelected = selectedLocale.languageCode == locale.languageCode;
    return InkWell(
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  language,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  nativeName,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
