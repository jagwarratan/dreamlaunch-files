import 'package:flutter/material.dart';

/// MandiMitra — Semantic Color System
/// Modern, clean, professional, agriculture-inspired color palette for Light and Dark modes.
class AppColors {
  AppColors._();

  // ── Brand Primary Colors ────────────────────────────────────────────────
  /// Deep Forest Green — Primary brand identity for Light Mode
  static const Color primary = Color(0xFF1B6B3A);
  static const Color primaryDark = Color(0xFF124A27);
  static const Color primaryLight = Color(0xFF2E7D32);
  static const Color primaryContainer = Color(0xFFE8F5E9);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF0E3B1F);

  // ── Brand Secondary Colors ──────────────────────────────────────────────
  /// Fresh Emerald — Supporting agricultural accent
  static const Color secondary = Color(0xFF2E7D32);
  static const Color secondaryContainer = Color(0xFFD0F0D5);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF0A3311);

  // ── Brand Accent / Warm Highlight ───────────────────────────────────────
  /// Warm Golden Amber — Crop harvest indicator / CTAs
  static const Color accent = Color(0xFFF9A825);
  static const Color accentDark = Color(0xFFC77700);
  static const Color accentLight = Color(0xFFFFF8E1);
  static const Color accentContainer = Color(0xFFFFF3C4);
  static const Color onAccent = Color(0xFF1A1A1A);

  // ── Neutral & Surface (Light Mode) ──────────────────────────────────────
  static const Color background = Color(0xFFF7F9F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F1);
  static const Color surfaceHover = Color(0xFFEBF2EB);
  static const Color border = Color(0xFFE0E7E0);
  static const Color borderFocused = Color(0xFF1B6B3A);
  static const Color divider = Color(0xFFEEEEEE);

  // ── Neutral & Surface (Dark Mode) ───────────────────────────────────────
  static const Color darkBackground = Color(0xFF101812);
  static const Color darkSurface = Color(0xFF18241B);
  static const Color darkSurfaceVariant = Color(0xFF202F24);
  static const Color darkSurfaceHover = Color(0xFF293B2E);
  static const Color darkBorder = Color(0xFF2C3E31);
  static const Color darkBorderFocused = Color(0xFF4CAF50);
  static const Color darkDivider = Color(0xFF243327);

  // ── Brand Primary Colors (Dark Mode) ────────────────────────────────────
  static const Color darkPrimary = Color(0xFF4CAF50);
  static const Color darkPrimaryContainer = Color(0xFF1B3822);
  static const Color darkOnPrimaryContainer = Color(0xFFE8F5E9);

  // ── Text Hierarchy (Light Mode) ─────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textMuted = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ── Text Hierarchy (Dark Mode) ──────────────────────────────────────────
  static const Color darkTextPrimary = Color(0xFFF0F5F1);
  static const Color darkTextSecondary = Color(0xFFA2B5A6);
  static const Color darkTextMuted = Color(0xFF728576);
  static const Color darkTextHint = Color(0xFF526356);
  static const Color darkTextDisabled = Color(0xFF3F4E43);

  // ── Semantic Status Colors ──────────────────────────────────────────────
  static const Color success = Color(0xFF2E7D32);
  static const Color successContainer = Color(0xFFE8F5E9);
  static const Color onSuccess = Color(0xFFFFFFFF);

  static const Color darkSuccess = Color(0xFF66BB6A);
  static const Color darkSuccessContainer = Color(0xFF1B3A21);

  static const Color warning = Color(0xFFE65100);
  static const Color warningContainer = Color(0xFFFFF3E0);
  static const Color onWarning = Color(0xFFFFFFFF);

  static const Color darkWarning = Color(0xFFFF9800);
  static const Color darkWarningContainer = Color(0xFF3E2714);

  static const Color error = Color(0xFFD32F2F);
  static const Color errorContainer = Color(0xFFFFEBEE);
  static const Color onError = Color(0xFFFFFFFF);

  static const Color darkError = Color(0xFFEF5350);
  static const Color darkErrorContainer = Color(0xFF3E1A1A);

  static const Color info = Color(0xFF0288D1);
  static const Color infoContainer = Color(0xFFE1F5FE);
  static const Color onInfo = Color(0xFFFFFFFF);

  static const Color darkInfo = Color(0xFF29B6F6);
  static const Color darkInfoContainer = Color(0xFF142B38);

  // ── Mandi Price Trend Indicators ────────────────────────────────────────
  static const Color priceUp = Color(0xFF2E7D32);
  static const Color priceDown = Color(0xFFD32F2F);
  static const Color priceStable = Color(0xFF757575);

  static const Color darkPriceUp = Color(0xFF66BB6A);
  static const Color darkPriceDown = Color(0xFFEF5350);
  static const Color darkPriceStable = Color(0xFFA2B5A6);
}
