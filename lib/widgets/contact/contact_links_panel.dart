import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:wp_world/helpers/localization_help.dart';
import 'package:wp_world/l10n/app_localizations.dart';
import 'package:wp_world/models/contact/contact_link.dart';
import 'package:wp_world/models/contact/contact_method.dart';
import 'package:wp_world/theme/app_interactions.dart';
import 'package:wp_world/utils/icon_sizes.dart';
import 'package:wp_world/utils/responsive.dart';
import 'package:wp_world/utils/spacing.dart';

class ContactLinksPanel extends StatelessWidget {
  final ContactMethod emailMethod;
  final List<ContactLink> links;

  const ContactLinksPanel({
    super.key,
    required this.emailMethod,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.fromLTRB(Spacing.lg, 110, Spacing.lg, Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ContactLinkPill(
            id: emailMethod.id,
            label: localizations.getString(emailMethod.labelKey),
            url: emailMethod.url,
            showCat: true,
          ),

          SizedBox(height: Spacing.md),

          ...links.map(
            (link) => Padding(
              padding: EdgeInsets.only(bottom: Spacing.md),
              child: ContactLinkPill(
                id: link.id,
                label: localizations.getString(link.labelKey),
                url: link.url,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ContactLinkPill extends StatefulWidget {
  final String id;
  final String label;
  final String url;
  final bool showCat;

  const ContactLinkPill({
    super.key,
    required this.id,
    required this.label,
    required this.url,
    this.showCat = false,
  });

  @override
  State<ContactLinkPill> createState() => _ContactLinkPillState();
}

class _ContactLinkPillState extends State<ContactLinkPill> {
  bool _hovered = false;
  bool _focused = false;

  Widget _buildIcon(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    switch (widget.id.toLowerCase()) {
      case 'email':
        return Icon(
          Icons.email_outlined,
          size: IconSizes.inline,
          color: colors.primary,
        );

      case 'linkedin':
        return FaIcon(
          FontAwesomeIcons.linkedin,
          size: IconSizes.inline,
          color: colors.primary,
        );

      case 'github':
        return FaIcon(
          FontAwesomeIcons.github,
          size: IconSizes.inline,
          color: colors.primary,
        );

      default:
        return Icon(Icons.link, size: IconSizes.inline, color: colors.primary);
    }
  }

  Future<void> _launch() async {
    await launchUrl(
      Uri.parse(widget.url),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // DO NOT CHANGE THIS.
    // It's acting as the anchor point for the animation.
    const double catSize = 115;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Semantics(
          button: true,
          label: widget.label,
          child: Focus(
            onFocusChange: (focused) {
              setState(() {
                _focused = focused;
              });
            },
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hovered = true),
              onExit: (_) => setState(() => _hovered = false),
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: _launch,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,

                    constraints: BoxConstraints(
                      minWidth: Responsive.isMobile ? 220 : 180,
                      maxWidth: Responsive.isTablet ? 240 : 320,
                      minHeight: 72,
                    ),

                    padding: EdgeInsets.symmetric(
                      horizontal: Spacing.xl,
                      vertical: Spacing.lg,
                    ),

                    decoration: BoxDecoration(
                      color: _hovered
                          ? AppInteractions.hoverOverlay
                          : colors.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: _focused
                            ? AppInteractions.focusBorder.borderSide.color
                            : colors.primary,
                        width: _focused
                            ? AppInteractions.focusBorderWidth
                            : _hovered
                            ? AppInteractions.hoverBorderWidth
                            : AppInteractions.borderWidth,
                      ),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildIcon(context),

                        SizedBox(width: Spacing.sm),

                        Flexible(
                          child: Text(
                            widget.label,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        if (widget.showCat)
          Positioned(
            top: -100,
            left: 0,
            right: 0,
            child: Center(
              child: ExcludeSemantics(
                child: SizedBox(
                  width: catSize,
                  height: catSize,
                  child: Transform.scale(
                    scale: 1.5,
                    child: Lottie.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'assets/animations/cat_darkmode.json'
                          : 'assets/animations/cat_lightmode.json',
                      repeat: true,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
