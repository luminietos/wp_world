import 'package:flutter/material.dart';

import 'package:wp_world/utils/responsive.dart';

class PortfolioContainer extends StatelessWidget {
  final Widget child;

  const PortfolioContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    double horizontalPadding;

    if (Responsive.isMobile) {
      horizontalPadding = 24;
    } else if (Responsive.isTablet) {
      horizontalPadding = 32;
    } else {
      horizontalPadding = 48;
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: child,
        ),
      ),
    );
  }
}
