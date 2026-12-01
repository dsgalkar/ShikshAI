import 'package:flutter/material.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';
import 'package:google_fonts/google_fonts.dart';

import 'shiksh_tokens.dart';

/// Canonical Material & `LlmChatViewStyle` theme builder implementing `DESIGN.md`.
class AppTheme {
  const AppTheme._();

  static ThemeData light({bool useGoogleFonts = true}) {
    const t = ShikshTokens.canonical;

    final baseBodyTheme = useGoogleFonts
        ? GoogleFonts.anekDevanagariTextTheme()
        : Typography.englishLike2021.apply(fontFamily: 'sans-serif');

    TextStyle displayStyle({
      required double size,
      required double height,
      required FontWeight weight,
      double letterSpacing = -0.015,
    }) {
      final base = TextStyle(
        fontSize: size,
        height: height / size,
        fontWeight: weight,
        letterSpacing: size * letterSpacing,
        color: t.inkPrimary,
      );
      return useGoogleFonts
          ? GoogleFonts.notoSerifDevanagari(textStyle: base)
          : base;
    }

    TextStyle bodyStyle({
      required double size,
      required double height,
      FontWeight weight = FontWeight.w400,
      Color? color,
    }) {
      final base = TextStyle(
        fontSize: size,
        height: height / size,
        fontWeight: weight,
        color: color ?? t.inkPrimary,
      );
      return useGoogleFonts
          ? GoogleFonts.anekDevanagari(textStyle: base)
          : base;
    }

    final textTheme = baseBodyTheme.copyWith(
      displayLarge: displayStyle(size: 28, height: 36, weight: FontWeight.w700),
      headlineMedium: displayStyle(size: 22, height: 30, weight: FontWeight.w600),
      titleLarge: displayStyle(size: 19, height: 26, weight: FontWeight.w600),
      titleMedium: bodyStyle(size: 16, height: 24, weight: FontWeight.w600),
      bodyLarge: bodyStyle(size: 15.5, height: 25),
      bodyMedium: bodyStyle(size: 14, height: 21, color: t.inkSecondary),
      labelLarge: bodyStyle(size: 13.5, height: 18, weight: FontWeight.w600),
    );

    final colorScheme = ColorScheme.light(
      primary: t.tealPrimary,
      onPrimary: Colors.white,
      secondary: t.saffronAccent,
      onSecondary: Colors.white,
      surface: t.paperGround,
      onSurface: t.inkPrimary,
      surfaceContainerHighest: t.surfaceRecessed,
      outline: t.inkHairline,
      error: t.errorInk,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: t.paperGround,
      textTheme: textTheme,
      extensions: const [t],
      dividerColor: t.inkHairline,
      focusColor: t.tealPrimary.withValues(alpha: 0.14),
      cardTheme: CardThemeData(
        color: t.surfaceElevated,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ShikshRadii.lg),
          side: BorderSide(color: t.inkHairline),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.tealPrimary,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ShikshRadii.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.inkPrimary,
          backgroundColor: t.surfaceElevated,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          side: BorderSide(color: t.inkHairline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ShikshRadii.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.surfaceElevated,
        hintStyle: textTheme.bodyMedium?.copyWith(color: t.inkSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
          borderSide: BorderSide(color: t.inkHairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
          borderSide: BorderSide(color: t.inkHairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
          borderSide: BorderSide(color: t.tealPrimary, width: 2),
        ),
      ),
    );
  }

  /// Styles `flutter_ai_toolkit`'s [LlmChatView] strictly with `DESIGN.md` tokens.
  static LlmChatViewStyle chatViewStyle(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return LlmChatViewStyle(
      backgroundColor: t.surfaceElevated,
      progressIndicatorColor: t.tealPrimary,
      menuColor: t.surfaceElevated,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      messageSpacing: 14,
      userMessageStyle: UserMessageStyle(
        textStyle: textTheme.bodyLarge?.copyWith(color: t.inkPrimary),
        decoration: BoxDecoration(
          color: t.tealTint,
          borderRadius: BorderRadius.circular(ShikshRadii.md),
          border: Border.all(color: t.tealPrimary.withValues(alpha: 0.25)),
        ),
      ),
      llmMessageStyle: LlmMessageStyle(
        icon: Icons.auto_stories_outlined,
        iconColor: Colors.white,
        iconDecoration: BoxDecoration(
          color: t.tealPrimary,
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
        ),
        decoration: BoxDecoration(
          color: t.paperGround,
          borderRadius: BorderRadius.circular(ShikshRadii.md),
          border: Border.all(color: t.inkHairline),
        ),
      ),
      chatInputStyle: ChatInputStyle(
        backgroundColor: t.surfaceElevated,
        textStyle: textTheme.bodyLarge,
        hintStyle: textTheme.bodyMedium?.copyWith(color: t.inkSecondary),
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(ShikshRadii.md),
          border: Border.all(color: t.inkHairline),
        ),
      ),
      suggestionStyle: SuggestionStyle(
        textStyle: textTheme.bodyMedium?.copyWith(
          color: t.inkPrimary,
          fontWeight: FontWeight.w500,
        ),
        decoration: BoxDecoration(
          color: t.surfaceRecessed,
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
          border: Border.all(color: t.inkHairline),
        ),
      ),
      submitButtonStyle: ActionButtonStyle(
        iconColor: Colors.white,
        iconDecoration: BoxDecoration(
          color: t.tealPrimary,
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
        ),
      ),
    );
  }
}
