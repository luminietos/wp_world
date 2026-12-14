import 'package:flutter/material.dart';

class HeroCardBase extends StatelessWidget {
  final Color backgroundColor;

  final Widget topContent;

  final Widget bottomContent;

  const HeroCardBase({
    super.key,
    required this.backgroundColor,
    required this.topContent,
    required this.bottomContent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [topContent, const Spacer(), bottomContent],
      ),
    );
  }
}
