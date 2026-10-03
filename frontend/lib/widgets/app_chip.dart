import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_spacing.dart';

enum AppChipStyle {
  primary,
  secondary,
  accent,
  success,
  warning,
  error,
  info,
  neutral,
  priceUp,
  priceDown,
}

/// MandiMitra — Reusable Chip / Badge component.
/// Theme-aware badge used for market trend status, verification, categories, and filters.
class AppChip extends StatelessWidget {
  final String label;
  final Widget? icon;
  final AppChipStyle style;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool compact;

  const AppChip({
    super.key,
    required this.label,
    this.icon,
    this.style = AppChipStyle.neutral,
    this.onTap,
    this.isSelected = false,
    this.compact = false,
  });

  /// Quick constructor for market price UP trend
  factory AppChip.priceUp({required String label, Widget? icon}) => AppChip(
        label: label,
        icon: icon ?? const Icon(Icons.trending_up, size: 14),
        style: AppChipStyle.priceUp,
      );

  /// Quick constructor for market price DOWN trend
  factory AppChip.priceDown({required String label, Widget? icon}) => AppChip(
        label: label,
        icon: icon ?? const Icon(Icons.trending_down, size: 14),
        style: AppChipStyle.priceDown,
      );

  /// Quick constructor for Verified Mandi badge
  factory AppChip.verified({String label = 'Verified'}) => AppChip(
        label: label,
        icon: const Icon(Icons.verified, size: 14),
        style: AppChipStyle.primary,
        compact: true,
      );

  @override
  Widget build(BuildContext context) {
    final colors = _getColors(context);

    // If icon color isn't explicitly set, default icon color to chip text color
    final iconWidget = icon is Icon
        ? Icon(
            (icon as Icon).icon,
            size: (icon as Icon).size,
            color: (icon as Icon).color ?? (isSelected ? colors.selectedText : colors.text),
          )
        : icon;

    final content = Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSpacing.sm8 : AppSpacing.md12,
        vertical: compact ? AppSpacing.xs4 : AppSpacing.sm8,
      ),
      decoration: BoxDecoration(
        color: isSelected ? colors.selectedBg : colors.bg,
        borderRadius: AppRadius.borderPill,
        border: Border.all(
          color: isSelected ? colors.selectedBorder : colors.border,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (iconWidget != null) ...[
            iconWidget,
            SizedBox(width: compact ? 4 : 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: isSelected ? colors.selectedText : colors.text,
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: AppRadius.borderPill,
        child: content,
      );
    }

    return content;
  }

  _ChipColorScheme _getColors(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      switch (style) {
        case AppChipStyle.primary:
          return const _ChipColorScheme(
            bg: AppColors.darkPrimaryContainer,
            border: Color(0x664CAF50),
            text: AppColors.darkPrimary,
            selectedBg: AppColors.darkPrimary,
            selectedBorder: AppColors.darkPrimary,
            selectedText: Color(0xFF0A220F),
          );
        case AppChipStyle.secondary:
          return const _ChipColorScheme(
            bg: AppColors.darkSuccessContainer,
            border: Color(0x6666BB6A),
            text: AppColors.darkSuccess,
            selectedBg: AppColors.darkSuccess,
            selectedBorder: AppColors.darkSuccess,
            selectedText: Colors.white,
          );
        case AppChipStyle.accent:
          return const _ChipColorScheme(
            bg: Color(0xFF382C10),
            border: Color(0x66F9A825),
            text: AppColors.accent,
            selectedBg: AppColors.accent,
            selectedBorder: AppColors.accent,
            selectedText: AppColors.onAccent,
          );
        case AppChipStyle.success:
        case AppChipStyle.priceUp:
          return const _ChipColorScheme(
            bg: AppColors.darkSuccessContainer,
            border: Color(0x6666BB6A),
            text: AppColors.darkPriceUp,
            selectedBg: AppColors.darkPriceUp,
            selectedBorder: AppColors.darkPriceUp,
            selectedText: Colors.white,
          );
        case AppChipStyle.warning:
          return const _ChipColorScheme(
            bg: AppColors.darkWarningContainer,
            border: Color(0x66FF9800),
            text: AppColors.darkWarning,
            selectedBg: AppColors.darkWarning,
            selectedBorder: AppColors.darkWarning,
            selectedText: Colors.white,
          );
        case AppChipStyle.error:
        case AppChipStyle.priceDown:
          return const _ChipColorScheme(
            bg: AppColors.darkErrorContainer,
            border: Color(0x66EF5350),
            text: AppColors.darkPriceDown,
            selectedBg: AppColors.darkPriceDown,
            selectedBorder: AppColors.darkPriceDown,
            selectedText: Colors.white,
          );
        case AppChipStyle.info:
          return const _ChipColorScheme(
            bg: AppColors.darkInfoContainer,
            border: Color(0x6629B6F6),
            text: AppColors.darkInfo,
            selectedBg: AppColors.darkInfo,
            selectedBorder: AppColors.darkInfo,
            selectedText: Colors.white,
          );
        case AppChipStyle.neutral:
          return const _ChipColorScheme(
            bg: AppColors.darkSurfaceVariant,
            border: AppColors.darkBorder,
            text: AppColors.darkTextSecondary,
            selectedBg: AppColors.darkPrimary,
            selectedBorder: AppColors.darkPrimary,
            selectedText: Color(0xFF0A220F),
          );
      }
    }

    switch (style) {
      case AppChipStyle.primary:
        return _ChipColorScheme(
          bg: AppColors.primaryContainer,
          border: AppColors.primary.withValues(alpha: 0.3),
          text: AppColors.primary,
          selectedBg: AppColors.primary,
          selectedBorder: AppColors.primary,
          selectedText: AppColors.onPrimary,
        );
      case AppChipStyle.secondary:
        return _ChipColorScheme(
          bg: AppColors.secondaryContainer,
          border: AppColors.secondary.withValues(alpha: 0.3),
          text: AppColors.secondary,
          selectedBg: AppColors.secondary,
          selectedBorder: AppColors.secondary,
          selectedText: AppColors.onSecondary,
        );
      case AppChipStyle.accent:
        return _ChipColorScheme(
          bg: AppColors.accentContainer,
          border: AppColors.accent.withValues(alpha: 0.4),
          text: AppColors.accentDark,
          selectedBg: AppColors.accent,
          selectedBorder: AppColors.accent,
          selectedText: AppColors.onAccent,
        );
      case AppChipStyle.success:
      case AppChipStyle.priceUp:
        return _ChipColorScheme(
          bg: AppColors.successContainer,
          border: AppColors.success.withValues(alpha: 0.3),
          text: AppColors.success,
          selectedBg: AppColors.success,
          selectedBorder: AppColors.success,
          selectedText: AppColors.onSuccess,
        );
      case AppChipStyle.warning:
        return _ChipColorScheme(
          bg: AppColors.warningContainer,
          border: AppColors.warning.withValues(alpha: 0.4),
          text: AppColors.warning,
          selectedBg: AppColors.warning,
          selectedBorder: AppColors.warning,
          selectedText: AppColors.onWarning,
        );
      case AppChipStyle.error:
      case AppChipStyle.priceDown:
        return _ChipColorScheme(
          bg: AppColors.errorContainer,
          border: AppColors.error.withValues(alpha: 0.3),
          text: AppColors.error,
          selectedBg: AppColors.error,
          selectedBorder: AppColors.error,
          selectedText: AppColors.onError,
        );
      case AppChipStyle.info:
        return _ChipColorScheme(
          bg: AppColors.infoContainer,
          border: AppColors.info.withValues(alpha: 0.3),
          text: AppColors.info,
          selectedBg: AppColors.info,
          selectedBorder: AppColors.info,
          selectedText: AppColors.onInfo,
        );
      case AppChipStyle.neutral:
        return _ChipColorScheme(
          bg: AppColors.surfaceVariant,
          border: AppColors.border,
          text: AppColors.textSecondary,
          selectedBg: AppColors.primary,
          selectedBorder: AppColors.primary,
          selectedText: AppColors.onPrimary,
        );
    }
  }
}

class _ChipColorScheme {
  final Color bg;
  final Color border;
  final Color text;
  final Color selectedBg;
  final Color selectedBorder;
  final Color selectedText;

  const _ChipColorScheme({
    required this.bg,
    required this.border,
    required this.text,
    required this.selectedBg,
    required this.selectedBorder,
    required this.selectedText,
  });
}
