import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../l10n/app_localizations.dart';
import '../../language/cubit/language_cubit.dart';
import '../../../core/constants/app_colors.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final currentLocale = context.read<LanguageCubit>().currentLocale;

        return PopupMenuButton<String>(
          icon: const Icon(Icons.language, color: AppColors.textPrimary),
          onSelected: (languageCode) {
            context.read<LanguageCubit>().changeLanguage(languageCode);
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'de',
              child: Row(
                children: [
                  const Text('🇩🇪 '),
                  Text(AppLocalizations.of(context)?.german ?? 'Deutsch'),
                  if (currentLocale.languageCode == 'de') const Spacer(),
                  if (currentLocale.languageCode == 'de')
                    const Icon(Icons.check, color: AppColors.primary),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'tr',
              child: Row(
                children: [
                  const Text('🇹🇷 '),
                  Text(AppLocalizations.of(context)?.turkish ?? 'Türkçe'),
                  if (currentLocale.languageCode == 'tr') const Spacer(),
                  if (currentLocale.languageCode == 'tr')
                    const Icon(Icons.check, color: AppColors.primary),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'en',
              child: Row(
                children: [
                  const Text('🇺🇸 '),
                  Text(AppLocalizations.of(context)?.english ?? 'English'),
                  if (currentLocale.languageCode == 'en') const Spacer(),
                  if (currentLocale.languageCode == 'en')
                    const Icon(Icons.check, color: AppColors.primary),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
