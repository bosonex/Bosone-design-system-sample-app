import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens/tokens.dart';

/// Bosone Design System Input Component
/// 
/// A comprehensive input field component that follows the design system tokens
/// and provides multiple variants, states, and validation support.
class BosoneInput extends StatefulWidget {
  const BosoneInput({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.variant = BosoneInputVariant.outlined,
    this.size = BosoneInputSize.medium,
    this.isRequired = false,
    this.isDisabled = false,
    this.isReadOnly = false,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.autofocus = false,
  });

  /// Factory constructor for password input
  const BosoneInput.password({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.variant = BosoneInputVariant.outlined,
    this.size = BosoneInputSize.medium,
    this.isRequired = false,
    this.isDisabled = false,
    this.isReadOnly = false,
    this.maxLength,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.autofocus = false,
  }) : obscureText = true,
       maxLines = 1,
       keyboardType = TextInputType.visiblePassword,
       textInputAction = TextInputAction.done,
       suffixIcon = null;

  /// Factory constructor for email input
  const BosoneInput.email({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.variant = BosoneInputVariant.outlined,
    this.size = BosoneInputSize.medium,
    this.isRequired = false,
    this.isDisabled = false,
    this.isReadOnly = false,
    this.maxLength,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.autofocus = false,
  }) : obscureText = false,
       maxLines = 1,
       keyboardType = TextInputType.emailAddress,
       textInputAction = TextInputAction.next;

  /// Factory constructor for multiline textarea
  const BosoneInput.textarea({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.variant = BosoneInputVariant.outlined,
    this.size = BosoneInputSize.medium,
    this.isRequired = false,
    this.isDisabled = false,
    this.isReadOnly = false,
    this.maxLines = 4,
    this.maxLength,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.autofocus = false,
  }) : obscureText = false,
       keyboardType = TextInputType.multiline,
       textInputAction = TextInputAction.newline;

  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? placeholder;
  final String? helperText;
  final String? errorText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final BosoneInputVariant variant;
  final BosoneInputSize size;
  final bool isRequired;
  final bool isDisabled;
  final bool isReadOnly;
  final bool obscureText;
  final int? maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  State<BosoneInput> createState() => _BosoneInputState();
}

class _BosoneInputState extends State<BosoneInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _obscureText = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();
    _obscureText = widget.obscureText;
    _errorText = widget.errorText;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(BosoneInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorText != oldWidget.errorText) {
      setState(() {
        _errorText = widget.errorText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) _buildLabel(),
        _buildInput(),
        if (widget.helperText != null || _errorText != null) _buildHelperText(),
      ],
    );
  }

  Widget _buildLabel() {
    return Padding(
      padding: EdgeInsets.only(bottom: BosoneSpacing.space2),
      child: RichText(
        text: TextSpan(
          style: BosoneTypography.labelMedium.copyWith(
            color: widget.isDisabled 
              ? BosoneColors.textDisabled 
              : BosoneColors.textPrimary,
          ),
          children: [
            TextSpan(text: widget.label),
            if (widget.isRequired)
              TextSpan(
                text: ' *',
                style: TextStyle(color: BosoneColors.error500),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput() {
    final inputDecoration = _getInputDecoration();
    final textStyle = _getTextStyle();

    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      enabled: !widget.isDisabled,
      readOnly: widget.isReadOnly,
      obscureText: _obscureText,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      autofocus: widget.autofocus,
      style: textStyle,
      decoration: inputDecoration,
      validator: widget.validator != null ? _validateInput : null,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      onTap: widget.onTap,
    );
  }

  Widget _buildHelperText() {
    final hasError = _errorText != null;
    final text = hasError ? _errorText : widget.helperText;
    final color = hasError ? BosoneColors.error500 : BosoneColors.textSecondary;

    return Padding(
      padding: EdgeInsets.only(top: BosoneSpacing.space2),
      child: Text(
        text!,
        style: BosoneTypography.caption.copyWith(color: color),
      ),
    );
  }

  InputDecoration _getInputDecoration() {
    final hasError = _errorText != null;
    final colors = _getInputColors(hasError);
    final borderRadius = BosoneBorderRadius.inputRadius;

    return InputDecoration(
      hintText: widget.placeholder,
      hintStyle: BosoneTypography.bodyMedium.copyWith(
        color: BosoneColors.textTertiary,
      ),
      prefixIcon: widget.prefixIcon != null 
        ? Icon(widget.prefixIcon, size: _getIconSize())
        : null,
      suffixIcon: _buildSuffixIcon(),
      filled: widget.variant == BosoneInputVariant.filled,
      fillColor: colors.fillColor,
      contentPadding: _getContentPadding(),
      border: _getBorder(borderRadius, colors.borderColor),
      enabledBorder: _getBorder(borderRadius, colors.borderColor),
      focusedBorder: _getBorder(borderRadius, colors.focusedBorderColor),
      errorBorder: _getBorder(borderRadius, colors.errorBorderColor),
      focusedErrorBorder: _getBorder(borderRadius, colors.errorBorderColor),
      disabledBorder: _getBorder(borderRadius, colors.disabledBorderColor),
      counterText: '', // Hide character counter
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.obscureText) {
      return IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility : Icons.visibility_off,
          size: _getIconSize(),
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      );
    }
    return widget.suffixIcon;
  }

  TextStyle _getTextStyle() {
    final baseStyle = widget.size == BosoneInputSize.small
      ? BosoneTypography.bodySmall
      : BosoneTypography.bodyMedium;

    return baseStyle.copyWith(
      color: widget.isDisabled 
        ? BosoneColors.textDisabled 
        : BosoneColors.textPrimary,
    );
  }

  EdgeInsets _getContentPadding() {
    switch (widget.size) {
      case BosoneInputSize.small:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingSM,
          vertical: BosoneSpacing.componentPaddingXS,
        );
      case BosoneInputSize.medium:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingMD,
          vertical: BosoneSpacing.componentPaddingSM,
        );
      case BosoneInputSize.large:
        return EdgeInsets.symmetric(
          horizontal: BosoneSpacing.componentPaddingLG,
          vertical: BosoneSpacing.componentPaddingMD,
        );
    }
  }

  double _getIconSize() {
    switch (widget.size) {
      case BosoneInputSize.small:
        return 18.0;
      case BosoneInputSize.medium:
        return 20.0;
      case BosoneInputSize.large:
        return 22.0;
    }
  }

  InputBorder _getBorder(BorderRadius borderRadius, Color color) {
    switch (widget.variant) {
      case BosoneInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: color, width: 1.0),
        );
      case BosoneInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide.none,
        );
      case BosoneInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(color: color, width: 1.0),
        );
    }
  }

  _InputColors _getInputColors(bool hasError) {
    if (hasError) {
      return _InputColors(
        borderColor: BosoneColors.error500,
        focusedBorderColor: BosoneColors.error500,
        errorBorderColor: BosoneColors.error500,
        disabledBorderColor: BosoneColors.borderSecondary,
        fillColor: BosoneColors.backgroundSecondary,
      );
    }

    return _InputColors(
      borderColor: BosoneColors.borderPrimary,
      focusedBorderColor: BosoneColors.borderFocus,
      errorBorderColor: BosoneColors.error500,
      disabledBorderColor: BosoneColors.borderSecondary,
      fillColor: BosoneColors.backgroundSecondary,
    );
  }

  String? _validateInput(String? value) {
    final result = widget.validator?.call(value);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _errorText = result;
        });
      }
    });
    return result;
  }
}

/// Input variant enum
enum BosoneInputVariant {
  outlined,
  filled,
  underlined,
}

/// Input size enum
enum BosoneInputSize {
  small,
  medium,
  large,
}

/// Internal class for input colors
class _InputColors {
  const _InputColors({
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.fillColor,
  });

  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final Color disabledBorderColor;
  final Color fillColor;
}

/// Common input validators
class BosoneInputValidators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) return null;
    
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? Function(String?) minLength(int minLength) {
    return (String? value) {
      if (value == null || value.isEmpty) return null;
      
      if (value.length < minLength) {
        return 'Must be at least $minLength characters';
      }
      return null;
    };
  }

  static String? Function(String?) maxLength(int maxLength) {
    return (String? value) {
      if (value == null || value.isEmpty) return null;
      
      if (value.length > maxLength) {
        return 'Must be no more than $maxLength characters';
      }
      return null;
    };
  }

  static String? Function(String?) combine(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}

/// Input component information for showcase
class BosoneInputInfo {
  static const String description = '''
The BosoneInput component provides a comprehensive form input solution with consistent styling, validation, and accessibility support. It supports multiple variants, sizes, and specialized input types.

Features:
• Multiple variants (outlined, filled, underlined)
• Three sizes (small, medium, large)
• Specialized constructors (password, email, textarea)
• Built-in validation support
• Accessibility features
• Consistent styling with design tokens
''';

  static const List<String> variants = [
    'Outlined - Standard input with border',
    'Filled - Input with background fill',
    'Underlined - Minimal input with bottom border',
  ];

  static const List<String> specialTypes = [
    'Password - Secure text input with visibility toggle',
    'Email - Email input with keyboard optimization',
    'Textarea - Multi-line text input',
  ];

  static const List<String> features = [
    'Label with required indicator',
    'Placeholder text support',
    'Helper text and error messages',
    'Prefix and suffix icons',
    'Character counting',
    'Input validation',
  ];

  static const Map<String, String> accessibility = {
    'Labels': 'Proper label association for screen readers',
    'Error Messages': 'Clear error indication and messaging',
    'Focus Management': 'Keyboard navigation support',
    'Touch Targets': 'Adequate touch target sizes',
  };
}
