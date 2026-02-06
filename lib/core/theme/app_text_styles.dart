import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design token typography — aligned with StyleCity Figma variables (Poppins).
/// Reference these tokens; do not hardcode font family or sizes in UI.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _poppins({
    required double fontSize,
    required FontWeight fontWeight,
    double? height,
    Color? color,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height ?? 1.0,
      letterSpacing: 0,
      color: color,
    );
  }

  // ——— Headings (Poppins) ———
  static TextStyle get headingH1Bold =>
      _poppins(fontSize: 34, fontWeight: FontWeight.w700);
  static TextStyle get headingH2Bold =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w700);
  static TextStyle get headingH2SemiBold =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w600);
  static TextStyle get headingH3Bold =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w700);
  static TextStyle get headingH3SemiBold =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w600);
  static TextStyle get headingH4Bold =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w600);
  static TextStyle get headingH4SemiBold =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w600);
  static TextStyle get headingH5Bold =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w700);
  static TextStyle get headingH5SemiBold =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w600);
  static TextStyle get headingH6SemiBold =>
      _poppins(fontSize: 16, fontWeight: FontWeight.w600);

  // ——— Text T1–T5 ———
  static TextStyle get textT1Regular =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w400);
  static TextStyle get textT1SemiBold =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w600);
  static TextStyle get textT2Regular =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle get textT2SemiBold =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w600);
  static TextStyle get textT2Medium =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w500);
  static TextStyle get textT3Regular =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w400);
  static TextStyle get textT3SemiBold =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w600);
  static TextStyle get textT3Medium =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w500);
  static TextStyle get textT3Bold =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w700);
  static TextStyle get textT4Regular =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w400);
  static TextStyle get textT4Medium =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w500);
  static TextStyle get textT5Regular =>
      _poppins(fontSize: 11, fontWeight: FontWeight.w400);
  static TextStyle get textT5SemiBold =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w600);

  // ——— Paragraphs ———
  static TextStyle get paragraphP1Regular => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 23 / 14,
      );
  static TextStyle get paragraphP2Regular => _poppins(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 21 / 13,
      );

  // ——— Link ———
  static TextStyle get linkT1RegularUnderline => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.0,
        letterSpacing: 0,
        decoration: TextDecoration.underline,
      );

  // ——— Theme text theme (Material slots mapped to tokens) ———
  static TextTheme textTheme(Color textColor) {
    return TextTheme(
      displayLarge: headingH1Bold.copyWith(color: textColor),
      displayMedium: headingH2Bold.copyWith(color: textColor),
      displaySmall: headingH3Bold.copyWith(color: textColor),
      headlineLarge: headingH2SemiBold.copyWith(color: textColor),
      headlineMedium: headingH3SemiBold.copyWith(color: textColor),
      headlineSmall: headingH4SemiBold.copyWith(color: textColor),
      titleLarge: headingH5SemiBold.copyWith(color: textColor),
      titleMedium: headingH6SemiBold.copyWith(color: textColor),
      titleSmall: textT2SemiBold.copyWith(color: textColor),
      bodyLarge: paragraphP1Regular.copyWith(color: textColor),
      bodyMedium: textT2Regular.copyWith(color: textColor),
      bodySmall: textT3Regular.copyWith(color: textColor),
      labelLarge: textT2Medium.copyWith(color: textColor),
      labelMedium: textT4Medium.copyWith(color: textColor),
      labelSmall: textT5SemiBold.copyWith(color: textColor),
    );
  }
}
