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

  // ——— Headings (Poppins) - Complete set with Bold, Semibold, Medium, Regular ———
  // H1 - 34px / 51px line height (1.5)
  static TextStyle get headingH1Bold =>
      _poppins(fontSize: 34, fontWeight: FontWeight.w700, height: 51 / 34);
  static TextStyle get headingH1SemiBold =>
      _poppins(fontSize: 34, fontWeight: FontWeight.w600, height: 51 / 34);
  static TextStyle get headingH1Medium =>
      _poppins(fontSize: 34, fontWeight: FontWeight.w500, height: 51 / 34);
  static TextStyle get headingH1Regular =>
      _poppins(fontSize: 34, fontWeight: FontWeight.w400, height: 51 / 34);

  // H2 - 30px / 45px line height (1.5)
  static TextStyle get headingH2Bold =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w700, height: 45 / 30);
  static TextStyle get headingH2SemiBold =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w600, height: 45 / 30);
  static TextStyle get headingH2Medium =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w500, height: 45 / 30);
  static TextStyle get headingH2Regular =>
      _poppins(fontSize: 30, fontWeight: FontWeight.w400, height: 45 / 30);

  // H3 - 24px / 36px line height (1.5)
  static TextStyle get headingH3Bold =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w700, height: 36 / 24);
  static TextStyle get headingH3SemiBold =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w600, height: 36 / 24);
  static TextStyle get headingH3Medium =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w500, height: 36 / 24);
  static TextStyle get headingH3Regular =>
      _poppins(fontSize: 24, fontWeight: FontWeight.w400, height: 36 / 24);

  // H4 - 20px / 30px line height (1.5)
  static TextStyle get headingH4Bold =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w700, height: 30 / 20);
  static TextStyle get headingH4SemiBold =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w600, height: 30 / 20);
  static TextStyle get headingH4Medium =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w500, height: 30 / 20);
  static TextStyle get headingH4Regular =>
      _poppins(fontSize: 20, fontWeight: FontWeight.w400, height: 30 / 20);

  // H5 - 17px / 25.5px line height (1.5)
  static TextStyle get headingH5Bold =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w700, height: 25.5 / 17);
  static TextStyle get headingH5SemiBold =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w600, height: 25.5 / 17);
  static TextStyle get headingH5Medium =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w500, height: 25.5 / 17);
  static TextStyle get headingH5Regular =>
      _poppins(fontSize: 17, fontWeight: FontWeight.w400, height: 25.5 / 17);

  // H6 - 16px / 24px line height (1.5)
  static TextStyle get headingH6Bold =>
      _poppins(fontSize: 16, fontWeight: FontWeight.w700, height: 24 / 16);
  static TextStyle get headingH6SemiBold =>
      _poppins(fontSize: 16, fontWeight: FontWeight.w600, height: 24 / 16);
  static TextStyle get headingH6Medium =>
      _poppins(fontSize: 16, fontWeight: FontWeight.w500, height: 24 / 16);
  static TextStyle get headingH6Regular =>
      _poppins(fontSize: 16, fontWeight: FontWeight.w400, height: 24 / 16);

  // ——— Text T1–T5 - Complete set with Bold, Semibold, Medium, Regular ———
  // T1 - 15px / 22.5px line height (1.5)
  static TextStyle get textT1Bold =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w700, height: 22.5 / 15);
  static TextStyle get textT1SemiBold =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w600, height: 22.5 / 15);
  static TextStyle get textT1Medium =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w500, height: 22.5 / 15);
  static TextStyle get textT1Regular =>
      _poppins(fontSize: 15, fontWeight: FontWeight.w400, height: 22.5 / 15);

  // T2 - 14px / 21px line height (1.5)
  static TextStyle get textT2Bold =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w700, height: 21 / 14);
  static TextStyle get textT2SemiBold =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w600, height: 21 / 14);
  static TextStyle get textT2Medium =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w500, height: 21 / 14);
  static TextStyle get textT2Regular =>
      _poppins(fontSize: 14, fontWeight: FontWeight.w400, height: 21 / 14);

  // T3 - 13px / 19.5px line height (1.5)
  static TextStyle get textT3Bold =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w700, height: 19.5 / 13);
  static TextStyle get textT3SemiBold =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w600, height: 19.5 / 13);
  static TextStyle get textT3Medium =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w500, height: 19.5 / 13);
  static TextStyle get textT3Regular =>
      _poppins(fontSize: 13, fontWeight: FontWeight.w400, height: 19.5 / 13);

  // T4 - 12px / 18px line height (1.5)
  static TextStyle get textT4Bold =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w700, height: 18 / 12);
  static TextStyle get textT4SemiBold =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w600, height: 18 / 12);
  static TextStyle get textT4Medium =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w500, height: 18 / 12);
  static TextStyle get textT4Regular =>
      _poppins(fontSize: 12, fontWeight: FontWeight.w400, height: 18 / 12);

  // T5 - 11px / 16.5px line height (1.5)
  static TextStyle get textT5Bold =>
      _poppins(fontSize: 11, fontWeight: FontWeight.w700, height: 16.5 / 11);
  static TextStyle get textT5SemiBold =>
      _poppins(fontSize: 11, fontWeight: FontWeight.w600, height: 16.5 / 11);
  static TextStyle get textT5Medium =>
      _poppins(fontSize: 11, fontWeight: FontWeight.w500, height: 16.5 / 11);
  static TextStyle get textT5Regular =>
      _poppins(fontSize: 11, fontWeight: FontWeight.w400, height: 16.5 / 11);

  // ——— Paragraphs - Complete set with Bold, Semibold, Medium, Regular ———
  // P1 - 14px / 23px line height
  static TextStyle get paragraphP1Bold => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 23 / 14,
      );
  static TextStyle get paragraphP1SemiBold => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 23 / 14,
      );
  static TextStyle get paragraphP1Medium => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 23 / 14,
      );
  static TextStyle get paragraphP1Regular => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 23 / 14,
      );

  // P2 - 13px / 21px line height
  static TextStyle get paragraphP2Bold => _poppins(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        height: 21 / 13,
      );
  static TextStyle get paragraphP2SemiBold => _poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        height: 21 / 13,
      );
  static TextStyle get paragraphP2Medium => _poppins(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 21 / 13,
      );
  static TextStyle get paragraphP2Regular => _poppins(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 21 / 13,
      );

  // P3 - 12px / 20px line height
  static TextStyle get paragraphP3Bold => _poppins(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 20 / 12,
      );
  static TextStyle get paragraphP3SemiBold => _poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 20 / 12,
      );
  static TextStyle get paragraphP3Medium => _poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 20 / 12,
      );
  static TextStyle get paragraphP3Regular => _poppins(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 20 / 12,
      );

  // ——— Link - T1 size with underline, all weights ———
  // Link T1 - 14px / 21px line height with underline
  static TextStyle get linkT1BoldUnderline => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 21 / 14,
      ).copyWith(decoration: TextDecoration.underline);

  static TextStyle get linkT1SemiBoldUnderline => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 21 / 14,
      ).copyWith(decoration: TextDecoration.underline);

  static TextStyle get linkT1MediumUnderline => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 21 / 14,
      ).copyWith(decoration: TextDecoration.underline);

  static TextStyle get linkT1RegularUnderline => _poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 21 / 14,
      ).copyWith(decoration: TextDecoration.underline);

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
