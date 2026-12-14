// EDITORIAL PORTFOLIO SECTION DIVIDER UI

import 'package:flutter/material.dart';
import 'package:wp_world/utils/spacing.dart';
import 'package:wp_world/theme/app_typography.dart';
import 'package:wp_world/utils/text_sizes.dart';

class EditorialDivider extends StatelessWidget {
  final String title;

  const EditorialDivider({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colors.onSurface, width: 1),
          bottom: BorderSide(color: colors.onSurface, width: 1),
        ),
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.xxl,
          vertical: Spacing.lg,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: AppTypography.displayFont,
            fontSize: TextSizes.displayXs,
            fontWeight: FontWeight.w400,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}
