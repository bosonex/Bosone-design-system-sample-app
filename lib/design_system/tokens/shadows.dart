import 'package:flutter/material.dart';
import 'colors.dart';

/// Bosone Design System Shadow Tokens
/// 
/// This file contains all shadow tokens used throughout the design system.
/// Shadows provide depth and hierarchy to UI elements.
class BosoneShadows {
  BosoneShadows._();

  // ===== SHADOW COLORS =====
  static const Color shadowColor = Color(0x1A000000); // 10% black
  static const Color shadowColorLight = Color(0x0D000000); // 5% black
  static const Color shadowColorDark = Color(0x33000000); // 20% black

  // ===== ELEVATION SHADOWS (Updated to match your tokens) =====
  
  /// No shadow - for flat elements
  static const List<BoxShadow> none = [];

  /// Level 1 shadow - matches your level1 token
  static const List<BoxShadow> level1Light = [
    BoxShadow(
      color: Color(0x33000000), // rgba(0,0,0,0.20)
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> level1Dark = [
    BoxShadow(
      color: Color(0x80000000), // rgba(0,0,0,0.50)
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  /// Level 2 shadow - matches your level2 token
  static const List<BoxShadow> level2Light = [
    BoxShadow(
      color: Color(0x2E000000), // rgba(0,0,0,0.18)
      offset: Offset(0, 3),
      blurRadius: 6,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> level2Dark = [
    BoxShadow(
      color: Color(0x73000000), // rgba(0,0,0,0.45)
      offset: Offset(0, 3),
      blurRadius: 6,
      spreadRadius: 0,
    ),
  ];

  /// Legacy shadows for compatibility
  static const List<BoxShadow> xs = level1Light;
  static const List<BoxShadow> sm = level2Light;

  /// Medium shadow - for cards and panels
  static const List<BoxShadow> md = [
    BoxShadow(
      color: shadowColor,
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    BoxShadow(
      color: shadowColorLight,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -1,
    ),
  ];

  /// Large shadow - for dropdowns and overlays
  static const List<BoxShadow> lg = [
    BoxShadow(
      color: shadowColor,
      offset: Offset(0, 10),
      blurRadius: 15,
      spreadRadius: -3,
    ),
    BoxShadow(
      color: shadowColorLight,
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -2,
    ),
  ];

  /// Extra large shadow - for modals and major overlays
  static const List<BoxShadow> xl = [
    BoxShadow(
      color: shadowColor,
      offset: Offset(0, 20),
      blurRadius: 25,
      spreadRadius: -5,
    ),
    BoxShadow(
      color: shadowColorLight,
      offset: Offset(0, 10),
      blurRadius: 10,
      spreadRadius: -5,
    ),
  ];

  /// Double extra large shadow - for major dialogs
  static const List<BoxShadow> xxl = [
    BoxShadow(
      color: shadowColor,
      offset: Offset(0, 25),
      blurRadius: 50,
      spreadRadius: -12,
    ),
    BoxShadow(
      color: shadowColorLight,
      offset: Offset(0, 16),
      blurRadius: 16,
      spreadRadius: -8,
    ),
  ];

  // ===== COLORED SHADOWS =====
  
  /// Primary colored shadow for brand elements
  static List<BoxShadow> get primaryShadow => [
    BoxShadow(
      color: BosoneColors.primary500.withOpacity(0.25),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  /// Success colored shadow for success states
  static List<BoxShadow> get successShadow => [
    BoxShadow(
      color: BosoneColors.success500.withOpacity(0.25),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  /// Warning colored shadow for warning states
  static List<BoxShadow> get warningShadow => [
    BoxShadow(
      color: BosoneColors.warning500.withOpacity(0.25),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  /// Error colored shadow for error states
  static List<BoxShadow> get errorShadow => [
    BoxShadow(
      color: BosoneColors.error500.withOpacity(0.25),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  // ===== INNER SHADOWS (using inset property simulation) =====
  
  /// Inner shadow for pressed/inset elements
  static const List<BoxShadow> inner = [
    BoxShadow(
      color: shadowColor,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];

  // ===== GLOW EFFECTS =====
  
  /// Soft glow effect
  static List<BoxShadow> get glowSoft => [
    BoxShadow(
      color: BosoneColors.primary500.withOpacity(0.15),
      offset: const Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Medium glow effect
  static List<BoxShadow> get glowMedium => [
    BoxShadow(
      color: BosoneColors.primary500.withOpacity(0.25),
      offset: const Offset(0, 0),
      blurRadius: 30,
      spreadRadius: 0,
    ),
  ];

  /// Strong glow effect
  static List<BoxShadow> get glowStrong => [
    BoxShadow(
      color: BosoneColors.primary500.withOpacity(0.35),
      offset: const Offset(0, 0),
      blurRadius: 40,
      spreadRadius: 0,
    ),
  ];

  // ===== SHADOW TOKENS FOR SHOWCASE =====
  static const List<ShadowToken> elevationShadows = [
    ShadowToken('None', 'none', 'No shadow for flat elements'),
    ShadowToken('XS', 'xs', 'Subtle shadow for slightly elevated elements'),
    ShadowToken('SM', 'sm', 'Small shadow for buttons and small components'),
    ShadowToken('MD', 'md', 'Medium shadow for cards and panels'),
    ShadowToken('LG', 'lg', 'Large shadow for dropdowns and overlays'),
    ShadowToken('XL', 'xl', 'Extra large shadow for modals'),
    ShadowToken('XXL', 'xxl', 'Double extra large shadow for major dialogs'),
  ];

  static const List<ShadowToken> coloredShadows = [
    ShadowToken('Primary', 'primaryShadow', 'Primary colored shadow for brand elements'),
    ShadowToken('Success', 'successShadow', 'Success colored shadow'),
    ShadowToken('Warning', 'warningShadow', 'Warning colored shadow'),
    ShadowToken('Error', 'errorShadow', 'Error colored shadow'),
  ];

  static const List<ShadowToken> specialEffects = [
    ShadowToken('Inner', 'inner', 'Inner shadow for pressed/inset elements'),
    ShadowToken('Glow Soft', 'glowSoft', 'Soft glow effect'),
    ShadowToken('Glow Medium', 'glowMedium', 'Medium glow effect'),
    ShadowToken('Glow Strong', 'glowStrong', 'Strong glow effect'),
  ];

  // ===== ALL SHADOW CATEGORIES =====
  static const Map<String, List<ShadowToken>> allShadowCategories = {
    'Elevation': elevationShadows,
    'Colored': coloredShadows,
    'Special Effects': specialEffects,
  };

  // ===== HELPER METHOD TO GET SHADOW BY NAME =====
  static List<BoxShadow> getShadow(String shadowName) {
    switch (shadowName) {
      case 'none': return none;
      case 'xs': return xs;
      case 'sm': return sm;
      case 'md': return md;
      case 'lg': return lg;
      case 'xl': return xl;
      case 'xxl': return xxl;
      case 'primaryShadow': return primaryShadow;
      case 'successShadow': return successShadow;
      case 'warningShadow': return warningShadow;
      case 'errorShadow': return errorShadow;
      case 'inner': return inner;
      case 'glowSoft': return glowSoft;
      case 'glowMedium': return glowMedium;
      case 'glowStrong': return glowStrong;
      default: return none;
    }
  }
}

/// Shadow token model for displaying shadows in the design system
class ShadowToken {
  final String name;
  final String tokenName;
  final String description;
  
  const ShadowToken(this.name, this.tokenName, this.description);
  
  List<BoxShadow> get shadow => BosoneShadows.getShadow(tokenName);
  
  /// Returns a CSS-like representation of the shadow
  String get cssValue {
    if (shadow.isEmpty) return 'none';
    
    final shadowStrings = shadow.map((s) {
      final x = s.offset.dx.toInt();
      final y = s.offset.dy.toInt();
      final blur = s.blurRadius.toInt();
      final spread = s.spreadRadius.toInt();
      final color = '#${s.color.value.toRadixString(16).substring(2)}';
      
      if (spread == 0) {
        return '${x}px ${y}px ${blur}px $color';
      } else {
        return '${x}px ${y}px ${blur}px ${spread}px $color';
      }
    }).join(', ');
    
    return shadowStrings;
  }
  
  /// Returns elevation level for Material Design compatibility
  int get elevationLevel {
    switch (tokenName) {
      case 'none': return 0;
      case 'xs': return 1;
      case 'sm': return 2;
      case 'md': return 4;
      case 'lg': return 8;
      case 'xl': return 16;
      case 'xxl': return 24;
      default: return 0;
    }
  }
}
