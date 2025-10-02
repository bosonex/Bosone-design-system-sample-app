import 'package:flutter/material.dart';
import '../../tokens/tokens.dart';

/// Bosone Design System Card Component
/// 
/// A flexible card component that provides consistent styling and layout
/// options following the design system tokens.
class BosoneCard extends StatelessWidget {
  const BosoneCard({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.elevation = BosoneCardElevation.medium,
    this.variant = BosoneCardVariant.default_,
    this.borderRadius,
    this.onTap,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  });

  /// Factory constructor for elevated card
  const BosoneCard.elevated({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  }) : elevation = BosoneCardElevation.high,
       variant = BosoneCardVariant.default_;

  /// Factory constructor for outlined card
  const BosoneCard.outlined({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  }) : elevation = BosoneCardElevation.none,
       variant = BosoneCardVariant.outlined;

  /// Factory constructor for filled card
  const BosoneCard.filled({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  }) : elevation = BosoneCardElevation.low,
       variant = BosoneCardVariant.filled;

  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BosoneCardElevation elevation;
  final BosoneCardVariant variant;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final cardDecoration = _getCardDecoration();
    final defaultPadding = EdgeInsets.all(BosoneSpacing.componentPaddingMD);
    
    Widget cardContent = Container(
      width: width,
      height: height,
      decoration: cardDecoration,
      child: child != null 
        ? Padding(
            padding: padding ?? defaultPadding,
            child: child,
          )
        : null,
    );

    if (onTap != null) {
      cardContent = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius ?? BosoneBorderRadius.cardRadius,
          child: cardContent,
        ),
      );
    }

    if (margin != null) {
      cardContent = Padding(
        padding: margin!,
        child: cardContent,
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BosoneBorderRadius.cardRadius,
      clipBehavior: clipBehavior,
      child: cardContent,
    );
  }

  BoxDecoration _getCardDecoration() {
    return BoxDecoration(
      color: _getBackgroundColor(),
      borderRadius: borderRadius ?? BosoneBorderRadius.cardRadius,
      border: _getBorder(),
      boxShadow: _getShadow(),
    );
  }

  Color _getBackgroundColor() {
    switch (variant) {
      case BosoneCardVariant.default_:
        return BosoneColors.surfacePrimary;
      case BosoneCardVariant.outlined:
        return BosoneColors.surfacePrimary;
      case BosoneCardVariant.filled:
        return BosoneColors.surfaceSecondary;
    }
  }

  Border? _getBorder() {
    switch (variant) {
      case BosoneCardVariant.outlined:
        return Border.all(
          color: BosoneColors.borderPrimary,
          width: 1.0,
        );
      case BosoneCardVariant.default_:
      case BosoneCardVariant.filled:
        return null;
    }
  }

  List<BoxShadow>? _getShadow() {
    switch (elevation) {
      case BosoneCardElevation.none:
        return null;
      case BosoneCardElevation.low:
        return BosoneShadows.xs;
      case BosoneCardElevation.medium:
        return BosoneShadows.sm;
      case BosoneCardElevation.high:
        return BosoneShadows.md;
      case BosoneCardElevation.highest:
        return BosoneShadows.lg;
    }
  }
}

/// Specialized card for content with header, body, and footer
class BosoneContentCard extends StatelessWidget {
  const BosoneContentCard({
    super.key,
    this.header,
    this.body,
    this.footer,
    this.elevation = BosoneCardElevation.medium,
    this.variant = BosoneCardVariant.default_,
    this.onTap,
    this.headerPadding,
    this.bodyPadding,
    this.footerPadding,
    this.dividerColor,
    this.showDividers = true,
  });

  final Widget? header;
  final Widget? body;
  final Widget? footer;
  final BosoneCardElevation elevation;
  final BosoneCardVariant variant;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? headerPadding;
  final EdgeInsetsGeometry? bodyPadding;
  final EdgeInsetsGeometry? footerPadding;
  final Color? dividerColor;
  final bool showDividers;

  @override
  Widget build(BuildContext context) {
    final defaultPadding = EdgeInsets.all(BosoneSpacing.componentPaddingMD);
    final dividerColorFinal = dividerColor ?? BosoneColors.borderSecondary;

    return BosoneCard(
      elevation: elevation,
      variant: variant,
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null) ...[
            Padding(
              padding: headerPadding ?? defaultPadding,
              child: header,
            ),
            if (showDividers && (body != null || footer != null))
              Divider(
                height: 1,
                thickness: 1,
                color: dividerColorFinal,
              ),
          ],
          if (body != null) ...[
            Padding(
              padding: bodyPadding ?? defaultPadding,
              child: body,
            ),
            if (showDividers && footer != null)
              Divider(
                height: 1,
                thickness: 1,
                color: dividerColorFinal,
              ),
          ],
          if (footer != null)
            Padding(
              padding: footerPadding ?? defaultPadding,
              child: footer,
            ),
        ],
      ),
    );
  }
}

/// Image card with overlay content
class BosoneImageCard extends StatelessWidget {
  const BosoneImageCard({
    super.key,
    required this.imageProvider,
    this.overlay,
    this.overlayAlignment = Alignment.bottomLeft,
    this.overlayPadding,
    this.elevation = BosoneCardElevation.medium,
    this.onTap,
    this.width,
    this.height = 200.0,
    this.fit = BoxFit.cover,
  });

  final ImageProvider imageProvider;
  final Widget? overlay;
  final Alignment overlayAlignment;
  final EdgeInsetsGeometry? overlayPadding;
  final BosoneCardElevation elevation;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return BosoneCard(
      elevation: elevation,
      onTap: onTap,
      padding: EdgeInsets.zero,
      width: width,
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image(
              image: imageProvider,
              fit: fit,
            ),
          ),
          if (overlay != null)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.6),
                    ],
                  ),
                ),
              ),
            ),
          if (overlay != null)
            Positioned.fill(
              child: Align(
                alignment: overlayAlignment,
                child: Padding(
                  padding: overlayPadding ?? 
                    EdgeInsets.all(BosoneSpacing.componentPaddingMD),
                  child: overlay,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Card elevation enum
enum BosoneCardElevation {
  none,
  low,
  medium,
  high,
  highest,
}

/// Card variant enum
enum BosoneCardVariant {
  default_,
  outlined,
  filled,
}

/// Card component information for showcase
class BosoneCardInfo {
  static const String description = '''
The BosoneCard component provides a flexible container with consistent styling and elevation. It supports multiple variants and specialized layouts for different content types.

Features:
• Multiple elevation levels
• Variant styles (default, outlined, filled)
• Interactive support with onTap
• Specialized content cards with header/body/footer
• Image cards with overlay support
• Consistent styling with design tokens
''';

  static const List<String> variants = [
    'Default - Standard card with shadow',
    'Outlined - Card with border instead of shadow',
    'Filled - Card with background fill',
  ];

  static const List<String> elevations = [
    'None - Flat card without shadow',
    'Low - Subtle elevation',
    'Medium - Standard card elevation',
    'High - Prominent elevation',
    'Highest - Maximum elevation for overlays',
  ];

  static const List<String> specializations = [
    'BosoneContentCard - Structured content with header/body/footer',
    'BosoneImageCard - Image card with overlay content',
  ];

  static const Map<String, String> useCases = {
    'Content Cards': 'Articles, blog posts, product information',
    'Action Cards': 'Interactive cards that trigger actions',
    'Media Cards': 'Image galleries, video thumbnails',
    'Info Cards': 'Statistics, metrics, quick information',
    'Navigation Cards': 'Category navigation, feature highlights',
  };
}
