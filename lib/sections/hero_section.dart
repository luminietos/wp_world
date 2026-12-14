import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:wp_world/l10n/app_localizations.dart';
import 'package:wp_world/theme/app_typography.dart';
import 'package:wp_world/utils/text_sizes.dart';
import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/widgets/layout/portfolio_container.dart';
import 'package:wp_world/utils/spacing.dart';

import 'package:wp_world/widgets/components/app_button.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:wp_world/widgets/hero/hero_what_card.dart';
import 'package:wp_world/widgets/hero/hero_who_card.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewWorkPressed;
  final VoidCallback onLetsChatPressed;

  // ERROR MESSAGES
  static Future<void> _openExternalUrl({
    required BuildContext context,
    required String url,
    required String label,
  }) async {
    try {
      final uri = Uri.parse(url);
      final localizations = AppLocalizations.of(context)!;
      final success = await launchUrl(uri, webOnlyWindowName: '_blank');

      if (!success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.unableToOpenLink(label),
            ), // Error msg for inability to open link
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        final localizations = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.errorOpeningLink(label),
            ), // Error msg for invalid URL
          ),
        );
      }
    }
  }

  const HeroSection({
    super.key,
    required this.onViewWorkPressed,
    required this.onLetsChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    final width = Responsive.width();

    if (width >= 1240) {
      return const _LargeHeroLayout();
    }

    if (width >= 905) {
      return const _MediumHeroLayout();
    }

    return const _SmallHeroLayout();
  }
}

class _LargeHeroLayout extends StatelessWidget {
  const _LargeHeroLayout();

  @override
  Widget build(BuildContext context) {
    final hero = context.findAncestorWidgetOfExactType<HeroSection>()!;

    final viewportHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (viewportHeight - 80).clamp(600.0, 1200.0);

    final localizations = AppLocalizations.of(context)!;

    return SizedBox(
      height: heroHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 7,
            child: PortfolioContainer(
              child: _HeroContent(
                onLetsChatPressed: hero.onLetsChatPressed,
                onViewWorkPressed: hero.onViewWorkPressed,
              ),
            ),
          ),

          Expanded(
            flex: 3,
            child: Column(
              children: [
                // 'WHAT' CARD
                const Expanded(
                  child: HeroWhatCard(
                    backgroundColor: Color(0xFF21473D),
                    foregroundColor: Color(0xFFC5CDB7),
                  ),
                ),

                // 'WHO' CARD
                Expanded(
                  child: HeroWhoCard(
                    backgroundColor: const Color(0xFFC56E32),
                    foregroundColor: const Color(0xFFF5D5BF),
                    onLinkedInPressed: () {
                      HeroSection._openExternalUrl(
                        context: context,
                        url: 'https://linkedin.com/in/wilmapaloheimo',
                        label: localizations.contactLinkedIn,
                      );
                    },
                    onGithubPressed: () {
                      HeroSection._openExternalUrl(
                        context: context,
                        url: 'https://github.com/luminietos',
                        label: localizations.skillsToolsGitHub,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MediumHeroLayout extends StatelessWidget {
  const _MediumHeroLayout();

  @override
  Widget build(BuildContext context) {
    final hero = context.findAncestorWidgetOfExactType<HeroSection>()!;

    final viewportHeight = MediaQuery.sizeOf(context).height;

    final heroHeight = (viewportHeight - 80).clamp(700.0, 1200.0);

    return SizedBox(
      height: heroHeight,
      child: Padding(
        padding: EdgeInsets.only(top: Spacing.xxxl),
        child: Column(
          children: [
            _HeroContent(
              onLetsChatPressed: hero.onLetsChatPressed,
              onViewWorkPressed: hero.onViewWorkPressed,
            ),

            const Spacer(),

            SizedBox(
              height: 320,
              child: Row(
                children: const [
                  Expanded(
                    child: HeroWhatCard(
                      backgroundColor: Color(0xFF21473D),
                      foregroundColor: Color(0xFFC5CDB7),
                    ),
                  ),

                  Expanded(
                    child: HeroWhoCard(
                      backgroundColor: Color(0xFFC56E32),
                      foregroundColor: Color(0xFFF5D5BF),
                    ),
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

class _SmallHeroLayout extends StatelessWidget {
  const _SmallHeroLayout();

  @override
  Widget build(BuildContext context) {
    final hero = context.findAncestorWidgetOfExactType<HeroSection>()!;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: Spacing.xl),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: Spacing.xl,
              bottom: Spacing.lg,
              left: Spacing.xxl,
              right: Spacing.xxl,
            ),
            child: _HeroContent(
              onLetsChatPressed: hero.onLetsChatPressed,
              onViewWorkPressed: hero.onViewWorkPressed,
            ),
          ),

          SizedBox(height: Spacing.xxxl), // space btwn btns and cards
          // 'WHAT' CARD (sm)
          SizedBox(
            height: 220,
            child: const HeroWhatCard(
              backgroundColor: Color(0xFF21473D),
              foregroundColor: Color(0xFFC5CDB7),
            ),
          ),

          // 'WHO' CARD (sm)
          SizedBox(
            height: 220,
            child: const HeroWhoCard(
              backgroundColor: Color(0xFFC56E32),
              foregroundColor: Color(0xFFF5D5BF),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  final VoidCallback onViewWorkPressed;
  final VoidCallback onLetsChatPressed;

  const _HeroContent({
    required this.onViewWorkPressed,
    required this.onLetsChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    final width = Responsive.width();

    final double displaySize = width < 600
        ? TextSizes.displayXs
        : width < 905
        ? TextSizes.displaySm
        : width < 1240
        ? TextSizes.displayMd
        : width < 1440
        ? TextSizes.displayLg
        : TextSizes.displayXl;

    double descriptionSize = width < 600
        ? 20
        : width < 905
        ? 22
        : 24;

    final horizontalPadding = width < 600
        ? 0.0
        : width < 905
        ? 8.0
        : width < 1240
        ? 24.0
        : 48.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // HERO TITLE
          Semantics(
            header: true,
            child: Text(
              softWrap: true,
              localizations.heroTitle,
              style: TextStyle(
                fontFamily: AppTypography.displayFont,
                fontSize: displaySize,
                fontWeight: FontWeight.w400,
                height: 0.9,
              ),
            ),
          ),

          SizedBox(height: Spacing.xxl),

          // HERO DESCRIPTION
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
              localizations.heroDescription,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: descriptionSize,
                height: 1.4,
              ),
            ),
          ),

          SizedBox(height: Spacing.xxxl),

          // CTA BUTTONS
          Wrap(
            spacing: Spacing.md,
            runSpacing: Spacing.sm,
            children: [
              AppButton(
                label: localizations.contactTitle,
                icon: FontAwesomeIcons.envelope,
                onPressed: onLetsChatPressed,
              ),

              AppButton(
                label: localizations.viewMyWork,
                icon: FontAwesomeIcons.arrowUpRightFromSquare,
                onPressed: onViewWorkPressed,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
