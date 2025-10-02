/// Bosone Design System Tokens
/// 
/// This file exports all design tokens for easy importing throughout the app.
/// Design tokens are the visual design atoms of the design system — specifically,
/// they are named entities that store visual design attributes.

// Export all token files
export 'colors.dart';
export 'typography.dart';
export 'spacing.dart';
export 'shadows.dart';
export 'border_radius.dart';

/// Design System Token Categories
/// 
/// This enum defines all the token categories available in the design system
enum TokenCategory {
  colors('Colors', 'Color palettes and semantic color mappings'),
  typography('Typography', 'Text styles, font families, and type scales'),
  spacing('Spacing', 'Margin, padding, and gap values'),
  shadows('Shadows', 'Elevation and depth effects'),
  borderRadius('Border Radius', 'Corner rounding and shape definitions');

  const TokenCategory(this.displayName, this.description);
  
  final String displayName;
  final String description;
}

/// Design Token Base Class
/// 
/// Abstract base class for all design tokens to ensure consistency
abstract class DesignToken {
  const DesignToken({
    required this.name,
    required this.category,
    required this.description,
  });

  final String name;
  final TokenCategory category;
  final String description;
}

/// Token Usage Guidelines
class TokenUsageGuidelines {
  static const Map<TokenCategory, List<String>> guidelines = {
    TokenCategory.colors: [
      'Use semantic color names (primary, secondary) instead of literal names (blue, red)',
      'Ensure sufficient contrast ratios for accessibility (4.5:1 for normal text, 3:1 for large text)',
      'Use neutral colors for text and backgrounds, brand colors for accents',
      'Test colors in both light and dark themes',
    ],
    TokenCategory.typography: [
      'Use the type scale consistently - don\'t create custom font sizes',
      'Maintain proper hierarchy with heading levels',
      'Ensure line heights provide comfortable reading experience',
      'Use appropriate font weights for emphasis and hierarchy',
    ],
    TokenCategory.spacing: [
      'Use the 4px base unit for all spacing values',
      'Prefer semantic spacing tokens over raw values',
      'Maintain consistent spacing patterns within components',
      'Use larger spacing for section breaks, smaller for component internals',
    ],
    TokenCategory.shadows: [
      'Use elevation shadows to show hierarchy and depth',
      'Apply colored shadows sparingly for special emphasis',
      'Ensure shadows don\'t interfere with content readability',
      'Test shadow visibility across different backgrounds',
    ],
    TokenCategory.borderRadius: [
      'Use consistent border radius values across similar components',
      'Larger elements can have larger border radius values',
      'Use full radius (pills) for tags, badges, and circular elements',
      'Consider the overall design language when choosing radius values',
    ],
  };

  static List<String> getGuidelines(TokenCategory category) {
    return guidelines[category] ?? [];
  }
}

/// Token Accessibility Information
class TokenAccessibility {
  static const Map<TokenCategory, Map<String, String>> accessibilityInfo = {
    TokenCategory.colors: {
      'contrast': 'Ensure minimum contrast ratios: 4.5:1 for normal text, 3:1 for large text',
      'colorBlindness': 'Don\'t rely solely on color to convey information',
      'darkMode': 'Provide appropriate color variants for dark themes',
    },
    TokenCategory.typography: {
      'readability': 'Maintain comfortable line heights (1.4-1.6 for body text)',
      'sizing': 'Use relative units and ensure text can scale up to 200%',
      'hierarchy': 'Use proper heading structure for screen readers',
    },
    TokenCategory.spacing: {
      'touchTargets': 'Ensure interactive elements have minimum 44px touch targets',
      'whitespace': 'Provide adequate spacing for content breathing room',
      'responsive': 'Adjust spacing appropriately for different screen sizes',
    },
    TokenCategory.shadows: {
      'visibility': 'Ensure shadows are visible across different backgrounds',
      'performance': 'Use shadows judiciously to avoid performance issues',
      'motion': 'Consider reduced motion preferences for animated shadows',
    },
    TokenCategory.borderRadius: {
      'consistency': 'Maintain consistent radius values for similar components',
      'usability': 'Ensure rounded corners don\'t interfere with content',
      'branding': 'Align radius values with overall brand personality',
    },
  };

  static Map<String, String> getAccessibilityInfo(TokenCategory category) {
    return accessibilityInfo[category] ?? {};
  }
}
