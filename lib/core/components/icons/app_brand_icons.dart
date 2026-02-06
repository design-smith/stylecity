import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Social / flag / payment icon placeholders (Figma node 42-303).
/// Replace with exported SVG or image assets when available from Figma.
class AppBrandIcons {
  AppBrandIcons._();

  /// Social media — uses brand colors from design tokens; display as colored box + initial.
  static Widget social(SocialBrand brand, {double size = 24}) {
    final (color, label) = switch (brand) {
      SocialBrand.facebook => (AppColors.facebook1, 'f'),
      SocialBrand.google => (AppColors.google2, 'G'),
      SocialBrand.twitter => (AppColors.twitter, '𝕏'),
      SocialBrand.pinterest => (AppColors.pinterest1, 'P'),
      SocialBrand.instagram => (const Color(0xFFE4405F), 'IG'),
      SocialBrand.messenger => (AppColors.facebook1, 'M'),
    };
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.2),
      ),
      child: Text(
        label,
        style: AppTextStyles.textT5SemiBold.copyWith(
          color: AppColors.white,
          fontSize: size * 0.5,
        ),
      ),
    );
  }

  /// Flag placeholder — replace with flag asset (e.g. Vietnam).
  static Widget flag({double size = 24}) {
    return Container(
      width: size * 1.5,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.red500,
        borderRadius: BorderRadius.circular(2),
      ),
      alignment: Alignment.center,
      child: Text(
        'VN',
        style: AppTextStyles.textT5SemiBold.copyWith(
          color: AppColors.yellow500,
          fontSize: size * 0.4,
        ),
      ),
    );
  }

  /// Payment method placeholder — replace with brand assets (PayPal, Visa, Mastercard).
  static Widget payment(PaymentBrand brand, {double size = 32}) {
    final (color, label) = switch (brand) {
      PaymentBrand.paypal => (const Color(0xFF003087), 'PayPal'),
      PaymentBrand.mastercard => (AppColors.red500, 'MC'),
      PaymentBrand.visa => (const Color(0xFF1A1F71), 'VISA'),
      PaymentBrand.card => (AppColors.dark900, 'VISA'),
    };
    return Container(
      width: size * 1.6,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppTextStyles.textT5SemiBold.copyWith(
          color: AppColors.white,
          fontSize: size * 0.35,
        ),
      ),
    );
  }
}

enum SocialBrand { facebook, google, twitter, pinterest, instagram, messenger }

enum PaymentBrand { paypal, mastercard, visa, card }
