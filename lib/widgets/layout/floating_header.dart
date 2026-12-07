// UTILIZES SCROLL NAVIGATION

import 'package:flutter/material.dart';

import 'package:wp_world/l10n/app_localizations.dart';

import 'package:wp_world/models/navigation/portfolio_section.dart';

import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/utils/spacing.dart';

import 'package:wp_world/widgets/theme_toggle.dart';
import 'package:wp_world/widgets/language_toggle.dart';

import 'package:wp_world/widgets/layout/mobile_navigation_overlay.dart';

class FloatingHeader extends StatelessWidget {
  final PortfolioSection activeSection;

  final bool visible;

  final VoidCallback onHomeTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onAboutTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onContactTap;

  const FloatingHeader({
    super.key,
    required this.activeSection,
    required this.visible,
    required this.onHomeTap,
    required this.onProjectsTap,
    required this.onAboutTap,
    required this.onSkillsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    final colors = Theme.of(context).colorScheme;

    final isMobileNavigation = Responsive.width() < 905;

    return SafeArea(
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        offset: visible ? Offset.zero : const Offset(0, -1.3),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border(bottom: BorderSide(color: colors.outline, width: 1)),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Spacing.lg),
            child: Row(
              children: [
                _LogoButton(onTap: onHomeTap),

                if (!isMobileNavigation)
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _NavigationPill(
                          label: localizations.pagesHome,
                          active: activeSection == PortfolioSection.home,
                          onTap: onHomeTap,
                        ),

                        SizedBox(width: Spacing.sm),

                        _NavigationPill(
                          label: localizations.pagesProjects,
                          active: activeSection == PortfolioSection.projects,
                          onTap: onProjectsTap,
                        ),

                        SizedBox(width: Spacing.sm),

                        _NavigationPill(
                          label: localizations.pagesAbout,
                          active: activeSection == PortfolioSection.about,
                          onTap: onAboutTap,
                        ),

                        SizedBox(width: Spacing.sm),

                        _NavigationPill(
                          label: localizations.skillsTitle,
                          active: activeSection == PortfolioSection.skills,
                          onTap: onSkillsTap,
                        ),

                        SizedBox(width: Spacing.sm),

                        _NavigationPill(
                          label: localizations.pagesContact,
                          active: activeSection == PortfolioSection.contact,
                          onTap: onContactTap,
                        ),
                      ],
                    ),
                  )
                else
                  const Spacer(),

                const ThemeToggle(),

                SizedBox(width: Spacing.md),

                const LanguageToggle(),

                if (isMobileNavigation)
                  Builder(
                    builder: (context) {
                      return IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () {
                          Navigator.of(context).push(
                            PageRouteBuilder(
                              opaque: false,
                              pageBuilder:
                                  (context, animation, secondaryAnimation) {
                                    return MobileNavigationOverlay(
                                      activeSection: activeSection,
                                      homeLabel: localizations.pagesHome,
                                      projectsLabel:
                                          localizations.pagesProjects,
                                      aboutLabel: localizations.pagesAbout,
                                      skillsLabel: localizations.skillsTitle,
                                      contactLabel: localizations.pagesContact,
                                      onClose: () {
                                        Navigator.of(context).pop();
                                      },
                                      onHomeTap: onHomeTap,
                                      onProjectsTap: onProjectsTap,
                                      onAboutTap: onAboutTap,
                                      onSkillsTap: onSkillsTap,
                                      onContactTap: onContactTap,
                                    );
                                  },
                              transitionsBuilder:
                                  (
                                    context,
                                    animation,
                                    secondaryAnimation,
                                    child,
                                  ) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                            ),
                          );
                        },
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoButton extends StatelessWidget {
  final VoidCallback onTap;

  const _LogoButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      label: 'Home',
      child: InkWell(
        onTap: onTap,
        child: Image.asset(
          isDarkMode
              ? 'assets/icons/favicon-dark.io/apple-touch-icon.png'
              : 'assets/icons/favicon-light.io/apple-touch-icon.png',
          height: 56,
        ),
      ),
    );
  }
}

class _NavigationPill extends StatelessWidget {
  final String label;

  final bool active;

  final VoidCallback onTap;

  const _NavigationPill({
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
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: active ? colors.onSurface : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            style: TextStyle(
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: active ? colors.surface : colors.onSurface,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
