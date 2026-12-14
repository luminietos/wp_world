import 'package:flutter/material.dart';

import 'package:wp_world/l10n/app_localizations.dart';

import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/utils/spacing.dart';

import 'package:wp_world/data/timeline/timeline_data.dart';
import 'package:wp_world/widgets/timeline/timeline.dart';

class AboutSection extends StatelessWidget {
  final GlobalKey skillsKey;

  const AboutSection({super.key, required this.skillsKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.green.withOpacity(0.05),
      child: Column(
        children: [
          Container(
            height: 600,
            alignment: Alignment.center,
            child: const Text('About Section'),
          ),

          Container(
            key: skillsKey,
            height: 600,
            alignment: Alignment.center,
            child: const Text('Skills Anchor'),
          ),

          const _JourneyTimelineSection(),
        ],
      ),
    );
  }
}

class _JourneyTimelineSection extends StatelessWidget {
  const _JourneyTimelineSection();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    final width = Responsive.width();

    final horizontalPadding = width < 400
        ? Spacing.sm
        : width < 600
        ? Spacing.lg
        : Spacing.xxl;

    final txtPadding = width < 400
        ? Spacing.sm
        : width < 600
        ? Spacing.md
        : Spacing.lg;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: Spacing.xxxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: txtPadding),
            child: Semantics(
              header: true,
              child: Text(
                localizations.myJourney,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          SizedBox(height: Spacing.sm),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: txtPadding),
            child: Text(
              localizations.myJourneyDescr,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),

          SizedBox(height: Spacing.xl),

          SizedBox(
            height: 600,
            width: double.infinity,
            child: VerticalTimeline(events: timelineEvents),
          ),
        ],
      ),
    );
  }
}
