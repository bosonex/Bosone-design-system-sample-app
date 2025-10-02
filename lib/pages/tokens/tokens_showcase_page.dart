import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

/// Comprehensive tokens showcase page similar to your sample app
class TokensShowcasePage extends StatelessWidget {
  const TokensShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = context.tokens; // Using the extension
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(tokens.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(textTheme),
            SizedBox(height: tokens.spacingLg),
            _buildColorsSection(cs, textTheme, tokens),
            SizedBox(height: tokens.spacingLg),
            _buildTypographySection(textTheme, tokens),
            SizedBox(height: tokens.spacingLg),
            _buildSpacingSection(cs, textTheme, tokens),
            SizedBox(height: tokens.spacingLg),
            _buildRadiusSection(cs, textTheme, tokens),
            SizedBox(height: tokens.spacingLg),
            _buildShadowsSection(cs, textTheme, tokens),
            SizedBox(height: tokens.spacingLg),
            _buildComponentsSection(cs, textTheme, tokens),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bosone Design Tokens',
          style: textTheme.displayMedium?.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Complete showcase of design tokens using Mitr font and your custom color scheme',
          style: textTheme.bodyLarge?.copyWith(
            color: BosoneColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildColorsSection(ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Colors', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        Wrap(
          spacing: tokens.spacingMd,
          runSpacing: tokens.spacingMd,
          children: [
            _buildColorBlock('Primary', cs.primary, cs.onPrimary, textTheme, tokens),
            _buildColorBlock('Secondary', cs.secondary, cs.onSecondary, textTheme, tokens),
            _buildColorBlock('Background', cs.background, cs.onBackground, textTheme, tokens),
            _buildColorBlock('Surface', cs.surface, cs.onSurface, textTheme, tokens),
            _buildColorBlock('Error', cs.error, cs.onError, textTheme, tokens),
          ],
        ),
      ],
    );
  }

  Widget _buildColorBlock(String name, Color color, Color onColor, TextTheme textTheme, BosoneTokens tokens) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(tokens.radiusSmall),
      ),
      child: Center(
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: textTheme.labelSmall?.copyWith(color: onColor),
        ),
      ),
    );
  }

  Widget _buildTypographySection(TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Typography (Mitr Font)', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        Text('Display Large – 57px Regular', style: textTheme.displayLarge),
        Text('Display Medium – 45px Regular', style: textTheme.displayMedium),
        Text('Display Small – 36px Regular', style: textTheme.displaySmall),
        Text('Headline Large – 32px Regular', style: textTheme.headlineLarge),
        Text('Headline Medium – 28px Regular', style: textTheme.headlineMedium),
        Text('Headline Small – 24px Regular', style: textTheme.headlineSmall),
        Text('Title Large – 22px Regular', style: textTheme.titleLarge),
        Text('Title Medium – 16px Medium', style: textTheme.titleMedium),
        Text('Title Small – 14px Medium', style: textTheme.titleSmall),
        Text('Body Large – 16px Regular', style: textTheme.bodyLarge),
        Text('Body Medium – 14px Regular', style: textTheme.bodyMedium),
        Text('Body Small – 12px Regular', style: textTheme.bodySmall),
        Text('Label Large – 14px Medium', style: textTheme.labelLarge),
        Text('Label Medium – 12px Medium', style: textTheme.labelMedium),
        Text('Label Small – 11px Medium', style: textTheme.labelSmall),
      ],
    );
  }

  Widget _buildSpacingSection(ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Spacing Units', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        _buildSpacingRow('XS', tokens.spacingXs, cs, textTheme, tokens),
        _buildSpacingRow('SM', tokens.spacingSm, cs, textTheme, tokens),
        _buildSpacingRow('MD', tokens.spacingMd, cs, textTheme, tokens),
        _buildSpacingRow('LG', tokens.spacingLg, cs, textTheme, tokens),
        _buildSpacingRow('XL', tokens.spacingXl, cs, textTheme, tokens),
        _buildSpacingRow('XXL', tokens.spacingXxl, cs, textTheme, tokens),
      ],
    );
  }

  Widget _buildSpacingRow(String name, double value, ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: tokens.spacingXs),
      child: Row(
        children: [
          Container(width: value, height: 8, color: cs.primary),
          SizedBox(width: tokens.spacingSm),
          Text('$name - ${value.toInt()}px', style: textTheme.bodyLarge),
        ],
      ),
    );
  }

  Widget _buildRadiusSection(ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Border Radius', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        Row(
          children: [
            _buildRadiusBox('Small', tokens.radiusSmall, cs.primary, textTheme, tokens),
            SizedBox(width: tokens.spacingMd),
            _buildRadiusBox('Medium', tokens.radiusMedium, cs.primary, textTheme, tokens),
            SizedBox(width: tokens.spacingMd),
            _buildRadiusBox('Large', tokens.radiusLarge, cs.primary, textTheme, tokens),
          ],
        ),
      ],
    );
  }

  Widget _buildRadiusBox(String name, double radius, Color color, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        SizedBox(height: tokens.spacingXs),
        Text(name, style: textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildShadowsSection(ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Elevation Shadows', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        Wrap(
          spacing: tokens.spacingMd,
          runSpacing: tokens.spacingMd,
          children: [
            _buildElevatedSurface('Level 1', tokens.shadowLevel1, cs, textTheme, tokens),
            _buildElevatedSurface('Level 2', tokens.shadowLevel2, cs, textTheme, tokens),
            _buildElevatedSurface('Level 3', tokens.shadowLevel3, cs, textTheme, tokens),
            _buildElevatedSurface('Level 4', tokens.shadowLevel4, cs, textTheme, tokens),
            _buildElevatedSurface('Level 5', tokens.shadowLevel5, cs, textTheme, tokens),
          ],
        ),
      ],
    );
  }

  Widget _buildElevatedSurface(String label, BoxShadow shadow, ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 50,
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(tokens.radiusSmall),
            boxShadow: [shadow],
          ),
        ),
        SizedBox(height: tokens.spacingXs),
        Text(label, style: textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildComponentsSection(ColorScheme cs, TextTheme textTheme, BosoneTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Components', style: textTheme.headlineSmall),
        SizedBox(height: tokens.spacingSm),
        
        // Buttons
        Text('Buttons:', style: textTheme.titleMedium),
        SizedBox(height: tokens.spacingXs),
        Wrap(
          spacing: tokens.spacingMd,
          children: [
            BosoneButton.primary(onPressed: () {}, child: const Text('Primary Button')),
            BosoneButton.secondary(onPressed: () {}, child: const Text('Secondary Button')),
            BosoneButton.outline(onPressed: () {}, child: const Text('Outline Button')),
          ],
        ),
        SizedBox(height: tokens.spacingMd),
        
        // Text Fields
        Text('Text Fields:', style: textTheme.titleMedium),
        SizedBox(height: tokens.spacingXs),
        const BosoneInput(
          label: 'Email',
          placeholder: 'john@example.com',
        ),
        SizedBox(height: tokens.spacingSm),
        const BosoneInput(
          label: 'Password',
          placeholder: 'Enter password',
          errorText: 'Password is required',
        ),
        SizedBox(height: tokens.spacingMd),
        
        // Cards
        Text('Cards:', style: textTheme.titleMedium),
        SizedBox(height: tokens.spacingXs),
        BosoneCard(
          child: Padding(
            padding: EdgeInsets.all(tokens.spacingMd),
            child: Text('This is a card using your design tokens', style: textTheme.bodyLarge),
          ),
        ),
      ],
    );
  }
}
