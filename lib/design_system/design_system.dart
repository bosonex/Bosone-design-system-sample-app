/// Bosone Design System
/// 
/// This is the main entry point for the Bosone Design System.
/// It exports all tokens, components, and utilities for use throughout the app.

import 'package:flutter/material.dart';

// Export design tokens
export 'tokens/tokens.dart';

// Export components
export 'components/components.dart';

// Export theme extension
export 'theme_extension.dart';

// Import for internal use
import 'tokens/tokens.dart';
import 'components/components.dart';
import 'theme_extension.dart';

/// Design System Information
class BosoneDesignSystem {
  static const String name = 'Bosone Design System';
  static const String version = '1.0.0';
  static const String description = '''
A comprehensive design system built with Flutter that provides consistent design tokens, reusable components, and clear guidelines for building beautiful, accessible applications across web, Android, and iOS platforms.
''';

  /// Design System Principles
  static const List<String> principles = [
    'Consistency - Maintain visual and behavioral consistency across all platforms',
    'Accessibility - Ensure all components meet WCAG AA standards',
    'Scalability - Design for growth and easy maintenance',
    'Flexibility - Provide customization options while maintaining consistency',
    'Performance - Optimize for smooth performance across all devices',
    'Developer Experience - Make it easy for developers to build with the system',
  ];

  /// Design System Features
  static const Map<String, String> features = {
    'Design Tokens': 'Comprehensive token system for colors, typography, spacing, shadows, and border radius',
    'Components': 'Reusable UI components built with design tokens',
    'Multi-Platform': 'Consistent experience across web, Android, and iOS',
    'Accessibility': 'Built-in accessibility features and guidelines',
    'Documentation': 'Interactive documentation with live examples',
    'Theming': 'Support for light and dark themes',
    'Responsive': 'Responsive design patterns for all screen sizes',
    'Performance': 'Optimized components for smooth performance',
  };

  /// Getting Started Guide
  static const Map<String, List<String>> gettingStarted = {
    'Installation': [
      'Add the design system package to your pubspec.yaml',
      'Import the design system in your app',
      'Configure your app theme with design tokens',
    ],
    'Using Tokens': [
      'Import design tokens: import \'package:bosone_design_system/tokens.dart\'',
      'Use color tokens: BosoneColors.primary500',
      'Use typography tokens: BosoneTypography.heading1',
      'Use spacing tokens: BosoneSpacing.space4',
    ],
    'Using Components': [
      'Import components: import \'package:bosone_design_system/components.dart\'',
      'Use button component: BosoneButton.primary(onPressed: () {}, child: Text(\'Button\'))',
      'Use input component: BosoneInput(label: \'Email\', placeholder: \'Enter email\')',
      'Use card component: BosoneCard(child: Text(\'Card content\'))',
    ],
    'Customization': [
      'Extend existing components for specific needs',
      'Use design tokens for consistent customization',
      'Follow component guidelines for modifications',
      'Test accessibility when customizing',
    ],
  };

  /// Design System Statistics
  static Map<String, int> get statistics => {
    'Color Tokens': _countColorTokens(),
    'Typography Styles': _countTypographyStyles(),
    'Spacing Values': _countSpacingValues(),
    'Shadow Variants': _countShadowVariants(),
    'Border Radius Values': _countBorderRadiusValues(),
    'Components': _countComponents(),
  };

  static int _countColorTokens() {
    return BosoneColors.allPalettes.values
        .expand((palette) => palette)
        .length;
  }

  static int _countTypographyStyles() {
    return BosoneTypography.allStyles.values
        .expand((styles) => styles)
        .length;
  }

  static int _countSpacingValues() {
    return BosoneSpacing.allSpacingCategories.values
        .expand((tokens) => tokens)
        .length;
  }

  static int _countShadowVariants() {
    return BosoneShadows.allShadowCategories.values
        .expand((shadows) => shadows)
        .length;
  }

  static int _countBorderRadiusValues() {
    return BosoneBorderRadius.allRadiusCategories.values
        .expand((radius) => radius)
        .length;
  }

  static int _countComponents() {
    return ComponentRegistry.components.values
        .expand((components) => components)
        .where((component) => component.isNotEmpty)
        .length;
  }
}

/// Design System Theme Configuration
class BosoneTheme {
  /// Get the light theme configuration
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFF74AA9C), // Your primary color
        onPrimary: Color(0xFFFFFFFF), // Your onPrimary color
        secondary: Color(0xFF3977F3), // Your secondary color
        onSecondary: Color(0xFFFFFFFF), // Your onSecondary color
        background: Color(0xFFFFFFFF), // Your light background
        onBackground: Color(0xFF1C1C1E), // Your light onBackground
        surface: Color(0xFFF5F5F5), // Your light surface
        onSurface: Color(0xFF1C1C1E), // Your light onSurface
        error: Color(0xFFB3261E), // Your light error
        onError: Color(0xFFFFFFFF), // Your light onError
        // Additional required fields
        tertiary: Color(0xFF74AA9C),
        onTertiary: Color(0xFFFFFFFF),
        surfaceVariant: Color(0xFFE0E0E0),
        onSurfaceVariant: Color(0xFF1C1C1E),
        outline: Color(0xFF8A8A8A),
        outlineVariant: Color(0xFFBABABA),
        inverseSurface: Color(0xFF2C2C2E),
        onInverseSurface: Color(0xFFFFFFFF),
        inversePrimary: Color(0xFF84BEB0),
        shadow: Color(0x33000000),
        scrim: Color(0xFF000000),
      ),
      textTheme: TextTheme(
        displayLarge: BosoneTypography.display1,
        displayMedium: BosoneTypography.display2,
        displaySmall: BosoneTypography.display3,
        headlineLarge: BosoneTypography.heading1,
        headlineMedium: BosoneTypography.heading2,
        headlineSmall: BosoneTypography.heading3,
        titleLarge: BosoneTypography.heading4,
        titleMedium: BosoneTypography.heading5,
        titleSmall: BosoneTypography.heading6,
        bodyLarge: BosoneTypography.bodyLarge,
        bodyMedium: BosoneTypography.bodyMedium,
        bodySmall: BosoneTypography.bodySmall,
        labelLarge: BosoneTypography.labelLarge,
        labelMedium: BosoneTypography.labelMedium,
        labelSmall: BosoneTypography.labelSmall,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BosoneBorderRadius.buttonRadius,
          ),
        ),
      ),
      cardTheme: CardTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BosoneBorderRadius.cardRadius,
        ),
        elevation: 2,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BosoneBorderRadius.inputRadius,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingMD,
          vertical: BosoneSpacing.componentPaddingSM,
        ),
      ),
      extensions: const [
        BosoneTokens.light,
      ],
    );
  }

  /// Get the dark theme configuration
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF74AA9C), // Your primary color
        onPrimary: Color(0xFFFFFFFF), // Your onPrimary color
        secondary: Color(0xFF3977F3), // Your secondary color
        onSecondary: Color(0xFFFFFFFF), // Your onSecondary color
        background: Color(0xFF121212), // Your dark background
        onBackground: Color(0xFFE3E3E3), // Your dark onBackground
        surface: Color(0xFF1E1E1E), // Your dark surface
        onSurface: Color(0xFFE3E3E3), // Your dark onSurface
        error: Color(0xFFCF6679), // Your dark error
        onError: Color(0xFF000000), // Your dark onError
        // Additional required fields
        tertiary: Color(0xFF74AA9C),
        onTertiary: Color(0xFFFFFFFF),
        surfaceVariant: Color(0xFF303030),
        onSurfaceVariant: Color(0xFFE3E3E3),
        outline: Color(0xFF8A8A8A),
        outlineVariant: Color(0xFF434343),
        inverseSurface: Color(0xFFE3E3E3),
        onInverseSurface: Color(0xFF1C1C1E),
        inversePrimary: Color(0xFF84BEB0),
        shadow: Color(0x80000000),
        scrim: Color(0xFF000000),
      ),
      textTheme: TextTheme(
        displayLarge: BosoneTypography.display1,
        displayMedium: BosoneTypography.display2,
        displaySmall: BosoneTypography.display3,
        headlineLarge: BosoneTypography.heading1,
        headlineMedium: BosoneTypography.heading2,
        headlineSmall: BosoneTypography.heading3,
        titleLarge: BosoneTypography.heading4,
        titleMedium: BosoneTypography.heading5,
        titleSmall: BosoneTypography.heading6,
        bodyLarge: BosoneTypography.bodyLarge,
        bodyMedium: BosoneTypography.bodyMedium,
        bodySmall: BosoneTypography.bodySmall,
        labelLarge: BosoneTypography.labelLarge,
        labelMedium: BosoneTypography.labelMedium,
        labelSmall: BosoneTypography.labelSmall,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BosoneBorderRadius.buttonRadius,
          ),
        ),
      ),
      cardTheme: CardTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BosoneBorderRadius.cardRadius,
        ),
        elevation: 2,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BosoneBorderRadius.inputRadius,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingMD,
          vertical: BosoneSpacing.componentPaddingSM,
        ),
      ),
      extensions: const [
        BosoneTokens.dark,
      ],
    );
  }
}
