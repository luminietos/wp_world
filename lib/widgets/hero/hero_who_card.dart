import 'package:flutter/material.dart';
import 'package:wp_world/l10n/app_localizations.dart';
import 'package:wp_world/utils/spacing.dart';
import 'package:wp_world/widgets/components/app_icon_button.dart';
import 'package:wp_world/widgets/hero/hero_card_base.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HeroWhoCard extends StatelessWidget {
  final Color backgroundColor;
  final Color foregroundColor;

  final VoidCallback? onLinkedInPressed;
  final VoidCallback? onGithubPressed;

  const HeroWhoCard({
    super.key,

    required this.backgroundColor,
    required this.foregroundColor,

    this.onLinkedInPressed,
    this.onGithubPressed,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return HeroCardBase(
      backgroundColor: backgroundColor,

      topContent: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '02',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: foregroundColor.withOpacity(0.65),
              fontWeight: FontWeight.w700,
            ),
          ),

          Text(
            localizations.heroBlockWhoTitle.toLowerCase(),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: foregroundColor.withOpacity(0.65),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),

      bottomContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  localizations.myName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: foregroundColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIconButton(
                    icon: FontAwesomeIcons.linkedinIn,
                    onPressed: onLinkedInPressed,
                    semanticsLabel: localizations.contactLinkedIn,
                    iconColor: foregroundColor,
                    borderColor: foregroundColor,

                    hoverBackgroundColor: foregroundColor,
                    hoverIconColor: const Color(0xFF21473D),
                  ),

                  const SizedBox(width: 12),

                  AppIconButton(
                    icon: FontAwesomeIcons.github,
                    onPressed: onGithubPressed,
                    semanticsLabel: localizations.skillsToolsGitHub,
                    iconColor: foregroundColor,
                    borderColor: foregroundColor,
                    hoverBackgroundColor: foregroundColor,
                    hoverIconColor: const Color(0xFF21473D),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: Spacing.sm),

          Text(
            localizations.heroBlockWhoDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: foregroundColor.withOpacity(0.85),
            ),
          ),
        ],
      ),
    );
  }
}
