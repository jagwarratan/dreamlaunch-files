import 'package:flutter/material.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_shadows.dart';
import '../core/theme/app_spacing.dart';

/// MandiMitra — Reusable Interactive Card Container.
/// Responsive, theme-aware, and supports hover state transitions for Web/Desktop.
class AppCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool enableHover;
  final double? width;
  final double? height;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.enableHover = true,
    this.width,
    this.height,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isInteractive = widget.onTap != null;
    final isHovering = widget.enableHover && _isHovered;
    final colorScheme = Theme.of(context).colorScheme;

    final defaultBg = colorScheme.surface;
    final hoverBg = colorScheme.surfaceContainerHighest;

    final defaultBorder = colorScheme.outline;
    final hoverBorder = colorScheme.primary;

    final cardContent = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: widget.width,
      height: widget.height,
      padding: widget.padding ?? AppSpacing.paddingLG,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? (isHovering ? hoverBg : defaultBg),
        borderRadius: AppRadius.borderLG,
        border: Border.all(
          color: widget.borderColor ?? (isHovering ? hoverBorder : defaultBorder),
          width: isHovering ? 1.5 : 1.0,
        ),
        boxShadow: isHovering ? AppShadows.cardHover : AppShadows.card,
      ),
      child: widget.child,
    );

    if (!isInteractive) {
      return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: cardContent,
      );
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: cardContent,
      ),
    );
  }
}
