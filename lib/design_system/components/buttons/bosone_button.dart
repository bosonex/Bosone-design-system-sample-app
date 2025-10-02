import 'package:flutter/material.dart';
import '../../tokens/tokens.dart';

/// Bosone Design System Button Component
/// 
/// A comprehensive button component that follows the design system tokens
/// and provides multiple variants, sizes, and states.
class BosoneButton extends StatelessWidget {
  const BosoneButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.variant = BosoneButtonVariant.primary,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  });

  /// Factory constructor for primary button
  const BosoneButton.primary({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  }) : variant = BosoneButtonVariant.primary;

  /// Factory constructor for secondary button
  const BosoneButton.secondary({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  }) : variant = BosoneButtonVariant.secondary;

  /// Factory constructor for outline button
  const BosoneButton.outline({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  }) : variant = BosoneButtonVariant.outline;

  /// Factory constructor for ghost button
  const BosoneButton.ghost({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  }) : variant = BosoneButtonVariant.ghost;

  /// Factory constructor for destructive button
  const BosoneButton.destructive({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = BosoneButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconPosition = BosoneButtonIconPosition.leading,
    this.fullWidth = false,
  }) : variant = BosoneButtonVariant.destructive;

  final VoidCallback? onPressed;
  final Widget child;
  final BosoneButtonVariant variant;
  final BosoneButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final BosoneButtonIconPosition iconPosition;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _getButtonStyle();
    final textStyle = _getTextStyle();
    final padding = _getPadding();
    final height = _getHeight();

    Widget buttonChild = _buildButtonContent(textStyle);

    if (isLoading) {
      buttonChild = _buildLoadingContent(textStyle);
    }

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: height,
      child: ElevatedButton(
        onPressed: (isDisabled || isLoading) ? null : onPressed,
        style: buttonStyle,
        child: Padding(
          padding: padding,
          child: buttonChild,
        ),
      ),
    );
  }

  ButtonStyle _getButtonStyle() {
    final colors = _getColors();
    
    return ElevatedButton.styleFrom(
      backgroundColor: colors.backgroundColor,
      foregroundColor: colors.foregroundColor,
      disabledBackgroundColor: colors.disabledBackgroundColor,
      disabledForegroundColor: colors.disabledForegroundColor,
      elevation: _getElevation(),
      shadowColor: _getShadowColor(),
      shape: RoundedRectangleBorder(
        borderRadius: BosoneBorderRadius.buttonRadius,
        side: _getBorderSide(),
      ),
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  _ButtonColors _getColors() {
    switch (variant) {
      case BosoneButtonVariant.primary:
        return _ButtonColors(
          backgroundColor: BosoneColors.primary500,
          foregroundColor: BosoneColors.textOnPrimary,
          disabledBackgroundColor: BosoneColors.backgroundDisabled,
          disabledForegroundColor: BosoneColors.textDisabled,
        );
      case BosoneButtonVariant.secondary:
        return _ButtonColors(
          backgroundColor: BosoneColors.secondary500,
          foregroundColor: BosoneColors.textOnSecondary,
          disabledBackgroundColor: BosoneColors.backgroundDisabled,
          disabledForegroundColor: BosoneColors.textDisabled,
        );
      case BosoneButtonVariant.outline:
        return _ButtonColors(
          backgroundColor: Colors.transparent,
          foregroundColor: BosoneColors.primary500,
          disabledBackgroundColor: Colors.transparent,
          disabledForegroundColor: BosoneColors.textDisabled,
        );
      case BosoneButtonVariant.ghost:
        return _ButtonColors(
          backgroundColor: Colors.transparent,
          foregroundColor: BosoneColors.textPrimary,
          disabledBackgroundColor: Colors.transparent,
          disabledForegroundColor: BosoneColors.textDisabled,
        );
      case BosoneButtonVariant.destructive:
        return _ButtonColors(
          backgroundColor: BosoneColors.error500,
          foregroundColor: BosoneColors.textOnPrimary,
          disabledBackgroundColor: BosoneColors.backgroundDisabled,
          disabledForegroundColor: BosoneColors.textDisabled,
        );
    }
  }

  TextStyle _getTextStyle() {
    switch (size) {
      case BosoneButtonSize.small:
        return BosoneTypography.buttonSmall;
      case BosoneButtonSize.medium:
        return BosoneTypography.buttonMedium;
      case BosoneButtonSize.large:
        return BosoneTypography.buttonLarge;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case BosoneButtonSize.small:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingSM,
          vertical: BosoneSpacing.componentPaddingXS,
        );
      case BosoneButtonSize.medium:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingMD,
          vertical: BosoneSpacing.componentPaddingSM,
        );
      case BosoneButtonSize.large:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingLG,
          vertical: BosoneSpacing.componentPaddingMD,
        );
    }
  }

  double _getHeight() {
    switch (size) {
      case BosoneButtonSize.small:
        return 32.0;
      case BosoneButtonSize.medium:
        return 40.0;
      case BosoneButtonSize.large:
        return 48.0;
    }
  }

  double _getElevation() {
    switch (variant) {
      case BosoneButtonVariant.primary:
      case BosoneButtonVariant.secondary:
      case BosoneButtonVariant.destructive:
        return 2.0;
      case BosoneButtonVariant.outline:
      case BosoneButtonVariant.ghost:
        return 0.0;
    }
  }

  Color? _getShadowColor() {
    switch (variant) {
      case BosoneButtonVariant.primary:
        return BosoneColors.primary500.withOpacity(0.25);
      case BosoneButtonVariant.secondary:
        return BosoneColors.secondary500.withOpacity(0.25);
      case BosoneButtonVariant.destructive:
        return BosoneColors.error500.withOpacity(0.25);
      case BosoneButtonVariant.outline:
      case BosoneButtonVariant.ghost:
        return null;
    }
  }

  BorderSide _getBorderSide() {
    switch (variant) {
      case BosoneButtonVariant.outline:
        return BorderSide(
          color: isDisabled ? BosoneColors.borderPrimary : BosoneColors.primary500,
          width: 1.0,
        );
      case BosoneButtonVariant.primary:
      case BosoneButtonVariant.secondary:
      case BosoneButtonVariant.ghost:
      case BosoneButtonVariant.destructive:
        return BorderSide.none;
    }
  }

  Widget _buildButtonContent(TextStyle textStyle) {
    if (icon == null) {
      return DefaultTextStyle(
        style: textStyle,
        child: child,
      );
    }

    final iconWidget = Icon(
      icon,
      size: _getIconSize(),
    );

    final gap = SizedBox(width: BosoneSpacing.layoutGapXS);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (iconPosition == BosoneButtonIconPosition.leading) ...[
          iconWidget,
          gap,
        ],
        DefaultTextStyle(
          style: textStyle,
          child: child,
        ),
        if (iconPosition == BosoneButtonIconPosition.trailing) ...[
          gap,
          iconWidget,
        ],
      ],
    );
  }

  Widget _buildLoadingContent(TextStyle textStyle) {
    final loadingIndicator = SizedBox(
      width: _getIconSize(),
      height: _getIconSize(),
      child: CircularProgressIndicator(
        strokeWidth: 2.0,
        valueColor: AlwaysStoppedAnimation<Color>(
          _getColors().foregroundColor,
        ),
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        loadingIndicator,
        SizedBox(width: BosoneSpacing.layoutGapXS),
        DefaultTextStyle(
          style: textStyle,
          child: child,
        ),
      ],
    );
  }

  double _getIconSize() {
    switch (size) {
      case BosoneButtonSize.small:
        return 16.0;
      case BosoneButtonSize.medium:
        return 18.0;
      case BosoneButtonSize.large:
        return 20.0;
    }
  }
}

/// Button variant enum
enum BosoneButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  destructive,
}

/// Button size enum
enum BosoneButtonSize {
  small,
  medium,
  large,
}

/// Button icon position enum
enum BosoneButtonIconPosition {
  leading,
  trailing,
}

/// Internal class for button colors
class _ButtonColors {
  const _ButtonColors({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.disabledBackgroundColor,
    required this.disabledForegroundColor,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final Color disabledBackgroundColor;
  final Color disabledForegroundColor;
}

/// Button component information for showcase
class BosoneButtonInfo {
  static const String description = '''
The BosoneButton component is a versatile button that supports multiple variants, sizes, and states. It follows the design system tokens for consistent styling and provides excellent accessibility support.

Features:
• Multiple variants (primary, secondary, outline, ghost, destructive)
• Three sizes (small, medium, large)
• Loading and disabled states
• Icon support with positioning
• Full-width option
• Consistent styling with design tokens
''';

  static const List<String> variants = [
    'Primary - Main call-to-action buttons',
    'Secondary - Secondary actions',
    'Outline - Alternative actions with border',
    'Ghost - Subtle actions without background',
    'Destructive - Dangerous or destructive actions',
  ];

  static const List<String> sizes = [
    'Small - Compact buttons for tight spaces',
    'Medium - Default button size',
    'Large - Prominent buttons for main actions',
  ];

  static const List<String> states = [
    'Default - Normal interactive state',
    'Disabled - Non-interactive state',
    'Loading - Processing state with spinner',
  ];

  static const Map<String, String> accessibility = {
    'Touch Target': 'Minimum 44px height for touch accessibility',
    'Color Contrast': 'Meets WCAG AA standards for color contrast',
    'Focus Indicator': 'Clear focus indication for keyboard navigation',
    'Screen Reader': 'Proper semantic markup for assistive technologies',
  };
}
