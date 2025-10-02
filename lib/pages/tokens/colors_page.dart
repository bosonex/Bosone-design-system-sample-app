import 'package:flutter/material.dart' hide ColorSwatch;
import 'package:flutter/services.dart';
import '../../design_system/design_system.dart';
import '../../utils/responsive_helper.dart';

/// Colors showcase page displaying all color tokens with interactive features
class ColorsPage extends StatefulWidget {
  const ColorsPage({super.key});

  @override
  State<ColorsPage> createState() => _ColorsPageState();
}

class _ColorsPageState extends State<ColorsPage> {
  String _selectedPalette = 'Primary';
  bool _showAccessibilityInfo = false;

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
            _buildColorPalette(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildSemanticColors(),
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
          'Colors',
          style: BosoneTypography.heading1.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space4),
        Text(
          'Color tokens provide consistent color usage across the design system. Each color has semantic meaning and accessibility considerations.',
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
                child: _buildPaletteSelector(),
              ),
              SizedBox(width: BosoneSpacing.space4),
              _buildAccessibilityToggle(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaletteSelector() {
    return DropdownButtonFormField<String>(
      value: _selectedPalette,
      decoration: const InputDecoration(
        labelText: 'Color Palette',
        border: OutlineInputBorder(),
      ),
      items: BosoneColors.allPalettes.keys.map((palette) {
        return DropdownMenuItem(
          value: palette,
          child: Text(palette),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedPalette = value;
          });
        }
      },
    );
  }

  Widget _buildAccessibilityToggle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Accessibility Info',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(width: BosoneSpacing.space2),
        Switch(
          value: _showAccessibilityInfo,
          onChanged: (value) {
            setState(() {
              _showAccessibilityInfo = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildColorPalette() {
    final palette = BosoneColors.allPalettes[_selectedPalette] ?? [];
    
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_selectedPalette Palette',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          ResponsiveGrid(
            mobileColumns: 2,
            tabletColumns: 3,
            desktopColumns: 4,
            aspectRatio: 1.6,
            spacing: BosoneSpacing.space4,
            children: palette.map((colorSwatch) {
              return _buildColorSwatch(colorSwatch);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildColorSwatch(ColorSwatch colorSwatch) {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      onTap: () => _copyColorToClipboard(colorSwatch),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: colorSwatch.color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(BosoneBorderRadius.md),
                  topRight: Radius.circular(BosoneBorderRadius.md),
                ),
              ),
            ),
          ),
          Container(
            height: 70, // Fixed height to prevent overflow
            padding: EdgeInsets.all(BosoneSpacing.space2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    colorSwatch.name,
                    style: BosoneTypography.labelSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  colorSwatch.hexValue,
                  style: BosoneTypography.caption.copyWith(
                    color: BosoneColors.textSecondary,
                  ),
                ),
                if (_showAccessibilityInfo)
                  Flexible(
                    child: _buildAccessibilityIndicator(colorSwatch),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessibilityIndicator(ColorSwatch colorSwatch) {
    final isAccessibleOnWhite = colorSwatch.isAccessible(Colors.white);
    final isAccessibleOnBlack = colorSwatch.isAccessible(Colors.black);
    
    return Row(
      children: [
        _buildAccessibilityDot(isAccessibleOnWhite, 'On White'),
        SizedBox(width: BosoneSpacing.space1),
        _buildAccessibilityDot(isAccessibleOnBlack, 'On Black'),
      ],
    );
  }

  Widget _buildAccessibilityDot(bool isAccessible, String tooltip) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: isAccessible ? BosoneColors.success500 : BosoneColors.error500,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildSemanticColors() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Semantic Colors',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space4),
          Text(
            'Semantic colors have specific meanings and use cases in the design system.',
            style: BosoneTypography.bodyMedium.copyWith(
              color: BosoneColors.textSecondary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          _buildSemanticColorGrid(),
        ],
      ),
    );
  }

  Widget _buildSemanticColorGrid() {
    final semanticColors = [
      _SemanticColor('Text Primary', BosoneColors.textPrimary, 'Main text content'),
      _SemanticColor('Text Secondary', BosoneColors.textSecondary, 'Secondary text content'),
      _SemanticColor('Text Tertiary', BosoneColors.textTertiary, 'Tertiary text content'),
      _SemanticColor('Background Primary', BosoneColors.backgroundPrimary, 'Main background'),
      _SemanticColor('Background Secondary', BosoneColors.backgroundSecondary, 'Secondary background'),
      _SemanticColor('Border Primary', BosoneColors.borderPrimary, 'Default borders'),
      _SemanticColor('Border Focus', BosoneColors.borderFocus, 'Focused elements'),
      _SemanticColor('Surface Primary', BosoneColors.surfacePrimary, 'Card surfaces'),
    ];

    return ResponsiveGrid(
      mobileColumns: 1,
      tabletColumns: 2,
      desktopColumns: 4,
      aspectRatio: 1.5,
      spacing: BosoneSpacing.space4,
      children: semanticColors.map((semanticColor) {
        return _buildSemanticColorCard(semanticColor);
      }).toList(),
    );
  }

  Widget _buildSemanticColorCard(_SemanticColor semanticColor) {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      onTap: () => _copyColorToClipboard(
        ColorSwatch(semanticColor.name, semanticColor.color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                color: semanticColor.color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(BosoneBorderRadius.md),
                  topRight: Radius.circular(BosoneBorderRadius.md),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.all(BosoneSpacing.space3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    semanticColor.name,
                    style: BosoneTypography.labelSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: BosoneSpacing.space1),
                  Text(
                    semanticColor.description,
                    style: BosoneTypography.caption.copyWith(
                      color: BosoneColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsageGuidelines() {
    final guidelines = TokenUsageGuidelines.getGuidelines(TokenCategory.colors);
    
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


  void _copyColorToClipboard(ColorSwatch colorSwatch) {
    Clipboard.setData(ClipboardData(text: colorSwatch.hexValue));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied ${colorSwatch.hexValue} to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _SemanticColor {
  final String name;
  final Color color;
  final String description;

  const _SemanticColor(this.name, this.color, this.description);
}
