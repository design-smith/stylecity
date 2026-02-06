import 'package:flutter/material.dart';

/// Design token colors — aligned with StyleCity Figma variables.
/// Do not use raw hex elsewhere; reference these tokens.
class AppColors {
  AppColors._();

  // ——— Primary (brand green) ———
  static const Color primary100 = Color(0xFFF7FFEF);
  static const Color primary200 = Color(0xFFF6FFEC);
  static const Color primary300 = Color(0xFFD6E4C6);
  static const Color primary400 = Color(0xFFBCCBAC);
  static const Color primary500 = Color(0xFF7BAA9D);
  static const Color primary600 = Color(0xFF52786D);
  static const Color primary700 = Color(0xFF485D1A);

  // ——— Text (semantic text colors) ———
  static const Color text100 = Color(0xFFDFDEE4);
  static const Color text200 = Color(0xFFC6C5CD);
  static const Color text300 = Color(0xFFABAAB1);
  static const Color text400 = Color(0xFF89888E);
  static const Color text500 = Color(0xFF5E5D65);
  static const Color text600 = Color(0xFF454354);
  static const Color text700 = Color(0xFF302E43);
  static const Color text900 = Color(0xFF191632);

  // ——— Light (neutral light scale) ———
  static const Color light300 = Color(0xFFF8F8F8);
  static const Color light400 = Color(0xFFF6F6F6);
  static const Color light500 = Color(0xFFF4F4F4);
  static const Color light600 = Color(0xFFF2F2F2);
  static const Color light700 = Color(0xFFEFEFEF);
  static const Color light800 = Color(0xFFEDEDED);
  static const Color light900 = Color(0xFFEBEBEB);

  // ——— Dark (neutral dark scale) ———
  static const Color dark100 = Color(0xFFA2A6B1);
  static const Color dark400 = Color(0xFF626673);
  static const Color dark900 = Color(0xFF242731);

  // ——— Semantic ———
  static const Color red300 = Color(0xFFFD9782);
  static const Color red500 = Color(0xFFFB3030);
  static const Color red600 = Color(0xFFD72332);
  static const Color red900 = Color(0xFF78092F);

  static const Color green200 = Color(0xFFD6FCAA);
  static const Color green500 = Color(0xFF6BE42B);
  static const Color green600 = Color(0xFF4DC41F);

  static const Color yellow500 = Color(0xFFFFAB36);
  static const Color yellow600 = Color(0xFFDB8827);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  // ——— Social / brand palettes ———
  static const Color google1 = Color(0xFF34A853);
  static const Color google2 = Color(0xFF4285F4);
  static const Color google3 = Color(0xFFEA4335);
  static const Color google4 = Color(0xFFFBBC04);

  static const Color facebook1 = Color(0xFF1877F2);
  static const Color facebook2 = Color(0xFFFFFFFF);

  static const Color pinterest1 = Color(0xFFE60019);
  static const Color pinterest2 = Color(0xFFFFFFFF);

  static const Color twitter = Color(0xFF1DA1F2);

  // ——— Effect tokens (for shadows) ———
  static const Color softDropShadowColor = Color(0x0D191632);
  static const Color rebeccaPurpleDropShadowColor = Color(0x086155A6);
}
