// UTILIZES SCROLL NAVIGATION

import 'package:flutter/material.dart';

class FloatingHeader extends StatelessWidget {
  final VoidCallback onHomeTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onAboutTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onContactTap;

  const FloatingHeader({
    super.key,
    required this.onHomeTap,
    required this.onProjectsTap,
    required this.onAboutTap,
    required this.onSkillsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(onPressed: onHomeTap, child: const Text('Home')),
              TextButton(
                onPressed: onProjectsTap,
                child: const Text('Projects'),
              ),
              TextButton(onPressed: onAboutTap, child: const Text('About')),
              TextButton(onPressed: onSkillsTap, child: const Text('Skills')),
              TextButton(onPressed: onContactTap, child: const Text('Contact')),
            ],
          ),
        ),
      ),
    );
  }
}
