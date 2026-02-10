import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Typography catalog — showcases all typography styles from StyleCity Figma design.
/// Displays Headings (H1-H6) and Text styles (T1-T5) with all weight variants.
class TypographyCatalogScreen extends StatelessWidget {
  const TypographyCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Typography',
              style: AppTextStyles.textT5Regular.copyWith(color: AppColors.text500),
            ),
            const SizedBox(height: 2),
            Text(
              'UrbanSalon - Booking app UI kit',
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 80,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Font section
            Text(
              'Font',
              style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
            ),
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text700),
                children: [
                  const TextSpan(text: 'This UI kit uses Poppins font. Poppins is Google Fonts and you can get it from '),
                  TextSpan(
                    text: 'https://fonts.google.com',
                    style: AppTextStyles.textT3Regular.copyWith(
                      color: AppColors.primary500,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Heading section
            Text(
              'Heading',
              style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
            ),
            const SizedBox(height: 24),

            // Table header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.light600,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 120, child: _TableHeader(title: 'Style name')),
                  const SizedBox(width: 80, child: _TableHeader(title: 'Font size')),
                  const SizedBox(width: 100, child: _TableHeader(title: 'Line Height')),
                  const Expanded(child: _TableHeader(title: 'Sample')),
                ],
              ),
            ),

            // Heading rows
            _buildHeadingRows(),

            const SizedBox(height: 48),

            // Text section
            Text(
              'Text',
              style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
            ),
            const SizedBox(height: 24),

            // Table header for text
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.light600,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 120, child: _TableHeader(title: 'Style name')),
                  const SizedBox(width: 80, child: _TableHeader(title: 'Font size')),
                  const SizedBox(width: 100, child: _TableHeader(title: 'Line Height')),
                  const Expanded(child: _TableHeader(title: 'Sample')),
                ],
              ),
            ),

            // Text rows
            _buildTextRows(),

            const SizedBox(height: 48),

            // Paragraphs section
            Text(
              'Paragraphs',
              style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
            ),
            const SizedBox(height: 24),

            // Table header for paragraphs
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.light600,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 120, child: _TableHeader(title: 'Style name')),
                  const SizedBox(width: 80, child: _TableHeader(title: 'Font size')),
                  const SizedBox(width: 100, child: _TableHeader(title: 'Line Height')),
                  const Expanded(child: _TableHeader(title: 'Sample')),
                ],
              ),
            ),

            // Paragraph rows
            _buildParagraphRows(),

            const SizedBox(height: 48),

            // Link section
            Text(
              'Link',
              style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
            ),
            const SizedBox(height: 24),

            // Table header for links
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.light600,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 140, child: _TableHeader(title: 'Style name')),
                  const SizedBox(width: 80, child: _TableHeader(title: 'Font size')),
                  const SizedBox(width: 100, child: _TableHeader(title: 'Line Height')),
                  const Expanded(child: _TableHeader(title: 'Sample')),
                ],
              ),
            ),

            // Link rows
            _buildLinkRows(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeadingRows() {
    final headings = [
      // H1
      _TypeRow('H1 - Bold', '34px', '51px(auto)', AppTextStyles.headingH1Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H1 - Semibold', '34px', '51px(auto)', AppTextStyles.headingH1SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H1 - Medium', '34px', '51px(auto)', AppTextStyles.headingH1Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H1 - Regular', '34px', '51px(auto)', AppTextStyles.headingH1Regular, 'What is Lorem Ipsum?'),
      
      // H2
      _TypeRow('H2 - Bold', '30px', '45px(auto)', AppTextStyles.headingH2Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H2 - Semibold', '30px', '45px(auto)', AppTextStyles.headingH2SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H2 - Medium', '30px', '45px(auto)', AppTextStyles.headingH2Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H2 - Regular', '30px', '45px(auto)', AppTextStyles.headingH2Regular, 'What is Lorem Ipsum?'),
      
      // H3
      _TypeRow('H3 - Bold', '24px', '36px(auto)', AppTextStyles.headingH3Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H3 - Semibold', '24px', '36px(auto)', AppTextStyles.headingH3SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H3 - Medium', '24px', '36px(auto)', AppTextStyles.headingH3Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H3 - Regular', '24px', '36px(auto)', AppTextStyles.headingH3Regular, 'What is Lorem Ipsum?'),
      
      // H4
      _TypeRow('H4 - Bold', '20px', '30px(auto)', AppTextStyles.headingH4Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H4 - Semibold', '20px', '30px(auto)', AppTextStyles.headingH4SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H4 - Medium', '20px', '30px(auto)', AppTextStyles.headingH4Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H4 - Regular', '20px', '30px(auto)', AppTextStyles.headingH4Regular, 'What is Lorem Ipsum?'),
      
      // H5
      _TypeRow('H5 - Bold', '17px', '25.5px(auto)', AppTextStyles.headingH5Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H5 - Semibold', '17px', '25.5px(auto)', AppTextStyles.headingH5SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H5 - Medium', '17px', '25.5px(auto)', AppTextStyles.headingH5Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H5 - Regular', '17px', '25.5px(auto)', AppTextStyles.headingH5Regular, 'What is Lorem Ipsum?'),
      
      // H6
      _TypeRow('H6 - Bold', '16px', '24px(auto)', AppTextStyles.headingH6Bold, 'What is Lorem Ipsum?'),
      _TypeRow('H6 - Semibold', '16px', '24px(auto)', AppTextStyles.headingH6SemiBold, 'What is Lorem Ipsum?'),
      _TypeRow('H6 - Medium', '16px', '24px(auto)', AppTextStyles.headingH6Medium, 'What is Lorem Ipsum?'),
      _TypeRow('H6 - Regular', '16px', '24px(auto)', AppTextStyles.headingH6Regular, 'What is Lorem Ipsum?'),
    ];

    return Column(
      children: headings.map((row) => row).toList(),
    );
  }

  Widget _buildTextRows() {
    final textStyles = [
      // T1
      _TypeRow('T1 - Bold', '15px', '22.5px(auto)', AppTextStyles.textT1Bold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T1 - Semibold', '15px', '22.5px(auto)', AppTextStyles.textT1SemiBold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T1 - Medium', '15px', '22.5px(auto)', AppTextStyles.textT1Medium, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T1 - Regular', '15px', '22.5px(auto)', AppTextStyles.textT1Regular, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      
      // T2
      _TypeRow('T2 - Bold', '14px', '21px(auto)', AppTextStyles.textT2Bold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T2 - Semibold', '14px', '21px(auto)', AppTextStyles.textT2SemiBold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T2 - Medium', '14px', '21px(auto)', AppTextStyles.textT2Medium, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T2 - Regular', '14px', '21px(auto)', AppTextStyles.textT2Regular, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      
      // T3
      _TypeRow('T3 - Bold', '13px', '19.5px(auto)', AppTextStyles.textT3Bold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T3 - Semibold', '13px', '19.5px(auto)', AppTextStyles.textT3SemiBold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T3 - Medium', '13px', '19.5px(auto)', AppTextStyles.textT3Medium, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T3 - Regular', '13px', '19.5px(auto)', AppTextStyles.textT3Regular, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      
      // T4
      _TypeRow('T4 - Bold', '12px', '18px(auto)', AppTextStyles.textT4Bold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T4 - Semibold', '12px', '18px(auto)', AppTextStyles.textT4SemiBold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T4 - Medium', '12px', '18px(auto)', AppTextStyles.textT4Medium, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T4 - Regular', '12px', '18px(auto)', AppTextStyles.textT4Regular, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      
      // T5
      _TypeRow('T5 - Bold', '11px', '16.5px(auto)', AppTextStyles.textT5Bold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T5 - Semibold', '11px', '16.5px(auto)', AppTextStyles.textT5SemiBold, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T5 - Medium', '11px', '16.5px(auto)', AppTextStyles.textT5Medium, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
      _TypeRow('T5 - Regular', '11px', '16.5px(auto)', AppTextStyles.textT5Regular, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
    ];

    return Column(
      children: textStyles.map((row) => row).toList(),
    );
  }

  Widget _buildParagraphRows() {
    final paragraphText = 'Lorem ipsum is simply dummy text of the printing and typesetting industry. Lorem ipsum has been the industry\'s standard dummy text ever since the 1500s.';

    final paragraphs = [
      // P1
      _TypeRow('P1 - Bold', '14px', '23px', AppTextStyles.paragraphP1Bold, paragraphText),
      _TypeRow('P1 - Semibold', '14px', '23px', AppTextStyles.paragraphP1SemiBold, paragraphText),
      _TypeRow('P1 - Medium', '14px', '23px', AppTextStyles.paragraphP1Medium, paragraphText),
      _TypeRow('P1 - Regular', '14px', '23px', AppTextStyles.paragraphP1Regular, paragraphText),

      // P2
      _TypeRow('P2 - Bold', '13px', '21px', AppTextStyles.paragraphP2Bold, paragraphText),
      _TypeRow('P2 - Semibold', '13px', '21px', AppTextStyles.paragraphP2SemiBold, paragraphText),
      _TypeRow('P2 - Medium', '13px', '21px', AppTextStyles.paragraphP2Medium, paragraphText),
      _TypeRow('P2 - Regular', '13px', '21px', AppTextStyles.paragraphP2Regular, paragraphText),

      // P3
      _TypeRow('P3 - Bold', '12px', '20px', AppTextStyles.paragraphP3Bold, paragraphText),
      _TypeRow('P3 - Semibold', '12px', '20px', AppTextStyles.paragraphP3SemiBold, paragraphText),
      _TypeRow('P3 - Medium', '12px', '20px', AppTextStyles.paragraphP3Medium, paragraphText),
      _TypeRow('P3 - Regular', '12px', '20px', AppTextStyles.paragraphP3Regular, paragraphText),
    ];

    return Column(
      children: paragraphs.map((row) => row).toList(),
    );
  }

  Widget _buildLinkRows() {
    final linkText = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.';

    final links = [
      _TypeRow('T1 - Bold-Underline', '14px', '21px(auto)', AppTextStyles.linkT1BoldUnderline, linkText),
      _TypeRow('T1 - Semibold-Underline', '14px', '21px(auto)', AppTextStyles.linkT1SemiBoldUnderline, linkText),
      _TypeRow('T1 - Medium-Underline', '14px', '21px(auto)', AppTextStyles.linkT1MediumUnderline, linkText),
      _TypeRow('T1 - Regular-Underline', '14px', '21px(auto)', AppTextStyles.linkT1RegularUnderline, linkText),
    ];

    return Column(
      children: links.map((row) => row).toList(),
    );
  }
}

/// Table header cell widget.
class _TableHeader extends StatelessWidget {
  const _TableHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.textT4Medium.copyWith(color: AppColors.text700),
    );
  }
}

/// Typography row widget showing style name, size, line height, and sample text.
class _TypeRow extends StatelessWidget {
  const _TypeRow(
    this.styleName,
    this.fontSize,
    this.lineHeight,
    this.textStyle,
    this.sampleText,
  );

  final String styleName;
  final String fontSize;
  final String lineHeight;
  final TextStyle textStyle;
  final String sampleText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.light700, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              styleName,
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text700),
            ),
          ),
          SizedBox(
            width: 80,
            child: Text(
              fontSize,
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text700),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(
              lineHeight,
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text700),
            ),
          ),
          Expanded(
            child: Text(
              sampleText,
              style: textStyle.copyWith(color: AppColors.text900),
            ),
          ),
        ],
      ),
    );
  }
}
