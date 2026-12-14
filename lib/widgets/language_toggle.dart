import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wp_world/utils/responsive.dart';

import '../state/language_provider.dart';
import 'package:wp_world/l10n/app_localizations.dart';

class LanguageToggle extends ConsumerWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final localizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    final mode = Theme.of(context).brightness;
    final isDarkMode = mode == Brightness.dark;

    final isMobile = Responsive.isMobile;
    final isTablet = Responsive.isTablet;
    final notMobileOrTablet = !isMobile && !isTablet;
    final modSpace = notMobileOrTablet ? 8.w : 16.w;

    final showText = Responsive.width() >= 480;

    return DropdownButton<String>(
      value: lang,
      underline: const SizedBox(),
      items: [
        DropdownMenuItem(
          value: "en",
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FlutterCountryFlags(
                country: Country.unitedStates,
                width: 24,
                height: 16,
                fallbackText: localizations.languageToggleFlagError,
              ),

              if (showText) ...[
                const SizedBox(width: 8),

                Text(
                  notMobileOrTablet
                      ? localizations.languageEnglish
                      : localizations.languageEN,
                  style: textTheme.bodyLarge,
                ),
              ],
            ],
          ),
        ),
        DropdownMenuItem(
          value: "fi",
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  boxShadow: !isDarkMode
                      ? [BoxShadow(color: Colors.black.withValues(alpha: 0.08))]
                      : null,
                ),
                child: FlutterCountryFlags(
                  country: Country.finland,
                  width: 24,
                  height: 16,
                  fallbackText: localizations.languageToggleFlagError,
                ),
              ),

              if (showText) ...[
                const SizedBox(width: 8),

                Text(
                  notMobileOrTablet
                      ? localizations.languageFinnish
                      : localizations.languageFI,
                  style: textTheme.bodyLarge,
                ),
              ],
            ],
          ),
        ),
      ],
      onChanged: (value) {
        if (value != null) {
          ref.read(languageProvider.notifier).setLanguage(value);
        }
      },
    );
  }
}
