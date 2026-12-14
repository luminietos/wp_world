// THE FOOTER WIDGET

import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:wp_world/l10n/app_localizations.dart';

import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/utils/spacing.dart';

import 'package:wp_world/widgets/components/app_icon_button.dart';

class Footer extends StatelessWidget {
  final VoidCallback onEmailTap;
  final VoidCallback onProjectsTap;

  final VoidCallback onLinkedInTap;
  final VoidCallback onGitHubTap;

  const Footer({
    super.key,
    required this.onEmailTap,
    required this.onProjectsTap,
    required this.onLinkedInTap,
    required this.onGitHubTap,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isMobile = Responsive.width() < 600;

    return Semantics(
      container: true,
      label: localizations.footerLabel, // Accessibility label
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.onSurface, width: 1)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? Spacing.lg : Spacing.xxl,
            vertical: Spacing.lg,
          ),
          child: isMobile
              ? _MobileFooter(
                  localizations: localizations,
                  onEmailTap: onEmailTap,
                  onProjectsTap: onProjectsTap,
                  onLinkedInTap: onLinkedInTap,
                  onGitHubTap: onGitHubTap,
                )
              : _DesktopFooter(
                  localizations: localizations,
                  onEmailTap: onEmailTap,
                  onProjectsTap: onProjectsTap,
                  onLinkedInTap: onLinkedInTap,
                  onGitHubTap: onGitHubTap,
                ),
        ),
      ),
    );
  }
}

class _DesktopFooter extends StatelessWidget {
  final AppLocalizations localizations;

  final VoidCallback onEmailTap;
  final VoidCallback onProjectsTap;

  final VoidCallback onLinkedInTap;
  final VoidCallback onGitHubTap;

  const _DesktopFooter({
    required this.localizations,
    required this.onEmailTap,
    required this.onProjectsTap,
    required this.onLinkedInTap,
    required this.onGitHubTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            localizations.wpFooter,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),

        _FooterActions(
          onEmailTap: onEmailTap,
          onProjectsTap: onProjectsTap,
          onLinkedInTap: onLinkedInTap,
          onGitHubTap: onGitHubTap,
        ),
      ],
    );
  }
}

class _MobileFooter extends StatelessWidget {
  final AppLocalizations localizations;

  final VoidCallback onEmailTap;
  final VoidCallback onProjectsTap;

  final VoidCallback onLinkedInTap;
  final VoidCallback onGitHubTap;

  const _MobileFooter({
    required this.localizations,
    required this.onEmailTap,
    required this.onProjectsTap,
    required this.onLinkedInTap,
    required this.onGitHubTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizations.wpFooter,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        SizedBox(height: Spacing.md),

        _FooterActions(
          onEmailTap: onEmailTap,
          onProjectsTap: onProjectsTap,
          onLinkedInTap: onLinkedInTap,
          onGitHubTap: onGitHubTap,
        ),
      ],
    );
  }
}

class _FooterActions extends StatelessWidget {
  final VoidCallback onEmailTap;
  final VoidCallback onProjectsTap;

  final VoidCallback onLinkedInTap;
  final VoidCallback onGitHubTap;

  const _FooterActions({
    required this.onEmailTap,
    required this.onProjectsTap,
    required this.onLinkedInTap,
    required this.onGitHubTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final localizations = AppLocalizations.of(context)!;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _FooterTextLink(label: localizations.contactEmail, onTap: onEmailTap),

        SizedBox(width: Spacing.md),

        _FooterTextLink(
          label: localizations.pagesProjects,
          onTap: onProjectsTap,
        ),

        SizedBox(width: Spacing.md),

        AppIconButton(
          icon: FontAwesomeIcons.linkedinIn,
          semanticsLabel: localizations.contactLinkedIn,
          onPressed: onLinkedInTap,
          iconColor: colors.onSurface,
          hoverIconColor: colors.surface,
          hoverBackgroundColor: colors.onSurface,
          borderColor: null,
        ),

        SizedBox(width: Spacing.xs),

        AppIconButton(
          icon: FontAwesomeIcons.github,
          semanticsLabel: localizations.skillsToolsGitHub,
          onPressed: onGitHubTap,
          iconColor: colors.onSurface,
          hoverIconColor: colors.surface,
          hoverBackgroundColor: colors.onSurface,
          borderColor: null,
        ),
      ],
    );
  }
}

class _FooterTextLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterTextLink({required this.label, required this.onTap});

  @override
  State<_FooterTextLink> createState() => _FooterTextLinkState();
}

class _FooterTextLinkState extends State<_FooterTextLink> {
  bool _hovering = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final showUnderline = _hovering || _focused;

    return Focus(
      onFocusChange: (value) {
        setState(() {
          _focused = value;
        });
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setState(() {
            _hovering = true;
          });
        },
        onExit: (_) {
          setState(() {
            _hovering = false;
          });
        },

        child: Semantics(
          button: true,
          link: true,
          label: widget.label,
          child: InkWell(
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: showUnderline
                        ? colors.onSurface
                        : Colors.transparent,
                    width: 0.5,
                  ),
                ),
              ),
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
