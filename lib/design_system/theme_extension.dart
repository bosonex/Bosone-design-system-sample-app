import 'package:flutter/material.dart';
import 'dart:ui' show lerpDouble;
import 'tokens/tokens.dart';

/// Custom ThemeExtension to hold Bosone design tokens
/// This provides easy access to spacing, radius, and shadows through the theme
class BosoneTokens extends ThemeExtension<BosoneTokens> {
  final double spacingXs, spacingSm, spacingMd, spacingLg, spacingXl, spacingXxl;
  final double radiusSmall, radiusMedium, radiusLarge;
  final BoxShadow shadowLevel1, shadowLevel2, shadowLevel3, shadowLevel4, shadowLevel5;

  const BosoneTokens({
    required this.spacingXs,
    required this.spacingSm,
    required this.spacingMd,
    required this.spacingLg,
    required this.spacingXl,
    required this.spacingXxl,
    required this.radiusSmall,
    required this.radiusMedium,
    required this.radiusLarge,
    required this.shadowLevel1,
    required this.shadowLevel2,
    required this.shadowLevel3,
    required this.shadowLevel4,
    required this.shadowLevel5,
  });

  /// Light theme tokens
  static const BosoneTokens light = BosoneTokens(
    spacingXs: 4.0,
    spacingSm: 8.0,
    spacingMd: 16.0,
    spacingLg: 24.0,
    spacingXl: 32.0,
    spacingXxl: 64.0,
    radiusSmall: 4.0,
    radiusMedium: 8.0,
    radiusLarge: 16.0,
    shadowLevel1: BoxShadow(
      color: Color(0x33000000), // rgba(0,0,0,0.20)
      offset: Offset(0, 1),
      blurRadius: 2,
    ),
    shadowLevel2: BoxShadow(
      color: Color(0x2E000000), // rgba(0,0,0,0.18)
      offset: Offset(0, 3),
      blurRadius: 6,
    ),
    shadowLevel3: BoxShadow(
      color: Color(0x26000000), // rgba(0,0,0,0.15)
      offset: Offset(0, 6),
      blurRadius: 12,
    ),
    shadowLevel4: BoxShadow(
      color: Color(0x1A000000), // rgba(0,0,0,0.10)
      offset: Offset(0, 8),
      blurRadius: 16,
    ),
    shadowLevel5: BoxShadow(
      color: Color(0x1A000000), // rgba(0,0,0,0.10)
      offset: Offset(0, 16),
      blurRadius: 24,
    ),
  );

  /// Dark theme tokens
  static const BosoneTokens dark = BosoneTokens(
    spacingXs: 4.0,
    spacingSm: 8.0,
    spacingMd: 16.0,
    spacingLg: 24.0,
    spacingXl: 32.0,
    spacingXxl: 64.0,
    radiusSmall: 4.0,
    radiusMedium: 8.0,
    radiusLarge: 16.0,
    shadowLevel1: BoxShadow(
      color: Color(0x80000000), // rgba(0,0,0,0.50)
      offset: Offset(0, 1),
      blurRadius: 2,
    ),
    shadowLevel2: BoxShadow(
      color: Color(0x73000000), // rgba(0,0,0,0.45)
      offset: Offset(0, 3),
      blurRadius: 6,
    ),
    shadowLevel3: BoxShadow(
      color: Color(0x66000000), // rgba(0,0,0,0.40)
      offset: Offset(0, 6),
      blurRadius: 12,
    ),
    shadowLevel4: BoxShadow(
      color: Color(0x59000000), // rgba(0,0,0,0.35)
      offset: Offset(0, 8),
      blurRadius: 16,
    ),
    shadowLevel5: BoxShadow(
      color: Color(0x4D000000), // rgba(0,0,0,0.30)
      offset: Offset(0, 16),
      blurRadius: 24,
    ),
  );

  @override
  BosoneTokens copyWith({
    double? spacingXs,
    double? spacingSm,
    double? spacingMd,
    double? spacingLg,
    double? spacingXl,
    double? spacingXxl,
    double? radiusSmall,
    double? radiusMedium,
    double? radiusLarge,
    BoxShadow? shadowLevel1,
    BoxShadow? shadowLevel2,
    BoxShadow? shadowLevel3,
    BoxShadow? shadowLevel4,
    BoxShadow? shadowLevel5,
  }) {
    return BosoneTokens(
      spacingXs: spacingXs ?? this.spacingXs,
      spacingSm: spacingSm ?? this.spacingSm,
      spacingMd: spacingMd ?? this.spacingMd,
      spacingLg: spacingLg ?? this.spacingLg,
      spacingXl: spacingXl ?? this.spacingXl,
      spacingXxl: spacingXxl ?? this.spacingXxl,
      radiusSmall: radiusSmall ?? this.radiusSmall,
      radiusMedium: radiusMedium ?? this.radiusMedium,
      radiusLarge: radiusLarge ?? this.radiusLarge,
      shadowLevel1: shadowLevel1 ?? this.shadowLevel1,
      shadowLevel2: shadowLevel2 ?? this.shadowLevel2,
      shadowLevel3: shadowLevel3 ?? this.shadowLevel3,
      shadowLevel4: shadowLevel4 ?? this.shadowLevel4,
      shadowLevel5: shadowLevel5 ?? this.shadowLevel5,
    );
  }

  @override
  BosoneTokens lerp(ThemeExtension<BosoneTokens>? other, double t) {
    if (other is! BosoneTokens) return this;
    return BosoneTokens(
      spacingXs: lerpDouble(spacingXs, other.spacingXs, t)!,
      spacingSm: lerpDouble(spacingSm, other.spacingSm, t)!,
      spacingMd: lerpDouble(spacingMd, other.spacingMd, t)!,
      spacingLg: lerpDouble(spacingLg, other.spacingLg, t)!,
      spacingXl: lerpDouble(spacingXl, other.spacingXl, t)!,
      spacingXxl: lerpDouble(spacingXxl, other.spacingXxl, t)!,
      radiusSmall: lerpDouble(radiusSmall, other.radiusSmall, t)!,
      radiusMedium: lerpDouble(radiusMedium, other.radiusMedium, t)!,
      radiusLarge: lerpDouble(radiusLarge, other.radiusLarge, t)!,
      shadowLevel1: BoxShadow.lerp(shadowLevel1, other.shadowLevel1, t) ?? other.shadowLevel1,
      shadowLevel2: BoxShadow.lerp(shadowLevel2, other.shadowLevel2, t) ?? other.shadowLevel2,
      shadowLevel3: BoxShadow.lerp(shadowLevel3, other.shadowLevel3, t) ?? other.shadowLevel3,
      shadowLevel4: BoxShadow.lerp(shadowLevel4, other.shadowLevel4, t) ?? other.shadowLevel4,
      shadowLevel5: BoxShadow.lerp(shadowLevel5, other.shadowLevel5, t) ?? other.shadowLevel5,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is BosoneTokens &&
      spacingXs == other.spacingXs &&
      spacingSm == other.spacingSm &&
      spacingMd == other.spacingMd &&
      spacingLg == other.spacingLg &&
      spacingXl == other.spacingXl &&
      spacingXxl == other.spacingXxl &&
      radiusSmall == other.radiusSmall &&
      radiusMedium == other.radiusMedium &&
      radiusLarge == other.radiusLarge &&
      shadowLevel1 == other.shadowLevel1 &&
      shadowLevel2 == other.shadowLevel2 &&
      shadowLevel3 == other.shadowLevel3 &&
      shadowLevel4 == other.shadowLevel4 &&
      shadowLevel5 == other.shadowLevel5;

  @override
  int get hashCode => Object.hash(
    spacingXs, spacingSm, spacingMd, spacingLg, spacingXl, spacingXxl,
    radiusSmall, radiusMedium, radiusLarge,
    shadowLevel1, shadowLevel2, shadowLevel3, shadowLevel4, shadowLevel5,
  );
}

/// Extension to easily access BosoneTokens from BuildContext
extension BosoneTokensExtension on BuildContext {
  BosoneTokens get tokens => Theme.of(this).extension<BosoneTokens>()!;
}
