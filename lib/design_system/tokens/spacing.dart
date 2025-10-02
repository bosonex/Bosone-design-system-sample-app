/// Bosone Design System Spacing Tokens
/// 
/// This file contains all spacing tokens used throughout the design system.
/// Spacing values follow a consistent scale for margins, padding, and gaps.
class BosoneSpacing {
  BosoneSpacing._();

  // ===== BASE SPACING SCALE =====
  static const double space0 = 0.0;
  static const double space1 = 4.0;   // 0.25rem
  static const double space2 = 8.0;   // 0.5rem
  static const double space3 = 12.0;  // 0.75rem
  static const double space4 = 16.0;  // 1rem
  static const double space5 = 20.0;  // 1.25rem
  static const double space6 = 24.0;  // 1.5rem
  static const double space7 = 28.0;  // 1.75rem
  static const double space8 = 32.0;  // 2rem
  static const double space9 = 36.0;  // 2.25rem
  static const double space10 = 40.0; // 2.5rem
  static const double space11 = 44.0; // 2.75rem
  static const double space12 = 48.0; // 3rem
  static const double space14 = 56.0; // 3.5rem
  static const double space16 = 64.0; // 4rem
  static const double space20 = 80.0; // 5rem
  static const double space24 = 96.0; // 6rem
  static const double space28 = 112.0; // 7rem
  static const double space32 = 128.0; // 8rem
  static const double space36 = 144.0; // 9rem
  static const double space40 = 160.0; // 10rem
  static const double space44 = 176.0; // 11rem
  static const double space48 = 192.0; // 12rem
  static const double space52 = 208.0; // 13rem
  static const double space56 = 224.0; // 14rem
  static const double space60 = 240.0; // 15rem
  static const double space64 = 256.0; // 16rem
  static const double space72 = 288.0; // 18rem
  static const double space80 = 320.0; // 20rem
  static const double space96 = 384.0; // 24rem

  // ===== SEMANTIC SPACING (Updated to match your tokens) =====
  
  // Your spacing tokens
  static const double spacingXS = 4.0;   // Your xs spacing
  static const double spacingSM = 8.0;   // Your sm spacing  
  static const double spacingMD = 16.0;  // Your md spacing
  static const double spacingLG = 24.0;  // Your lg spacing
  static const double spacingXL = 32.0;  // Your xl spacing
  static const double spacingXXL = 64.0; // Your xxl spacing
  
  // Component Internal Spacing (using your tokens)
  static const double componentPaddingXS = spacingXS;   // 4px
  static const double componentPaddingSM = spacingSM;   // 8px
  static const double componentPaddingMD = spacingMD;   // 16px
  static const double componentPaddingLG = spacingLG;   // 24px
  static const double componentPaddingXL = spacingXL;   // 32px

  // Layout Spacing
  static const double layoutGapXS = space2;    // 8px
  static const double layoutGapSM = space4;    // 16px
  static const double layoutGapMD = space6;    // 24px
  static const double layoutGapLG = space8;    // 32px
  static const double layoutGapXL = space12;   // 48px
  static const double layoutGapXXL = space16;  // 64px

  // Section Spacing
  static const double sectionSpacingSM = space12;  // 48px
  static const double sectionSpacingMD = space16;  // 64px
  static const double sectionSpacingLG = space24;  // 96px
  static const double sectionSpacingXL = space32;  // 128px

  // Container Spacing
  static const double containerPaddingXS = space4;  // 16px
  static const double containerPaddingSM = space6;  // 24px
  static const double containerPaddingMD = space8;  // 32px
  static const double containerPaddingLG = space12; // 48px
  static const double containerPaddingXL = space16; // 64px

  // ===== SPACING TOKENS FOR SHOWCASE =====
  static const List<SpacingToken> baseSpacingTokens = [
    SpacingToken('Space 0', 'space0', space0, '0px'),
    SpacingToken('Space 1', 'space1', space1, '4px'),
    SpacingToken('Space 2', 'space2', space2, '8px'),
    SpacingToken('Space 3', 'space3', space3, '12px'),
    SpacingToken('Space 4', 'space4', space4, '16px'),
    SpacingToken('Space 5', 'space5', space5, '20px'),
    SpacingToken('Space 6', 'space6', space6, '24px'),
    SpacingToken('Space 8', 'space8', space8, '32px'),
    SpacingToken('Space 10', 'space10', space10, '40px'),
    SpacingToken('Space 12', 'space12', space12, '48px'),
    SpacingToken('Space 16', 'space16', space16, '64px'),
    SpacingToken('Space 20', 'space20', space20, '80px'),
    SpacingToken('Space 24', 'space24', space24, '96px'),
    SpacingToken('Space 32', 'space32', space32, '128px'),
    SpacingToken('Space 40', 'space40', space40, '160px'),
    SpacingToken('Space 48', 'space48', space48, '192px'),
    SpacingToken('Space 64', 'space64', space64, '256px'),
    SpacingToken('Space 80', 'space80', space80, '320px'),
    SpacingToken('Space 96', 'space96', space96, '384px'),
  ];

  static const List<SpacingToken> componentSpacingTokens = [
    SpacingToken('Component Padding XS', 'componentPaddingXS', componentPaddingXS, '8px'),
    SpacingToken('Component Padding SM', 'componentPaddingSM', componentPaddingSM, '12px'),
    SpacingToken('Component Padding MD', 'componentPaddingMD', componentPaddingMD, '16px'),
    SpacingToken('Component Padding LG', 'componentPaddingLG', componentPaddingLG, '24px'),
    SpacingToken('Component Padding XL', 'componentPaddingXL', componentPaddingXL, '32px'),
  ];

  static const List<SpacingToken> layoutSpacingTokens = [
    SpacingToken('Layout Gap XS', 'layoutGapXS', layoutGapXS, '8px'),
    SpacingToken('Layout Gap SM', 'layoutGapSM', layoutGapSM, '16px'),
    SpacingToken('Layout Gap MD', 'layoutGapMD', layoutGapMD, '24px'),
    SpacingToken('Layout Gap LG', 'layoutGapLG', layoutGapLG, '32px'),
    SpacingToken('Layout Gap XL', 'layoutGapXL', layoutGapXL, '48px'),
    SpacingToken('Layout Gap XXL', 'layoutGapXXL', layoutGapXXL, '64px'),
  ];

  static const List<SpacingToken> sectionSpacingTokens = [
    SpacingToken('Section Spacing SM', 'sectionSpacingSM', sectionSpacingSM, '48px'),
    SpacingToken('Section Spacing MD', 'sectionSpacingMD', sectionSpacingMD, '64px'),
    SpacingToken('Section Spacing LG', 'sectionSpacingLG', sectionSpacingLG, '96px'),
    SpacingToken('Section Spacing XL', 'sectionSpacingXL', sectionSpacingXL, '128px'),
  ];

  static const List<SpacingToken> containerSpacingTokens = [
    SpacingToken('Container Padding XS', 'containerPaddingXS', containerPaddingXS, '16px'),
    SpacingToken('Container Padding SM', 'containerPaddingSM', containerPaddingSM, '24px'),
    SpacingToken('Container Padding MD', 'containerPaddingMD', containerPaddingMD, '32px'),
    SpacingToken('Container Padding LG', 'containerPaddingLG', containerPaddingLG, '48px'),
    SpacingToken('Container Padding XL', 'containerPaddingXL', containerPaddingXL, '64px'),
  ];

  // ===== ALL SPACING CATEGORIES =====
  static const Map<String, List<SpacingToken>> allSpacingCategories = {
    'Base Scale': baseSpacingTokens,
    'Component': componentSpacingTokens,
    'Layout': layoutSpacingTokens,
    'Section': sectionSpacingTokens,
    'Container': containerSpacingTokens,
  };

  // ===== HELPER METHODS =====
  
  /// Get spacing value by token name
  static double getSpacing(String tokenName) {
    switch (tokenName) {
      case 'space0': return space0;
      case 'space1': return space1;
      case 'space2': return space2;
      case 'space3': return space3;
      case 'space4': return space4;
      case 'space5': return space5;
      case 'space6': return space6;
      case 'space7': return space7;
      case 'space8': return space8;
      case 'space9': return space9;
      case 'space10': return space10;
      case 'space11': return space11;
      case 'space12': return space12;
      case 'space14': return space14;
      case 'space16': return space16;
      case 'space20': return space20;
      case 'space24': return space24;
      case 'space28': return space28;
      case 'space32': return space32;
      case 'space36': return space36;
      case 'space40': return space40;
      case 'space44': return space44;
      case 'space48': return space48;
      case 'space52': return space52;
      case 'space56': return space56;
      case 'space60': return space60;
      case 'space64': return space64;
      case 'space72': return space72;
      case 'space80': return space80;
      case 'space96': return space96;
      case 'componentPaddingXS': return componentPaddingXS;
      case 'componentPaddingSM': return componentPaddingSM;
      case 'componentPaddingMD': return componentPaddingMD;
      case 'componentPaddingLG': return componentPaddingLG;
      case 'componentPaddingXL': return componentPaddingXL;
      case 'layoutGapXS': return layoutGapXS;
      case 'layoutGapSM': return layoutGapSM;
      case 'layoutGapMD': return layoutGapMD;
      case 'layoutGapLG': return layoutGapLG;
      case 'layoutGapXL': return layoutGapXL;
      case 'layoutGapXXL': return layoutGapXXL;
      case 'sectionSpacingSM': return sectionSpacingSM;
      case 'sectionSpacingMD': return sectionSpacingMD;
      case 'sectionSpacingLG': return sectionSpacingLG;
      case 'sectionSpacingXL': return sectionSpacingXL;
      case 'containerPaddingXS': return containerPaddingXS;
      case 'containerPaddingSM': return containerPaddingSM;
      case 'containerPaddingMD': return containerPaddingMD;
      case 'containerPaddingLG': return containerPaddingLG;
      case 'containerPaddingXL': return containerPaddingXL;
      default: return space4; // Default to 16px
    }
  }
}

/// Spacing token model for displaying spacing values in the design system
class SpacingToken {
  final String name;
  final String tokenName;
  final double value;
  final String pixelValue;
  
  const SpacingToken(this.name, this.tokenName, this.value, this.pixelValue);
  
  String get remValue => '${(value / 16).toStringAsFixed(2)}rem';
  
  /// Returns a description of common use cases for this spacing value
  String get usageDescription {
    if (value <= 4) return 'Micro spacing, borders';
    if (value <= 12) return 'Small gaps, tight spacing';
    if (value <= 24) return 'Component padding, medium gaps';
    if (value <= 48) return 'Large component spacing, section gaps';
    if (value <= 96) return 'Section spacing, layout margins';
    return 'Large layout spacing, page margins';
  }
}
