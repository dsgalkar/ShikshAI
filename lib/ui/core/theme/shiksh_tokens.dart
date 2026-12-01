import 'package:flutter/material.dart';

/// Fixed visual tokens derived strictly from `DESIGN.md`.
@immutable
class ShikshTokens extends ThemeExtension<ShikshTokens> {
  const ShikshTokens({
    required this.paperGround,
    required this.surfaceElevated,
    required this.surfaceRecessed,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkHairline,
    required this.tealPrimary,
    required this.tealTint,
    required this.saffronAccent,
    required this.saffronTint,
    required this.saffronInk,
    required this.successInk,
    required this.successTint,
    required this.successBorder,
    required this.warningInk,
    required this.warningTint,
    required this.warningBorder,
    required this.errorInk,
    required this.errorTint,
    required this.errorBorder,
  });

  static const canonical = ShikshTokens(
    paperGround: Color(0xFFFBF9F3),
    surfaceElevated: Color(0xFFFFFFFF),
    surfaceRecessed: Color(0xFFF3EFE6),
    inkPrimary: Color(0xFF16302B),
    inkSecondary: Color(0xFF4E5D58),
    inkHairline: Color(0xFFDDD6C7),
    tealPrimary: Color(0xFF0F766E),
    tealTint: Color(0xFFE6F4F1),
    saffronAccent: Color(0xFFC2410C),
    saffronTint: Color(0xFFFEF3C7),
    saffronInk: Color(0xFF7C2D12),
    successInk: Color(0xFF15803D),
    successTint: Color(0xFFDCFCE7),
    successBorder: Color(0xFF86EFAC),
    warningInk: Color(0xFFB45309),
    warningTint: Color(0xFFFEF3C7),
    warningBorder: Color(0xFFFCD34D),
    errorInk: Color(0xFFB91C1C),
    errorTint: Color(0xFFFEE2E2),
    errorBorder: Color(0xFFFCA5A5),
  );

  final Color paperGround;
  final Color surfaceElevated;
  final Color surfaceRecessed;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkHairline;
  final Color tealPrimary;
  final Color tealTint;
  final Color saffronAccent;
  final Color saffronTint;
  final Color saffronInk;
  final Color successInk;
  final Color successTint;
  final Color successBorder;
  final Color warningInk;
  final Color warningTint;
  final Color warningBorder;
  final Color errorInk;
  final Color errorTint;
  final Color errorBorder;

  static ShikshTokens of(BuildContext context) =>
      Theme.of(context).extension<ShikshTokens>() ?? canonical;

  @override
  ShikshTokens copyWith({
    Color? paperGround,
    Color? surfaceElevated,
    Color? surfaceRecessed,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkHairline,
    Color? tealPrimary,
    Color? tealTint,
    Color? saffronAccent,
    Color? saffronTint,
    Color? saffronInk,
    Color? successInk,
    Color? successTint,
    Color? successBorder,
    Color? warningInk,
    Color? warningTint,
    Color? warningBorder,
    Color? errorInk,
    Color? errorTint,
    Color? errorBorder,
  }) {
    return ShikshTokens(
      paperGround: paperGround ?? this.paperGround,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceRecessed: surfaceRecessed ?? this.surfaceRecessed,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkHairline: inkHairline ?? this.inkHairline,
      tealPrimary: tealPrimary ?? this.tealPrimary,
      tealTint: tealTint ?? this.tealTint,
      saffronAccent: saffronAccent ?? this.saffronAccent,
      saffronTint: saffronTint ?? this.saffronTint,
      saffronInk: saffronInk ?? this.saffronInk,
      successInk: successInk ?? this.successInk,
      successTint: successTint ?? this.successTint,
      successBorder: successBorder ?? this.successBorder,
      warningInk: warningInk ?? this.warningInk,
      warningTint: warningTint ?? this.warningTint,
      warningBorder: warningBorder ?? this.warningBorder,
      errorInk: errorInk ?? this.errorInk,
      errorTint: errorTint ?? this.errorTint,
      errorBorder: errorBorder ?? this.errorBorder,
    );
  }

  @override
  ShikshTokens lerp(ThemeExtension<ShikshTokens>? other, double t) {
    if (other is! ShikshTokens) return this;
    return ShikshTokens(
      paperGround: Color.lerp(paperGround, other.paperGround, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceRecessed: Color.lerp(surfaceRecessed, other.surfaceRecessed, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkHairline: Color.lerp(inkHairline, other.inkHairline, t)!,
      tealPrimary: Color.lerp(tealPrimary, other.tealPrimary, t)!,
      tealTint: Color.lerp(tealTint, other.tealTint, t)!,
      saffronAccent: Color.lerp(saffronAccent, other.saffronAccent, t)!,
      saffronTint: Color.lerp(saffronTint, other.saffronTint, t)!,
      saffronInk: Color.lerp(saffronInk, other.saffronInk, t)!,
      successInk: Color.lerp(successInk, other.successInk, t)!,
      successTint: Color.lerp(successTint, other.successTint, t)!,
      successBorder: Color.lerp(successBorder, other.successBorder, t)!,
      warningInk: Color.lerp(warningInk, other.warningInk, t)!,
      warningTint: Color.lerp(warningTint, other.warningTint, t)!,
      warningBorder: Color.lerp(warningBorder, other.warningBorder, t)!,
      errorInk: Color.lerp(errorInk, other.errorInk, t)!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
      errorBorder: Color.lerp(errorBorder, other.errorBorder, t)!,
    );
  }
}

/// Fixed 8dp spacing tokens from `DESIGN.md`.
abstract final class ShikshSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double base = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Purpose-bound border radius tokens from `DESIGN.md`.
abstract final class ShikshRadii {
  static const double sm = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}
