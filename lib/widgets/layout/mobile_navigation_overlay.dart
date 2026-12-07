// HAMBURGER MENU OVERLAY UI

import 'package:flutter/material.dart';

import 'package:wp_world/models/navigation/portfolio_section.dart';
import 'package:wp_world/utils/spacing.dart';

class MobileNavigationOverlay extends StatelessWidget {
  final PortfolioSection activeSection;

  final VoidCallback onClose;

  final VoidCallback onHomeTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onAboutTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onContactTap;

  final String homeLabel;
  final String projectsLabel;
  final String aboutLabel;
  final String skillsLabel;
  final String contactLabel;

  const MobileNavigationOverlay({
    super.key,
    required this.activeSection,
    required this.onClose,
    required this.onHomeTap,
    required this.onProjectsTap,
    required this.onAboutTap,
    required this.onSkillsTap,
    required this.onContactTap,
    required this.homeLabel,
    required this.projectsLabel,
    required this.aboutLabel,
    required this.skillsLabel,
    required this.contactLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Semantics(
                    header: true,
                    child: Image.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'assets/icons/favicon-dark.io/apple-touch-icon.png'
                          : 'assets/icons/favicon-light.io/apple-touch-icon.png',
                      height: 56,
                    ),
                  ),

                  IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
                ],
              ),

              SizedBox(height: Spacing.xxxl),

              _MenuItem(
                label: homeLabel,
                active: activeSection == PortfolioSection.home,
                onTap: () {
                  onHomeTap();
                  onClose();
                },
              ),

              SizedBox(height: Spacing.xl),

              _MenuItem(
                label: projectsLabel,
                active: activeSection == PortfolioSection.projects,
                onTap: () {
                  onProjectsTap();
                  onClose();
                },
              ),

              SizedBox(height: Spacing.xl),

              _MenuItem(
                label: aboutLabel,
                active: activeSection == PortfolioSection.about,
                onTap: () {
                  onAboutTap();
                  onClose();
                },
              ),

              SizedBox(height: Spacing.xl),

              _MenuItem(
                label: skillsLabel,
                active: activeSection == PortfolioSection.skills,
                onTap: () {
                  onSkillsTap();
                  onClose();
                },
              ),

              SizedBox(height: Spacing.xl),

              _MenuItem(
                label: contactLabel,
                active: activeSection == PortfolioSection.contact,
                onTap: () {
                  onContactTap();
                  onClose();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;

  final bool active;

  final VoidCallback onTap;

  const _MenuItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(vertical: Spacing.sm),
          child: Text(
            label,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w700,
              color: active ? colors.primary : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
