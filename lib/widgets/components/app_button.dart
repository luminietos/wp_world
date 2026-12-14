// REUSABLE, THEME-AWARE BUTTON COMPONENT
// variants: primary, secondary

import 'package:flutter/material.dart';
import 'package:wp_world/theme/app_interactions.dart';
import 'package:wp_world/utils/spacing.dart';
import 'package:wp_world/utils/icon_sizes.dart';

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool fullWidth;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.fullWidth = false,
    this.isLoading = false, // if true, shows a loading spinner instead of label
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovering = false;

  bool _focused = false;

  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final textTheme = Theme.of(context).textTheme;

    final disabled = widget.onPressed == null;

    //
    // TAG VARIANT
    //
    if (widget.variant == AppButtonVariant.tag) {
      return Semantics(
        button: true,
        label: widget.label,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: Spacing.md,
            vertical: Spacing.sm,
          ),
          decoration: BoxDecoration(
            color: colors.onSurface,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            widget.label,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.surface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    //
    // PRIMARY / SECONDARY
    //
    final fgColor = disabled
        ? colors.onSurface.withOpacity(0.35)
        : colors.onSurface;

    final bgColor = colors.surface;

    final borderColor = _focused
        ? AppInteractions.focusBorder.borderSide.color
        : colors.onSurface;

    Border border;

    if (widget.variant == AppButtonVariant.secondary) {
      //
      // SOCIAL BUTTONS
      //
      border = Border(
        top: BorderSide(color: borderColor, width: _pressed ? 2 : 1),
        left: BorderSide(color: borderColor, width: 2),
        right: BorderSide(color: borderColor, width: 2),
        bottom: BorderSide(color: borderColor, width: _pressed ? 1 : 6),
      );
    } else {
      //
      // PRIMARY BUTTONS
      //
      if (_pressed) {
        border = Border.all(color: borderColor, width: 1);
      } else if (_hovering) {
        border = Border(
          top: BorderSide(color: borderColor, width: 1),
          left: BorderSide(color: borderColor, width: 1),
          right: BorderSide(color: borderColor, width: 1),
          bottom: BorderSide(color: borderColor, width: 2),
        );
      } else {
        border = Border(
          top: BorderSide(color: borderColor, width: 1),
          left: BorderSide(color: borderColor, width: 1),
          right: BorderSide(color: borderColor, width: 1),
          bottom: BorderSide(color: borderColor, width: 4),
        );
      }
    }

    return Semantics(
      button: true,
      enabled: !disabled,
      label: widget.label,
      child: Focus(
        onFocusChange: (value) {
          setState(() {
            _focused = value;
          });
        },
        child: MouseRegion(
          cursor: disabled
              ? SystemMouseCursors.basic
              : SystemMouseCursors.click,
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
            onTapDown: disabled
                ? null
                : (_) {
                    setState(() {
                      _pressed = true;
                    });
                  },
            onTapUp: disabled
                ? null
                : (_) {
                    setState(() {
                      _pressed = false;
                    });
                  },
            onTapCancel: () {
              setState(() {
                _pressed = false;
              });
            },
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeOut,
              width: widget.fullWidth ? double.infinity : null,
              padding: EdgeInsets.symmetric(
                vertical: Spacing.md,
                horizontal: Spacing.lg,
              ),
              decoration: BoxDecoration(
                color: bgColor,
                border: border,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: widget.fullWidth
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                mainAxisAlignment: widget.fullWidth
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  if (widget.isLoading)
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fgColor,
                      ),
                    )
                  else ...[
                    Text(
                      widget.label,
                      style: textTheme.bodyLarge?.copyWith(
                        color: fgColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    if (widget.icon != null) ...[
                      SizedBox(width: Spacing.sm),
                      Icon(widget.icon, size: IconSizes.inline, color: fgColor),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum AppButtonVariant { primary, secondary, tag }
