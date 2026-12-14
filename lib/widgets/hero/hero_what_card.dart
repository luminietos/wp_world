import 'package:flutter/material.dart';
import 'package:wp_world/l10n/app_localizations.dart';
import 'package:wp_world/widgets/hero/hero_card_base.dart';

class HeroWhatCard extends StatelessWidget {
  final Color backgroundColor;
  final Color foregroundColor;

  const HeroWhatCard({
    super.key,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return HeroCardBase(
      backgroundColor: backgroundColor,

      topContent: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '01',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: foregroundColor.withOpacity(0.65),
              fontWeight: FontWeight.w700,
            ),
          ),

          Text(
            localizations.heroBlockWhatTitle.toLowerCase(),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: foregroundColor.withOpacity(0.65),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),

      bottomContent: Text(
        localizations.heroBlockWhatDescription,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
