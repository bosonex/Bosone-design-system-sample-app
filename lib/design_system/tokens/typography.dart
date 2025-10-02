import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bosone Design System Typography Tokens
/// 
/// This file contains all typography tokens including font families,
/// font weights, font sizes, line heights, and text styles.
class BosoneTypography {
  BosoneTypography._();

  // ===== FONT FAMILIES (Updated to match your tokens) =====
  static const String primaryFontFamily = 'Mitr'; // Your primary font
  static const String secondaryFontFamily = 'Roboto Mono';
  static const String displayFontFamily = 'Mitr'; // Using Mitr for display as well

  // ===== FONT WEIGHTS =====
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;

  // ===== FONT SIZES =====
  static const double fontSize10 = 10.0;
  static const double fontSize12 = 12.0;
  static const double fontSize14 = 14.0;
  static const double fontSize16 = 16.0;
  static const double fontSize18 = 18.0;
  static const double fontSize20 = 20.0;
  static const double fontSize24 = 24.0;
  static const double fontSize28 = 28.0;
  static const double fontSize32 = 32.0;
  static const double fontSize36 = 36.0;
  static const double fontSize40 = 40.0;
  static const double fontSize48 = 48.0;
  static const double fontSize56 = 56.0;
  static const double fontSize64 = 64.0;
  static const double fontSize72 = 72.0;

  // ===== LINE HEIGHTS =====
  static const double lineHeight1 = 1.0;
  static const double lineHeight1_2 = 1.2;
  static const double lineHeight1_25 = 1.25;
  static const double lineHeight1_3 = 1.3;
  static const double lineHeight1_4 = 1.4;
  static const double lineHeight1_5 = 1.5;
  static const double lineHeight1_6 = 1.6;
  static const double lineHeight1_75 = 1.75;
  static const double lineHeight2 = 2.0;

  // ===== LETTER SPACING =====
  static const double letterSpacingTight = -0.025;
  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.025;
  static const double letterSpacingWider = 0.05;
  static const double letterSpacingWidest = 0.1;

  // ===== TEXT STYLES (Updated to match your tokens) =====
  
  // Display Styles (using Mitr font and your exact sizes)
  static TextStyle get display1 => GoogleFonts.mitr(
    fontSize: 57, // Your displayLarge fontSize
    fontWeight: regular, // Your displayLarge fontWeight (400)
    height: lineHeight1_2,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get display2 => GoogleFonts.mitr(
    fontSize: 45, // Your displayMedium fontSize
    fontWeight: regular, // Your displayMedium fontWeight (400)
    height: lineHeight1_2,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get display3 => GoogleFonts.mitr(
    fontSize: 36, // Your displaySmall fontSize
    fontWeight: regular, // Your displaySmall fontWeight (400)
    height: lineHeight1_25,
    letterSpacing: letterSpacingNormal,
  );

  // Heading Styles (using Mitr font and your exact sizes)
  static TextStyle get heading1 => GoogleFonts.mitr(
    fontSize: 32, // Your headlineLarge fontSize
    fontWeight: regular, // Your headlineLarge fontWeight (400)
    height: lineHeight1_25,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get heading2 => GoogleFonts.mitr(
    fontSize: 28, // Your headlineMedium fontSize
    fontWeight: regular, // Your headlineMedium fontWeight (400)
    height: lineHeight1_3,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get heading3 => GoogleFonts.mitr(
    fontSize: 24, // Your headlineSmall fontSize
    fontWeight: regular, // Your headlineSmall fontWeight (400)
    height: lineHeight1_3,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get heading4 => GoogleFonts.mitr(
    fontSize: 22, // Your titleLarge fontSize
    fontWeight: regular, // Your titleLarge fontWeight (400)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get heading5 => GoogleFonts.mitr(
    fontSize: 16, // Your titleMedium fontSize
    fontWeight: medium, // Your titleMedium fontWeight (500)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get heading6 => GoogleFonts.mitr(
    fontSize: 14, // Your titleSmall fontSize
    fontWeight: medium, // Your titleSmall fontWeight (500)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  // Body Text Styles (using Mitr font and your exact sizes)
  static TextStyle get bodyLarge => GoogleFonts.mitr(
    fontSize: 16, // Your bodyLarge fontSize
    fontWeight: regular, // Your bodyLarge fontWeight (400)
    height: lineHeight1_6,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get bodyMedium => GoogleFonts.mitr(
    fontSize: 14, // Your bodyMedium fontSize
    fontWeight: regular, // Your bodyMedium fontWeight (400)
    height: lineHeight1_6,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get bodySmall => GoogleFonts.mitr(
    fontSize: 12, // Your bodySmall fontSize
    fontWeight: regular, // Your bodySmall fontWeight (400)
    height: lineHeight1_5,
    letterSpacing: letterSpacingNormal,
  );

  // Label Styles (using Mitr font and your exact sizes)
  static TextStyle get labelLarge => GoogleFonts.mitr(
    fontSize: 14, // Your labelLarge fontSize
    fontWeight: medium, // Your labelLarge fontWeight (500)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get labelMedium => GoogleFonts.mitr(
    fontSize: 12, // Your labelMedium fontSize
    fontWeight: medium, // Your labelMedium fontWeight (500)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get labelSmall => GoogleFonts.mitr(
    fontSize: 11, // Your labelSmall fontSize
    fontWeight: medium, // Your labelSmall fontWeight (500)
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  // Subtitle Styles (for compatibility)
  static TextStyle get subtitle1 => GoogleFonts.mitr(
    fontSize: 16,
    fontWeight: medium,
    height: lineHeight1_5,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get subtitle2 => GoogleFonts.mitr(
    fontSize: 14,
    fontWeight: medium,
    height: lineHeight1_5,
    letterSpacing: letterSpacingNormal,
  );

  // Caption and Overline
  static TextStyle get caption => GoogleFonts.inter(
    fontSize: fontSize12,
    fontWeight: regular,
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get overline => GoogleFonts.inter(
    fontSize: fontSize10,
    fontWeight: medium,
    height: lineHeight1_4,
    letterSpacing: letterSpacingWidest,
  );

  // Code Styles
  static TextStyle get codeBlock => GoogleFonts.robotoMono(
    fontSize: fontSize14,
    fontWeight: regular,
    height: lineHeight1_5,
    letterSpacing: letterSpacingNormal,
  );

  static TextStyle get codeInline => GoogleFonts.robotoMono(
    fontSize: fontSize14,
    fontWeight: regular,
    height: lineHeight1_4,
    letterSpacing: letterSpacingNormal,
  );

  // Button Styles
  static TextStyle get buttonLarge => GoogleFonts.inter(
    fontSize: fontSize16,
    fontWeight: semiBold,
    height: lineHeight1_25,
    letterSpacing: letterSpacingWide,
  );

  static TextStyle get buttonMedium => GoogleFonts.inter(
    fontSize: fontSize14,
    fontWeight: semiBold,
    height: lineHeight1_25,
    letterSpacing: letterSpacingWide,
  );

  static TextStyle get buttonSmall => GoogleFonts.inter(
    fontSize: fontSize12,
    fontWeight: semiBold,
    height: lineHeight1_25,
    letterSpacing: letterSpacingWide,
  );

  // ===== TEXT STYLE COLLECTIONS FOR SHOWCASE =====
  static const List<TypographyToken> displayStyles = [
    TypographyToken('Display 1', 'display1', 'Large hero text for landing pages'),
    TypographyToken('Display 2', 'display2', 'Secondary hero text'),
    TypographyToken('Display 3', 'display3', 'Tertiary display text'),
  ];

  static const List<TypographyToken> headingStyles = [
    TypographyToken('Heading 1', 'heading1', 'Primary page headings'),
    TypographyToken('Heading 2', 'heading2', 'Section headings'),
    TypographyToken('Heading 3', 'heading3', 'Subsection headings'),
    TypographyToken('Heading 4', 'heading4', 'Component headings'),
    TypographyToken('Heading 5', 'heading5', 'Small headings'),
    TypographyToken('Heading 6', 'heading6', 'Smallest headings'),
  ];

  static const List<TypographyToken> bodyStyles = [
    TypographyToken('Subtitle 1', 'subtitle1', 'Large subtitle text'),
    TypographyToken('Subtitle 2', 'subtitle2', 'Medium subtitle text'),
    TypographyToken('Body Large', 'bodyLarge', 'Large body text for emphasis'),
    TypographyToken('Body Medium', 'bodyMedium', 'Default body text'),
    TypographyToken('Body Small', 'bodySmall', 'Small body text'),
  ];

  static const List<TypographyToken> labelStyles = [
    TypographyToken('Label Large', 'labelLarge', 'Large labels and form fields'),
    TypographyToken('Label Medium', 'labelMedium', 'Medium labels'),
    TypographyToken('Label Small', 'labelSmall', 'Small labels and tags'),
  ];

  static const List<TypographyToken> utilityStyles = [
    TypographyToken('Caption', 'caption', 'Image captions and footnotes'),
    TypographyToken('Overline', 'overline', 'Category labels and metadata'),
    TypographyToken('Code Block', 'codeBlock', 'Code blocks and snippets'),
    TypographyToken('Code Inline', 'codeInline', 'Inline code'),
  ];

  static const List<TypographyToken> buttonStyles = [
    TypographyToken('Button Large', 'buttonLarge', 'Large button text'),
    TypographyToken('Button Medium', 'buttonMedium', 'Medium button text'),
    TypographyToken('Button Small', 'buttonSmall', 'Small button text'),
  ];

  // ===== ALL TYPOGRAPHY STYLES =====
  static const Map<String, List<TypographyToken>> allStyles = {
    'Display': displayStyles,
    'Headings': headingStyles,
    'Body': bodyStyles,
    'Labels': labelStyles,
    'Utility': utilityStyles,
    'Buttons': buttonStyles,
  };

  // ===== HELPER METHOD TO GET TEXT STYLE BY NAME =====
  static TextStyle getTextStyle(String styleName) {
    switch (styleName) {
      case 'display1': return display1;
      case 'display2': return display2;
      case 'display3': return display3;
      case 'heading1': return heading1;
      case 'heading2': return heading2;
      case 'heading3': return heading3;
      case 'heading4': return heading4;
      case 'heading5': return heading5;
      case 'heading6': return heading6;
      case 'subtitle1': return subtitle1;
      case 'subtitle2': return subtitle2;
      case 'bodyLarge': return bodyLarge;
      case 'bodyMedium': return bodyMedium;
      case 'bodySmall': return bodySmall;
      case 'labelLarge': return labelLarge;
      case 'labelMedium': return labelMedium;
      case 'labelSmall': return labelSmall;
      case 'caption': return caption;
      case 'overline': return overline;
      case 'codeBlock': return codeBlock;
      case 'codeInline': return codeInline;
      case 'buttonLarge': return buttonLarge;
      case 'buttonMedium': return buttonMedium;
      case 'buttonSmall': return buttonSmall;
      default: return bodyMedium;
    }
  }
}

/// Typography token model for displaying text styles in the design system
class TypographyToken {
  final String name;
  final String styleName;
  final String description;
  
  const TypographyToken(this.name, this.styleName, this.description);
  
  TextStyle get textStyle => BosoneTypography.getTextStyle(styleName);
  
  String get fontFamily => textStyle.fontFamily ?? 'Default';
  double get fontSize => textStyle.fontSize ?? 16.0;
  FontWeight get fontWeight => textStyle.fontWeight ?? FontWeight.normal;
  double get height => textStyle.height ?? 1.0;
  double get letterSpacing => textStyle.letterSpacing ?? 0.0;
}
