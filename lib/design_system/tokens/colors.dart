import 'package:flutter/material.dart';

/// Bosone Design System Color Tokens
/// 
/// This file contains all color tokens used throughout the design system.
/// Colors are organized by semantic meaning and usage context.
class BosoneColors {
  BosoneColors._();

  // ===== PRIMARY COLORS (Updated to match your tokens) =====
  static const Color primary50 = Color(0xFFE8F5F2);
  static const Color primary100 = Color(0xFFD1EBE5);
  static const Color primary200 = Color(0xFFA3D7CB);
  static const Color primary300 = Color(0xFF74AA9C); // Your primary color
  static const Color primary400 = Color(0xFF5F9B8D);
  static const Color primary500 = Color(0xFF74AA9C); // Main brand color - your primary
  static const Color primary600 = Color(0xFF5D887C);
  static const Color primary700 = Color(0xFF46665D);
  static const Color primary800 = Color(0xFF2F443E);
  static const Color primary900 = Color(0xFF17221F);

  // ===== SECONDARY COLORS (Updated to match your tokens) =====
  static const Color secondary50 = Color(0xFFEBF2FF);
  static const Color secondary100 = Color(0xFFD7E5FF);
  static const Color secondary200 = Color(0xFFAFCBFF);
  static const Color secondary300 = Color(0xFF87B1FF);
  static const Color secondary400 = Color(0xFF5F97FF);
  static const Color secondary500 = Color(0xFF3977F3); // Your secondary color
  static const Color secondary600 = Color(0xFF2D5FC2);
  static const Color secondary700 = Color(0xFF224791);
  static const Color secondary800 = Color(0xFF162F61);
  static const Color secondary900 = Color(0xFF0B1730);

  // ===== NEUTRAL COLORS =====
  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral50 = Color(0xFFFAFAFA);
  static const Color neutral100 = Color(0xFFF5F5F5);
  static const Color neutral200 = Color(0xFFE5E5E5);
  static const Color neutral300 = Color(0xFFD4D4D4);
  static const Color neutral400 = Color(0xFFA3A3A3);
  static const Color neutral500 = Color(0xFF737373);
  static const Color neutral600 = Color(0xFF525252);
  static const Color neutral700 = Color(0xFF404040);
  static const Color neutral800 = Color(0xFF262626);
  static const Color neutral900 = Color(0xFF171717);
  static const Color neutral950 = Color(0xFF0A0A0A);

  // ===== SUCCESS COLORS =====
  static const Color success50 = Color(0xFFF0FDF4);
  static const Color success100 = Color(0xFFDCFCE7);
  static const Color success200 = Color(0xFFBBF7D0);
  static const Color success300 = Color(0xFF86EFAC);
  static const Color success400 = Color(0xFF4ADE80);
  static const Color success500 = Color(0xFF22C55E);
  static const Color success600 = Color(0xFF16A34A);
  static const Color success700 = Color(0xFF15803D);
  static const Color success800 = Color(0xFF166534);
  static const Color success900 = Color(0xFF14532D);

  // ===== WARNING COLORS =====
  static const Color warning50 = Color(0xFFFFFBEB);
  static const Color warning100 = Color(0xFFFEF3C7);
  static const Color warning200 = Color(0xFFFDE68A);
  static const Color warning300 = Color(0xFFFCD34D);
  static const Color warning400 = Color(0xFFFBBF24);
  static const Color warning500 = Color(0xFFF59E0B);
  static const Color warning600 = Color(0xFFD97706);
  static const Color warning700 = Color(0xFFB45309);
  static const Color warning800 = Color(0xFF92400E);
  static const Color warning900 = Color(0xFF78350F);

  // ===== ERROR COLORS (Updated to match your tokens) =====
  static const Color error50 = Color(0xFFFEF2F2);
  static const Color error100 = Color(0xFFFEE2E2);
  static const Color error200 = Color(0xFFFECACA);
  static const Color error300 = Color(0xFFFCA5A5);
  static const Color error400 = Color(0xFFF87171);
  static const Color error500 = Color(0xFFB3261E); // Your light error color
  static const Color error600 = Color(0xFFDC2626);
  static const Color error700 = Color(0xFFB91C1C);
  static const Color error800 = Color(0xFF991B1B);
  static const Color error900 = Color(0xFF7F1D1D);
  
  // Dark theme error
  static const Color errorDark = Color(0xFFCF6679); // Your dark error color

  // ===== INFO COLORS =====
  static const Color info50 = Color(0xFFEFF6FF);
  static const Color info100 = Color(0xFFDBEAFE);
  static const Color info200 = Color(0xFFBFDBFE);
  static const Color info300 = Color(0xFF93C5FD);
  static const Color info400 = Color(0xFF60A5FA);
  static const Color info500 = Color(0xFF3B82F6);
  static const Color info600 = Color(0xFF2563EB);
  static const Color info700 = Color(0xFF1D4ED8);
  static const Color info800 = Color(0xFF1E40AF);
  static const Color info900 = Color(0xFF1E3A8A);

  // ===== SEMANTIC COLOR MAPPINGS (Updated to match your tokens) =====
  
  // Light Theme Colors
  static const Color lightBackground = Color(0xFFFFFFFF); // Your light background
  static const Color lightOnBackground = Color(0xFF1C1C1E); // Your light onBackground
  static const Color lightSurface = Color(0xFFF5F5F5); // Your light surface
  static const Color lightOnSurface = Color(0xFF1C1C1E); // Your light onSurface
  
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF121212); // Your dark background
  static const Color darkOnBackground = Color(0xFFE3E3E3); // Your dark onBackground
  static const Color darkSurface = Color(0xFF1E1E1E); // Your dark surface
  static const Color darkOnSurface = Color(0xFFE3E3E3); // Your dark onSurface
  
  // Text Colors (Light Theme)
  static const Color textPrimary = lightOnBackground;
  static const Color textSecondary = neutral600;
  static const Color textTertiary = neutral500;
  static const Color textDisabled = neutral400;
  static const Color textInverse = neutral0;
  static const Color textOnPrimary = neutral0;
  static const Color textOnSecondary = neutral0;
  
  // Background Colors (Light Theme)
  static const Color backgroundPrimary = lightBackground;
  static const Color backgroundSecondary = lightSurface;
  static const Color backgroundTertiary = neutral100;
  static const Color backgroundDisabled = neutral200;
  static const Color backgroundOverlay = Color(0x80000000);
  
  // Border Colors
  static const Color borderPrimary = neutral300;
  static const Color borderSecondary = neutral200;
  static const Color borderFocus = primary500;
  static const Color borderError = error500;
  static const Color borderSuccess = success500;
  static const Color borderWarning = warning500;
  
  // Surface Colors (Light Theme)
  static const Color surfacePrimary = lightBackground;
  static const Color surfaceSecondary = lightSurface;
  static const Color surfaceElevated = lightBackground;
  static const Color surfaceInverse = neutral900;

  // ===== COLOR PALETTES FOR SHOWCASE =====
  static const List<ColorSwatch> primaryPalette = [
    ColorSwatch('Primary 50', primary50),
    ColorSwatch('Primary 100', primary100),
    ColorSwatch('Primary 200', primary200),
    ColorSwatch('Primary 300', primary300),
    ColorSwatch('Primary 400', primary400),
    ColorSwatch('Primary 500', primary500),
    ColorSwatch('Primary 600', primary600),
    ColorSwatch('Primary 700', primary700),
    ColorSwatch('Primary 800', primary800),
    ColorSwatch('Primary 900', primary900),
  ];

  static const List<ColorSwatch> neutralPalette = [
    ColorSwatch('Neutral 0', neutral0),
    ColorSwatch('Neutral 50', neutral50),
    ColorSwatch('Neutral 100', neutral100),
    ColorSwatch('Neutral 200', neutral200),
    ColorSwatch('Neutral 300', neutral300),
    ColorSwatch('Neutral 400', neutral400),
    ColorSwatch('Neutral 500', neutral500),
    ColorSwatch('Neutral 600', neutral600),
    ColorSwatch('Neutral 700', neutral700),
    ColorSwatch('Neutral 800', neutral800),
    ColorSwatch('Neutral 900', neutral900),
    ColorSwatch('Neutral 950', neutral950),
  ];

  static const List<ColorSwatch> successPalette = [
    ColorSwatch('Success 50', success50),
    ColorSwatch('Success 100', success100),
    ColorSwatch('Success 200', success200),
    ColorSwatch('Success 300', success300),
    ColorSwatch('Success 400', success400),
    ColorSwatch('Success 500', success500),
    ColorSwatch('Success 600', success600),
    ColorSwatch('Success 700', success700),
    ColorSwatch('Success 800', success800),
    ColorSwatch('Success 900', success900),
  ];

  static const List<ColorSwatch> warningPalette = [
    ColorSwatch('Warning 50', warning50),
    ColorSwatch('Warning 100', warning100),
    ColorSwatch('Warning 200', warning200),
    ColorSwatch('Warning 300', warning300),
    ColorSwatch('Warning 400', warning400),
    ColorSwatch('Warning 500', warning500),
    ColorSwatch('Warning 600', warning600),
    ColorSwatch('Warning 700', warning700),
    ColorSwatch('Warning 800', warning800),
    ColorSwatch('Warning 900', warning900),
  ];

  static const List<ColorSwatch> errorPalette = [
    ColorSwatch('Error 50', error50),
    ColorSwatch('Error 100', error100),
    ColorSwatch('Error 200', error200),
    ColorSwatch('Error 300', error300),
    ColorSwatch('Error 400', error400),
    ColorSwatch('Error 500', error500),
    ColorSwatch('Error 600', error600),
    ColorSwatch('Error 700', error700),
    ColorSwatch('Error 800', error800),
    ColorSwatch('Error 900', error900),
  ];

  static const List<ColorSwatch> infoPalette = [
    ColorSwatch('Info 50', info50),
    ColorSwatch('Info 100', info100),
    ColorSwatch('Info 200', info200),
    ColorSwatch('Info 300', info300),
    ColorSwatch('Info 400', info400),
    ColorSwatch('Info 500', info500),
    ColorSwatch('Info 600', info600),
    ColorSwatch('Info 700', info700),
    ColorSwatch('Info 800', info800),
    ColorSwatch('Info 900', info900),
  ];

  // ===== ALL PALETTES =====
  static const Map<String, List<ColorSwatch>> allPalettes = {
    'Primary': primaryPalette,
    'Neutral': neutralPalette,
    'Success': successPalette,
    'Warning': warningPalette,
    'Error': errorPalette,
    'Info': infoPalette,
  };
}

/// Color swatch model for displaying colors in the design system
class ColorSwatch {
  final String name;
  final Color color;
  
  const ColorSwatch(this.name, this.color);
  
  String get hexValue => '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  
  /// Returns contrast ratio for accessibility checking
  double getContrastRatio(Color background) {
    final luminance1 = color.computeLuminance();
    final luminance2 = background.computeLuminance();
    final lighter = luminance1 > luminance2 ? luminance1 : luminance2;
    final darker = luminance1 > luminance2 ? luminance2 : luminance1;
    return (lighter + 0.05) / (darker + 0.05);
  }
  
  /// Returns true if the color meets WCAG AA standards for text
  bool isAccessible(Color background) {
    return getContrastRatio(background) >= 4.5;
  }
}
