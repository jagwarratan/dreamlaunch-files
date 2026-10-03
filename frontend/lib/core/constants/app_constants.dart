// MandiMitra — Application Constants
// Shared values used across the entire application.
// Do NOT place mandi/crop/price business data here — that belongs in the data layer.

class AppConstants {
  AppConstants._();

  // ── Application identity ─────────────────────────────────────────────────
  static const String appName = 'MandiMitra';
  static const String appTagline = 'Know the Market. Sell Smarter.';
  static const String appVersion = '0.1.0';
  static const String appDataMode = 'Demo — Simulated Data';

  // ── Demo disclaimer ───────────────────────────────────────────────────────
  static const String demoDisclaimer =
      'This is an SIH prototype using simulated/demo market data. '
      'It is not live mandi data.';

  // ── API ───────────────────────────────────────────────────────────────────
  /// Base URL for the local FastAPI development server.
  /// Will be overridden with the deployed URL before SIH demo.
  static const String apiBaseUrl = 'http://localhost:8000';

  // ── Responsive breakpoints (logical pixels) ───────────────────────────────
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  // ── Common dimensions ─────────────────────────────────────────────────────
  static const double cardBorderRadius = 16;
  static const double buttonBorderRadius = 12;
  static const double inputBorderRadius = 12;

  static const double spacingXS = 4;
  static const double spacingSM = 8;
  static const double spacingMD = 16;
  static const double spacingLG = 24;
  static const double spacingXL = 32;
  static const double spacingXXL = 48;

  static const double cardPadding = 16;
  static const double screenPadding = 16;
  static const double screenPaddingDesktop = 32;

  // ── Animation ─────────────────────────────────────────────────────────────
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 350);
}
