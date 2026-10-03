import 'package:flutter/material.dart';

/// MandiMitra — Spacing System
/// Predictable 4pt/8pt grid spacing scale.
class AppSpacing {
  AppSpacing._();

  /// 4px — Ultra tight padding/gaps
  static const double xs4 = 4.0;

  /// 8px — Tight padding/gaps
  static const double sm8 = 8.0;

  /// 12px — Medium-tight padding
  static const double md12 = 12.0;

  /// 16px — Standard component padding
  static const double lg16 = 16.0;

  /// 24px — Container padding & section spacing
  static const double xl24 = 24.0;

  /// 32px — Large section spacing
  static const double xxl32 = 32.0;

  /// 48px — Page layout spacing
  static const double xxxl48 = 48.0;

  /// 64px — Hero / Max section spacing
  static const double max64 = 64.0;

  // ── Pre-built EdgeInsets for convenience ──────────────────────────────────
  static const EdgeInsets paddingXS = EdgeInsets.all(xs4);
  static const EdgeInsets paddingSM = EdgeInsets.all(sm8);
  static const EdgeInsets paddingMD = EdgeInsets.all(md12);
  static const EdgeInsets paddingLG = EdgeInsets.all(lg16);
  static const EdgeInsets paddingXL = EdgeInsets.all(xl24);
  static const EdgeInsets paddingXXL = EdgeInsets.all(xxl32);

  static const EdgeInsets paddingScreenMobile = EdgeInsets.symmetric(horizontal: lg16, vertical: md12);
  static const EdgeInsets paddingScreenTablet = EdgeInsets.symmetric(horizontal: xl24, vertical: lg16);
  static const EdgeInsets paddingScreenDesktop = EdgeInsets.symmetric(horizontal: xxl32, vertical: xl24);
}
