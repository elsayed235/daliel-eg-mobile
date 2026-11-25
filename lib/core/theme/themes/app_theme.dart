import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

/// Shared radius / spacing scale for the redesign.
class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 14; // inputs, small tiles
  static const double lg = 18; // list rows, small cards
  static const double xl = 24; // cards, sheets
  static const double pill = 100; // buttons, chips, search, nav bar

  static const double inputHeight = 48;
  static const double buttonHeight = 48;
}

abstract class AppTheme {
  /// IBM Plex Sans Arabic is kept on purpose: it is bundled (no network font
  /// fetch on first launch), has excellent Arabic + Latin coverage, and its
  /// neutral, humanist shapes read well for dense directory data (names,
  /// phone numbers, addresses).
  static var fontFamily = "IBMPlexSansArabic";
  static var arabicFontFamily = "IBMPlexSansArabic";

  ThemeData get theme;

  ColorScheme get colorScheme;

  static ThemeData build({
    required AppColors colors,
    required ColorScheme colorScheme,
    required SystemUiOverlayStyle overlay,
  }) {
    final c = colors;
    final shape = const StadiumBorder();
    final buttonText = TextStyle(fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w600);

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      brightness: colorScheme.brightness,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      splashFactory: InkRipple.splashFactory,
      highlightColor: c.primary.withOpacity(0.04),
      splashColor: c.primary.withOpacity(0.08),
      dividerColor: c.borderColor,
      dividerTheme: DividerThemeData(color: c.borderColor, thickness: 1, space: 1),
      unselectedWidgetColor: c.grey,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: AppPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        systemOverlayStyle: overlay,
        iconTheme: IconThemeData(color: c.ink, size: 22),
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: c.ink,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith(
          (s) => s.contains(MaterialState.selected) ? c.primary : c.grey,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        side: BorderSide(color: c.grey, width: 1.4),
        fillColor: MaterialStateProperty.resolveWith(
          (s) => s.contains(MaterialState.selected) ? c.primary : Colors.transparent,
        ),
        checkColor: MaterialStateProperty.all(Colors.white),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.all(Colors.white),
        trackColor: MaterialStateProperty.resolveWith(
          (s) => s.contains(MaterialState.selected) ? c.primary : c.disableGray,
        ),
        trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.primary,
        linearTrackColor: c.primarySoft,
        circularTrackColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        hintStyle: TextStyle(fontFamily: fontFamily, color: c.grey, fontSize: 14),
        labelStyle: TextStyle(fontFamily: fontFamily, color: c.textColor, fontSize: 14),
        errorStyle: TextStyle(fontFamily: fontFamily, color: c.error, fontSize: 12, height: 1.2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.borderColor, width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.primary, width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.error),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: c.disableGray,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(64, AppRadius.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(64, AppRadius.buttonHeight),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          side: BorderSide(color: c.borderColor),
          minimumSize: const Size(64, AppRadius.buttonHeight),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      // Kept filled for backwards compatibility: many screens use TextButton
      // as their primary filled button with white text.
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: MaterialStateProperty.resolveWith(
            (s) => s.contains(MaterialState.disabled) ? c.grey : Colors.white,
          ),
          backgroundColor: MaterialStateProperty.resolveWith(
            (s) => s.contains(MaterialState.disabled) ? c.disableGray : c.primary,
          ),
          overlayColor: MaterialStateProperty.all(Colors.white.withOpacity(0.12)),
          padding: MaterialStateProperty.all(const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          shape: MaterialStateProperty.all(shape),
          textStyle: MaterialStateProperty.all(buttonText),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: c.greyWhite,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl + 4)),
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.inverseSurface,
        secondarySelectedColor: c.inverseSurface,
        side: BorderSide(color: c.borderColor),
        showCheckmark: false,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        labelStyle: TextStyle(fontFamily: fontFamily, fontSize: 13, color: c.ink),
        secondaryLabelStyle: TextStyle(fontFamily: fontFamily, fontSize: 13, color: c.onInverseSurface, fontWeight: FontWeight.w600),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.ink,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        contentTextStyle: TextStyle(fontFamily: fontFamily, color: Colors.white, fontSize: 14),
      ),
      cupertinoOverrideTheme: CupertinoThemeData(primaryColor: c.primary),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.primary,
        selectionColor: c.primary.withOpacity(0.25),
        selectionHandleColor: c.primary,
      ),
    );
  }
}
