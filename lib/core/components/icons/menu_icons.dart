import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Custom SVG menu icons extracted from Figma design
/// These are the EXACT icons provided in the Figma design, not Material Design replacements
class MenuIcons {
  MenuIcons._();

  static Widget homeSolid({double size = 20, Color? color}) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(
        _homeSolidSvg,
        colorFilter: ColorFilter.mode(
          color ?? AppColors.text900,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  static Widget locationSolid({double size = 20, Color? color}) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(
        _locationSolidSvg,
        colorFilter: ColorFilter.mode(
          color ?? AppColors.text200,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  static Widget calendarSolid({double size = 20, Color? color}) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(
        _calendarSolidSvg,
        colorFilter: ColorFilter.mode(
          color ?? AppColors.text200,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  static Widget chatSolid({double size = 20, Color? color}) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(
        _chatSolidSvg,
        colorFilter: ColorFilter.mode(
          color ?? AppColors.text200,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  static Widget personSolid({double size = 20, Color? color}) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(
        _personSolidSvg,
        colorFilter: ColorFilter.mode(
          color ?? AppColors.text200,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  // SVG code extracted directly from Figma design (viewBox: 0 0 20 20)
  static const String _homeSolidSvg = '''
<svg viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path fill-rule="evenodd" clip-rule="evenodd" d="M8.84499 0.17554C8.54406 -0.0585133 8.12268 -0.0585133 7.82175 0.17554L0.321754 6.00887C-0.0415349 6.29143 -0.10698 6.81499 0.175578 7.17828C0.458136 7.54157 0.9817 7.60702 1.34499 7.32446L1.66667 7.07427V13.8333C1.66667 14.9379 2.5621 15.8333 3.66667 15.8333H13C14.1046 15.8333 15 14.9379 15 13.8333V7.09313C15 7.0868 15 7.08046 14.9999 7.07414L15.3218 7.32446C15.685 7.60702 16.2086 7.54157 16.4912 7.17828C16.7737 6.81499 16.7083 6.29143 16.345 6.00887L8.84499 0.17554Z" fill="currentColor"/>
</svg>
''';

  static const String _locationSolidSvg = '''
<svg viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M15.8332 7.72723C15.8332 12.595 12.0701 16.4854 10.5888 17.8282C10.2493 18.1359 9.75033 18.1359 9.41089 17.8282C7.92961 16.4854 4.1665 12.595 4.1665 7.72723C4.1665 4.69693 5.98942 1.66663 9.99984 1.66663C14.0103 1.66663 15.8332 4.69693 15.8332 7.72723Z" fill="currentColor"/>
</svg>
''';

  static const String _calendarSolidSvg = '''
<svg viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M2.5 7.50008C2.5 5.65913 3.99238 4.16675 5.83333 4.16675H14.1667C16.0076 4.16675 17.5 5.65913 17.5 7.50008V14.1667C17.5 16.0077 16.0076 17.5001 14.1667 17.5001H5.83333C3.99238 17.5001 2.5 16.0077 2.5 14.1667V7.50008Z" fill="currentColor"/>
  <path d="M6.6665 3.33337V5.00004" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M13.3335 3.33337V5.00004" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const String _chatSolidSvg = '''
<svg viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M10.0001 3C5.58905 3 2.00006 6.14 2.00006 10C2.00006 11.582 2.60406 13.1 3.71306 14.32L2.12106 16.174C1.99306 16.322 1.96406 16.531 2.04606 16.708C2.12706 16.886 2.30506 17 2.50006 17H10.0001C14.411 17 18 13.86 18 10C18 6.14 14.411 3 10.0001 3ZM6.00005 11C5.44805 11 5.00005 10.552 5.00005 10C5.00005 9.448 5.44805 9 6.00005 9C6.55205 9 7.00005 9.448 7.00005 10C7.00005 10.552 6.55205 11 6.00005 11ZM10.0001 11C9.44805 11 9.00005 10.552 9.00005 10C9.00005 9.448 9.44805 9 10.0001 9C10.5521 9 11.0001 9.448 11.0001 10C11.0001 10.552 10.5521 11 10.0001 11ZM14.0001 11C13.4481 11 13.0001 10.552 13.0001 10C13.0001 9.448 13.4481 9 14.0001 9C14.5521 9 15 9.448 15 10C15 10.552 14.5521 11 14.0001 11Z" fill="currentColor"/>
</svg>
''';

  static const String _personSolidSvg = '''
<svg viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M10 6.58325C11.3807 6.58325 12.5 5.46367 12.5 4.08325C12.5 2.70284 11.3807 1.58325 10 1.58325C8.61875 1.58325 7.5 2.70284 7.5 4.08325C7.5 5.46367 8.61875 6.58325 10 6.58325Z" fill="currentColor"/>
  <path d="M10 11.0834C8.25 11.0834 3.875 11.9584 3 14.5834C3.875 17.2084 7.375 18.0834 10 18.0834C12.625 18.0834 16.125 17.2084 17 14.5834C16.125 11.9584 11.75 11.0834 10 11.0834Z" fill="currentColor"/>
</svg>
''';
}
