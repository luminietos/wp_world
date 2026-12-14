import 'package:flutter/material.dart';
import 'package:wp_world/utils/icon_sizes.dart';
import 'package:wp_world/theme/app_interactions.dart';

class AppIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String semanticsLabel;

  final Color iconColor;

  final Color hoverIconColor;
  final Color hoverBackgroundColor;

  final Color?
  borderColor; // only shown when focused or hovered; if null, no border is shown

  final double size;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticsLabel,
    required this.iconColor,
    required this.hoverIconColor,
    required this.hoverBackgroundColor,
    this.borderColor,
    this.size = IconSizes.inline,
  });

  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

class _AppIconButtonState extends State<AppIconButton> {
  bool _hovering = false;

  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.semanticsLabel,
      child: Focus(
        onFocusChange: (value) {
          setState(() {
            _focused = value;
          });
        },
        child: MouseRegion(
          cursor: widget.onPressed != null
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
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
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: _hovering
                    ? widget.hoverBackgroundColor
                    : Colors.transparent,

                border: _focused
                    ? Border.all(
                        color: AppInteractions.focusBorder.borderSide.color,
                        width: AppInteractions.focusBorderWidth,
                      )
                    : widget.borderColor != null
                    ? Border.all(color: widget.borderColor!, width: 1)
                    : null,
              ),

              child: Icon(
                widget.icon,
                size: widget.size,

                color: _hovering ? widget.hoverIconColor : widget.iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
