import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';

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
            label: localizations.getString(emailMethod.labelKey),
            url: emailMethod.url,
            showCat: true,
          ),

          SizedBox(height: Spacing.md),

          ...links.map(
            (link) => Padding(
              padding: EdgeInsets.only(bottom: Spacing.md),
              child: ContactLinkPill(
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
  final String label;
  final String url;
  final bool showCat;

  const ContactLinkPill({
    super.key,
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

  IconData _getIcon(String label) {
    switch (label.toLowerCase()) {
      case 'email':
        return Icons.email_outlined;

      case 'linkedin':
        return Icons.business_center_outlined;

      case 'github':
        return Icons.code;

      default:
        return Icons.link;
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
                        Icon(
                          _getIcon(widget.label),
                          size: IconSizes.inline,
                          color: colors.primary,
                        ),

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
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: Transform.translate(
                offset: Offset(0, -(catSize * 0.72)),
                child: ExcludeSemantics(
                  child: SizedBox(
                    width: catSize,
                    height: catSize,
                    child: Transform.scale(
                      scale: 2.5,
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
          ),
      ],
    );
  }
}
