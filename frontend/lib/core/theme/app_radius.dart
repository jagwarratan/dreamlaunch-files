import 'package:flutter/material.dart';

/// MandiMitra — Border Radius System
class AppRadius {
  AppRadius._();

  /// 4px — Micro elements (tooltips, small badges)
  static const double xs4 = 4.0;

  /// 8px — Small controls (chips, small inputs, tags)
  static const double sm8 = 8.0;

  /// 12px — Standard buttons, text fields, small cards
  static const double md12 = 12.0;

  /// 16px — Standard cards & containers
  static const double lg16 = 16.0;

  /// 20px — Large cards & modal bottom sheets
  static const double xl20 = 20.0;

  /// 24px — Dialogs & feature hero containers
  static const double xxl24 = 24.0;

  /// 50px — Pill buttons & circular badges
  static const double pill = 50.0;

  // ── Pre-built BorderRadius ───────────────────────────────────────────────
  static final BorderRadius borderXS = BorderRadius.circular(xs4);
  static final BorderRadius borderSM = BorderRadius.circular(sm8);
  static final BorderRadius borderMD = BorderRadius.circular(md12);
  static final BorderRadius borderLG = BorderRadius.circular(lg16);
  static final BorderRadius borderXL = BorderRadius.circular(xl20);
  static final BorderRadius borderXXL = BorderRadius.circular(xxl24);
  static final BorderRadius borderPill = BorderRadius.circular(pill);
}
