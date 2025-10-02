import 'package:flutter/material.dart';

/// Bosone Design System Border Radius Tokens
/// 
/// This file contains all border radius tokens used throughout the design system.
/// Border radius values provide consistent rounded corners across components.
class BosoneBorderRadius {
  BosoneBorderRadius._();

  // ===== BASE BORDER RADIUS VALUES (Updated to match your tokens) =====
  static const double none = 0.0;
  static const double xs = 2.0;
  static const double sm = 4.0;  // Your small radius
  static const double md = 8.0;  // Your medium radius
  static const double lg = 16.0; // Your large radius
  static const double xl = 12.0;
  static const double xxl = 16.0;
  static const double xxxl = 20.0;
  static const double full = 9999.0; // Fully rounded
  
  // Your specific radius tokens
  static const double radiusSmall = 4.0;   // Your small radius
  static const double radiusMedium = 8.0;  // Your medium radius
  static const double radiusLarge = 16.0;  // Your large radius

  // ===== BORDER RADIUS OBJECTS =====
  
  /// No border radius - sharp corners
  static const BorderRadius radiusNone = BorderRadius.all(Radius.circular(none));

  /// Extra small border radius - subtle rounding
  static const BorderRadius radiusXS = BorderRadius.all(Radius.circular(xs));

  /// Small border radius - buttons, small cards
  static const BorderRadius radiusSM = BorderRadius.all(Radius.circular(sm));

  /// Medium border radius - default for most components
  static const BorderRadius radiusMD = BorderRadius.all(Radius.circular(md));

  /// Large border radius - cards, panels
  static const BorderRadius radiusLG = BorderRadius.all(Radius.circular(lg));

  /// Extra large border radius - large cards, containers
  static const BorderRadius radiusXL = BorderRadius.all(Radius.circular(xl));

  /// Double extra large border radius - hero sections
  static const BorderRadius radiusXXL = BorderRadius.all(Radius.circular(xxl));

  /// Triple extra large border radius - special containers
  static const BorderRadius radiusXXXL = BorderRadius.all(Radius.circular(xxxl));

  /// Full border radius - pills, circular buttons
  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(full));

  // ===== DIRECTIONAL BORDER RADIUS =====
  
  /// Top border radius only
  static BorderRadius radiusTopSM = const BorderRadius.only(
    topLeft: Radius.circular(sm),
    topRight: Radius.circular(sm),
  );

  static BorderRadius radiusTopMD = const BorderRadius.only(
    topLeft: Radius.circular(md),
    topRight: Radius.circular(md),
  );

  static BorderRadius radiusTopLG = const BorderRadius.only(
    topLeft: Radius.circular(lg),
    topRight: Radius.circular(lg),
  );

  static BorderRadius radiusTopXL = const BorderRadius.only(
    topLeft: Radius.circular(xl),
    topRight: Radius.circular(xl),
  );

  /// Bottom border radius only
  static BorderRadius radiusBottomSM = const BorderRadius.only(
    bottomLeft: Radius.circular(sm),
    bottomRight: Radius.circular(sm),
  );

  static BorderRadius radiusBottomMD = const BorderRadius.only(
    bottomLeft: Radius.circular(md),
    bottomRight: Radius.circular(md),
  );

  static BorderRadius radiusBottomLG = const BorderRadius.only(
    bottomLeft: Radius.circular(lg),
    bottomRight: Radius.circular(lg),
  );

  static BorderRadius radiusBottomXL = const BorderRadius.only(
    bottomLeft: Radius.circular(xl),
    bottomRight: Radius.circular(xl),
  );

  /// Left border radius only
  static BorderRadius radiusLeftSM = const BorderRadius.only(
    topLeft: Radius.circular(sm),
    bottomLeft: Radius.circular(sm),
  );

  static BorderRadius radiusLeftMD = const BorderRadius.only(
    topLeft: Radius.circular(md),
    bottomLeft: Radius.circular(md),
  );

  static BorderRadius radiusLeftLG = const BorderRadius.only(
    topLeft: Radius.circular(lg),
    bottomLeft: Radius.circular(lg),
  );

  /// Right border radius only
  static BorderRadius radiusRightSM = const BorderRadius.only(
    topRight: Radius.circular(sm),
    bottomRight: Radius.circular(sm),
  );

  static BorderRadius radiusRightMD = const BorderRadius.only(
    topRight: Radius.circular(md),
    bottomRight: Radius.circular(md),
  );

  static BorderRadius radiusRightLG = const BorderRadius.only(
    topRight: Radius.circular(lg),
    bottomRight: Radius.circular(lg),
  );

  // ===== SEMANTIC BORDER RADIUS =====
  
  /// Button border radius
  static const BorderRadius buttonRadius = radiusMD;
  
  /// Card border radius
  static const BorderRadius cardRadius = radiusLG;
  
  /// Input field border radius
  static const BorderRadius inputRadius = radiusMD;
  
  /// Modal border radius
  static const BorderRadius modalRadius = radiusXL;
  
  /// Chip/Tag border radius
  static const BorderRadius chipRadius = radiusFull;
  
  /// Avatar border radius
  static const BorderRadius avatarRadius = radiusFull;

  // ===== BORDER RADIUS TOKENS FOR SHOWCASE =====
  static const List<BorderRadiusToken> baseRadiusTokens = [
    BorderRadiusToken('None', 'none', none, 'Sharp corners, no rounding'),
    BorderRadiusToken('XS', 'xs', xs, 'Subtle rounding for minimal design'),
    BorderRadiusToken('SM', 'sm', sm, 'Small rounding for buttons and inputs'),
    BorderRadiusToken('MD', 'md', md, 'Medium rounding, default for most components'),
    BorderRadiusToken('LG', 'lg', lg, 'Large rounding for cards and panels'),
    BorderRadiusToken('XL', 'xl', xl, 'Extra large rounding for containers'),
    BorderRadiusToken('XXL', 'xxl', xxl, 'Double extra large for hero sections'),
    BorderRadiusToken('XXXL', 'xxxl', xxxl, 'Triple extra large for special containers'),
    BorderRadiusToken('Full', 'full', full, 'Fully rounded, pills and circles'),
  ];

  static const List<BorderRadiusToken> semanticRadiusTokens = [
    BorderRadiusToken('Button', 'button', md, 'Standard button border radius'),
    BorderRadiusToken('Card', 'card', lg, 'Card and panel border radius'),
    BorderRadiusToken('Input', 'input', md, 'Form input border radius'),
    BorderRadiusToken('Modal', 'modal', xl, 'Modal and dialog border radius'),
    BorderRadiusToken('Chip', 'chip', full, 'Chip and tag border radius'),
    BorderRadiusToken('Avatar', 'avatar', full, 'Avatar and profile image radius'),
  ];

  // ===== ALL BORDER RADIUS CATEGORIES =====
  static const Map<String, List<BorderRadiusToken>> allRadiusCategories = {
    'Base Scale': baseRadiusTokens,
    'Semantic': semanticRadiusTokens,
  };

  // ===== HELPER METHODS =====
  
  /// Get border radius value by token name
  static double getRadiusValue(String tokenName) {
    switch (tokenName) {
      case 'none': return none;
      case 'xs': return xs;
      case 'sm': return sm;
      case 'md': return md;
      case 'lg': return lg;
      case 'xl': return xl;
      case 'xxl': return xxl;
      case 'xxxl': return xxxl;
      case 'full': return full;
      case 'button': return md;
      case 'card': return lg;
      case 'input': return md;
      case 'modal': return xl;
      case 'chip': return full;
      case 'avatar': return full;
      default: return md; // Default to medium
    }
  }

  /// Get BorderRadius object by token name
  static BorderRadius getRadius(String tokenName) {
    final value = getRadiusValue(tokenName);
    if (value == full) return radiusFull;
    return BorderRadius.all(Radius.circular(value));
  }

  /// Create custom border radius with different values for each corner
  static BorderRadius custom({
    double topLeft = 0,
    double topRight = 0,
    double bottomLeft = 0,
    double bottomRight = 0,
  }) {
    return BorderRadius.only(
      topLeft: Radius.circular(topLeft),
      topRight: Radius.circular(topRight),
      bottomLeft: Radius.circular(bottomLeft),
      bottomRight: Radius.circular(bottomRight),
    );
  }
}

/// Border radius token model for displaying border radius values in the design system
class BorderRadiusToken {
  final String name;
  final String tokenName;
  final double value;
  final String description;
  
  const BorderRadiusToken(this.name, this.tokenName, this.value, this.description);
  
  BorderRadius get borderRadius => BosoneBorderRadius.getRadius(tokenName);
  
  String get pixelValue => value == 9999 ? 'Full' : '${value.toInt()}px';
  
  String get cssValue => value == 9999 ? '9999px' : '${value.toInt()}px';
  
  /// Returns common use cases for this border radius value
  String get usageExamples {
    if (value == 0) return 'Sharp edges, modern minimal design';
    if (value <= 4) return 'Subtle rounding, buttons, inputs';
    if (value <= 8) return 'Cards, panels, containers';
    if (value <= 16) return 'Large containers, modals';
    if (value <= 20) return 'Hero sections, special containers';
    return 'Pills, circular elements, avatars';
  }
}
