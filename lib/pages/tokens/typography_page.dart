import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system/design_system.dart';

/// Typography showcase page displaying all typography tokens with interactive features
class TypographyPage extends StatefulWidget {
  const TypographyPage({super.key});

  @override
  State<TypographyPage> createState() => _TypographyPageState();
}

class _TypographyPageState extends State<TypographyPage> {
  String _selectedCategory = 'Display';
  String _sampleText = 'The quick brown fox jumps over the lazy dog';
  bool _showMetrics = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(BosoneSpacing.containerPaddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: BosoneSpacing.sectionSpacingSM),
            _buildControls(),
            SizedBox(height: BosoneSpacing.sectionSpacingSM),
            _buildTypographyStyles(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildFontInformation(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildUsageGuidelines(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Typography',
          style: BosoneTypography.heading1.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space4),
        Text(
          'Typography tokens define the text styles used throughout the design system, including font families, sizes, weights, and line heights.',
          style: BosoneTypography.bodyLarge.copyWith(
            color: BosoneColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildControls() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Controls',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space4),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: _buildCategorySelector(),
              ),
              SizedBox(width: BosoneSpacing.space4),
              Expanded(
                flex: 1,
                child: _buildMetricsToggle(),
              ),
            ],
          ),
          SizedBox(height: BosoneSpacing.space4),
          _buildSampleTextInput(),
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      decoration: const InputDecoration(
        labelText: 'Typography Category',
        border: OutlineInputBorder(),
      ),
      items: BosoneTypography.allStyles.keys.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedCategory = value;
          });
        }
      },
    );
  }

  Widget _buildMetricsToggle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Show Metrics',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(width: BosoneSpacing.space2),
        Switch(
          value: _showMetrics,
          onChanged: (value) {
            setState(() {
              _showMetrics = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildSampleTextInput() {
    return BosoneInput(
      label: 'Sample Text',
      initialValue: _sampleText,
      placeholder: 'Enter custom text to preview',
      onChanged: (value) {
        setState(() {
          _sampleText = value;
        });
      },
    );
  }

  Widget _buildTypographyStyles() {
    final styles = BosoneTypography.allStyles[_selectedCategory] ?? [];
    
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_selectedCategory Styles',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          ...styles.map((style) => _buildTypographyStyleCard(style)),
        ],
      ),
    );
  }

  Widget _buildTypographyStyleCard(TypographyToken token) {
    return Container(
      margin: EdgeInsets.only(bottom: BosoneSpacing.space6),
      child: BosoneCard(
        elevation: BosoneCardElevation.low,
        onTap: () => _copyStyleToClipboard(token),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Style preview
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(BosoneSpacing.componentPaddingLG),
              decoration: BoxDecoration(
                color: BosoneColors.backgroundSecondary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(BosoneBorderRadius.lg),
                  topRight: Radius.circular(BosoneBorderRadius.lg),
                ),
              ),
              child: Text(
                _sampleText,
                style: token.textStyle.copyWith(
                  color: BosoneColors.textPrimary,
                ),
              ),
            ),
            
            // Style information
            Padding(
              padding: EdgeInsets.all(BosoneSpacing.componentPaddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        token.name,
                        style: BosoneTypography.labelLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        token.styleName,
                        style: BosoneTypography.caption.copyWith(
                          color: BosoneColors.textSecondary,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: BosoneSpacing.space2),
                  Text(
                    token.description,
                    style: BosoneTypography.bodySmall.copyWith(
                      color: BosoneColors.textSecondary,
                    ),
                  ),
                  if (_showMetrics) ...[
                    SizedBox(height: BosoneSpacing.space4),
                    _buildStyleMetrics(token),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStyleMetrics(TypographyToken token) {
    return Container(
      padding: EdgeInsets.all(BosoneSpacing.space3),
      decoration: BoxDecoration(
        color: BosoneColors.backgroundTertiary,
        borderRadius: BosoneBorderRadius.radiusSM,
      ),
      child: Column(
        children: [
          _buildMetricRow('Font Family', token.fontFamily),
          _buildMetricRow('Font Size', '${token.fontSize.toInt()}px'),
          _buildMetricRow('Font Weight', _getFontWeightName(token.fontWeight)),
          _buildMetricRow('Line Height', token.height.toStringAsFixed(2)),
          _buildMetricRow('Letter Spacing', '${token.letterSpacing.toStringAsFixed(3)}em'),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: BosoneSpacing.space1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: BosoneTypography.caption.copyWith(
              color: BosoneColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: BosoneTypography.caption.copyWith(
              color: BosoneColors.textPrimary,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFontInformation() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Font Information',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          _buildFontFamilyCard('Primary Font', BosoneTypography.primaryFontFamily, 'Inter', 'Used for body text, labels, and UI elements'),
          SizedBox(height: BosoneSpacing.space4),
          _buildFontFamilyCard('Display Font', BosoneTypography.displayFontFamily, 'Poppins', 'Used for headings and display text'),
          SizedBox(height: BosoneSpacing.space4),
          _buildFontFamilyCard('Monospace Font', BosoneTypography.secondaryFontFamily, 'Roboto Mono', 'Used for code and technical content'),
        ],
      ),
    );
  }

  Widget _buildFontFamilyCard(String title, String fontFamily, String displayName, String description) {
    return Container(
      padding: EdgeInsets.all(BosoneSpacing.componentPaddingMD),
      decoration: BoxDecoration(
        color: BosoneColors.backgroundSecondary,
        borderRadius: BosoneBorderRadius.radiusMD,
        border: Border.all(color: BosoneColors.borderSecondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: BosoneTypography.labelLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                fontFamily,
                style: BosoneTypography.caption.copyWith(
                  color: BosoneColors.textSecondary,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
          SizedBox(height: BosoneSpacing.space2),
          Text(
            'Aa Bb Cc Dd Ee Ff Gg Hh Ii Jj Kk Ll Mm Nn Oo Pp Qq Rr Ss Tt Uu Vv Ww Xx Yy Zz',
            style: TextStyle(
              fontFamily: displayName,
              fontSize: 18,
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space2),
          Text(
            '0123456789 !@#\$%^&*()_+-=[]{}|;:,.<>?',
            style: TextStyle(
              fontFamily: displayName,
              fontSize: 16,
              color: BosoneColors.textSecondary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space3),
          Text(
            description,
            style: BosoneTypography.bodySmall.copyWith(
              color: BosoneColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsageGuidelines() {
    final guidelines = TokenUsageGuidelines.getGuidelines(TokenCategory.typography);
    
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Usage Guidelines',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          ...guidelines.map((guideline) => Padding(
            padding: EdgeInsets.only(bottom: BosoneSpacing.space3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: EdgeInsets.only(
                    top: 6,
                    right: BosoneSpacing.space3,
                  ),
                  decoration: BoxDecoration(
                    color: BosoneColors.primary500,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Text(
                    guideline,
                    style: BosoneTypography.bodyMedium.copyWith(
                      color: BosoneColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  String _getFontWeightName(FontWeight fontWeight) {
    switch (fontWeight) {
      case FontWeight.w100: return 'Thin (100)';
      case FontWeight.w200: return 'Extra Light (200)';
      case FontWeight.w300: return 'Light (300)';
      case FontWeight.w400: return 'Regular (400)';
      case FontWeight.w500: return 'Medium (500)';
      case FontWeight.w600: return 'Semi Bold (600)';
      case FontWeight.w700: return 'Bold (700)';
      case FontWeight.w800: return 'Extra Bold (800)';
      case FontWeight.w900: return 'Black (900)';
      default: return 'Regular (400)';
    }
  }

  void _copyStyleToClipboard(TypographyToken token) {
    final styleInfo = 'BosoneTypography.${token.styleName}';
    Clipboard.setData(ClipboardData(text: styleInfo));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied $styleInfo to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
