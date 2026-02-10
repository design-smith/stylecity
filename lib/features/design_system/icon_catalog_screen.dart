import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Icon Catalog Screen — Design system showcase for all app icons
class IconCatalogScreen extends StatelessWidget {
  const IconCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          'Icons',
          style: AppTextStyles.headingH3SemiBold.copyWith(color: AppColors.text900),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.text900),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Stroke icons', AppIcons.strokeAll, false),
            const SizedBox(height: 40),
            _buildSection('Solid icons', AppIcons.solidAll, true),
            const SizedBox(height: 40),
            _buildSocialMediaSection(),
            const SizedBox(height: 40),
            _buildFlagSection(),
            const SizedBox(height: 40),
            _buildPaymentSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<IconData> icons, bool isSolid) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 24,
          runSpacing: 24,
          children: icons.map((icon) => _buildIconItem(icon, isSolid)).toList(),
        ),
      ],
    );
  }

  Widget _buildIconItem(IconData icon, bool isSolid) {
    return SizedBox(
      width: 32,
      height: 32,
      child: Icon(
        icon,
        size: 24,
        color: isSolid ? AppColors.text900 : AppColors.text900,
      ),
    );
  }

  Widget _buildSocialMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social media icons',
          style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildSocialIcon(Icons.facebook, AppColors.facebook1),
            _buildSocialIcon(Icons.g_mobiledata, AppColors.google2),
            _buildSocialIcon(Icons.chat, AppColors.twitter), // Twitter
            _buildSocialIcon(Icons.favorite, AppColors.pinterest1), // Pinterest (red heart)
            _buildSocialIcon(Icons.camera_alt, const Color(0xFFE1306C)), // Instagram
            _buildSocialIcon(Icons.message, AppColors.facebook1), // Messenger
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 24,
        color: AppColors.white,
      ),
    );
  }

  Widget _buildFlagSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Flag icons',
          style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 16),
        // Placeholder for flag icons
        Container(
          width: 40,
          height: 30,
          decoration: BoxDecoration(
            color: AppColors.red500,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment icons',
          style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildPaymentCard('PayPal', const Color(0xFF0070BA)),
            _buildPaymentCard('Mastercard', const Color(0xFFEB001B)),
            _buildPaymentCard('Visa', const Color(0xFF1A1F71)),
          ],
        ),
        const SizedBox(height: 16),
        // Dark payment card
        Container(
          width: 200,
          height: 120,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.text900,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildPaymentLogo('PayPal', const Color(0xFF0070BA)),
              _buildPaymentLogo('Visa', const Color(0xFF1A1F71)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentCard(String name, Color color) {
    return Container(
      width: 60,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        name,
        style: AppTextStyles.textT5Regular.copyWith(color: AppColors.white),
      ),
    );
  }

  Widget _buildPaymentLogo(String name, Color color) {
    return Container(
      width: 50,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        name,
        style: AppTextStyles.textT5Regular.copyWith(color: color, fontSize: 8),
      ),
    );
  }
}
