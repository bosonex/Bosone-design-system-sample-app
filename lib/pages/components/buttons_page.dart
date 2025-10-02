import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

/// Buttons showcase page displaying all button variants with interactive examples
class ButtonsPage extends StatefulWidget {
  const ButtonsPage({super.key});

  @override
  State<ButtonsPage> createState() => _ButtonsPageState();
}

class _ButtonsPageState extends State<ButtonsPage> {
  BosoneButtonSize _selectedSize = BosoneButtonSize.medium;
  bool _isLoading = false;
  bool _isDisabled = false;
  bool _showWithIcons = false;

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
            _buildButtonVariants(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildButtonSizes(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildButtonStates(),
            SizedBox(height: BosoneSpacing.sectionSpacingMD),
            _buildButtonWithIcons(),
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
          'Buttons',
          style: BosoneTypography.heading1.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space4),
        Text(
          'Button components provide consistent interactive elements for user actions. They support multiple variants, sizes, and states.',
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
            'Interactive Controls',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Wrap(
            spacing: BosoneSpacing.space6,
            runSpacing: BosoneSpacing.space4,
            children: [
              _buildSizeSelector(),
              _buildLoadingToggle(),
              _buildDisabledToggle(),
              _buildIconToggle(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSizeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Size',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(height: BosoneSpacing.space2),
        DropdownButton<BosoneButtonSize>(
          value: _selectedSize,
          items: BosoneButtonSize.values.map((size) {
            return DropdownMenuItem(
              value: size,
              child: Text(size.name.toUpperCase()),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedSize = value;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildLoadingToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Loading State',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(height: BosoneSpacing.space2),
        Switch(
          value: _isLoading,
          onChanged: (value) {
            setState(() {
              _isLoading = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildDisabledToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Disabled State',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(height: BosoneSpacing.space2),
        Switch(
          value: _isDisabled,
          onChanged: (value) {
            setState(() {
              _isDisabled = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildIconToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Show Icons',
          style: BosoneTypography.labelMedium,
        ),
        SizedBox(height: BosoneSpacing.space2),
        Switch(
          value: _showWithIcons,
          onChanged: (value) {
            setState(() {
              _showWithIcons = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildButtonVariants() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Button Variants',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Wrap(
            spacing: BosoneSpacing.space4,
            runSpacing: BosoneSpacing.space4,
            children: [
              _buildVariantExample('Primary', BosoneButtonVariant.primary),
              _buildVariantExample('Secondary', BosoneButtonVariant.secondary),
              _buildVariantExample('Outline', BosoneButtonVariant.outline),
              _buildVariantExample('Ghost', BosoneButtonVariant.ghost),
              _buildVariantExample('Destructive', BosoneButtonVariant.destructive),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVariantExample(String label, BosoneButtonVariant variant) {
    return Column(
      children: [
        _buildButton(label, variant),
        SizedBox(height: BosoneSpacing.space2),
        Text(
          label,
          style: BosoneTypography.caption.copyWith(
            color: BosoneColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(String text, BosoneButtonVariant variant) {
    return BosoneButton(
      variant: variant,
      size: _selectedSize,
      isLoading: _isLoading,
      isDisabled: _isDisabled,
      icon: _showWithIcons ? Icons.star : null,
      onPressed: _isDisabled ? null : () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$text button pressed!'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Text(text),
    );
  }

  Widget _buildButtonSizes() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Button Sizes',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Wrap(
            spacing: BosoneSpacing.space4,
            runSpacing: BosoneSpacing.space4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _buildSizeExample('Small', BosoneButtonSize.small),
              _buildSizeExample('Medium', BosoneButtonSize.medium),
              _buildSizeExample('Large', BosoneButtonSize.large),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSizeExample(String label, BosoneButtonSize size) {
    return Column(
      children: [
        BosoneButton.primary(
          size: size,
          onPressed: () {},
          child: Text(label),
        ),
        SizedBox(height: BosoneSpacing.space2),
        Text(
          label,
          style: BosoneTypography.caption.copyWith(
            color: BosoneColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildButtonStates() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Button States',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Wrap(
            spacing: BosoneSpacing.space4,
            runSpacing: BosoneSpacing.space4,
            children: [
              _buildStateExample('Default', false, false),
              _buildStateExample('Loading', true, false),
              _buildStateExample('Disabled', false, true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStateExample(String label, bool isLoading, bool isDisabled) {
    return Column(
      children: [
        BosoneButton.primary(
          isLoading: isLoading,
          isDisabled: isDisabled,
          onPressed: isDisabled ? null : () {},
          child: Text(label),
        ),
        SizedBox(height: BosoneSpacing.space2),
        Text(
          label,
          style: BosoneTypography.caption.copyWith(
            color: BosoneColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildButtonWithIcons() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Buttons with Icons',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Wrap(
            spacing: BosoneSpacing.space4,
            runSpacing: BosoneSpacing.space4,
            children: [
              BosoneButton.primary(
                icon: Icons.download,
                iconPosition: BosoneButtonIconPosition.leading,
                onPressed: () {},
                child: const Text('Download'),
              ),
              BosoneButton.secondary(
                icon: Icons.arrow_forward,
                iconPosition: BosoneButtonIconPosition.trailing,
                onPressed: () {},
                child: const Text('Next'),
              ),
              BosoneButton.outline(
                icon: Icons.share,
                iconPosition: BosoneButtonIconPosition.leading,
                onPressed: () {},
                child: const Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUsageGuidelines() {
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
          _buildGuidelineSection('Button Variants', BosoneButtonInfo.variants),
          SizedBox(height: BosoneSpacing.space4),
          _buildGuidelineSection('Button Sizes', BosoneButtonInfo.sizes),
          SizedBox(height: BosoneSpacing.space4),
          _buildGuidelineSection('Button States', BosoneButtonInfo.states),
          SizedBox(height: BosoneSpacing.space6),
          Text(
            'Accessibility Features',
            style: BosoneTypography.labelLarge.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: BosoneSpacing.space3),
          ...BosoneButtonInfo.accessibility.entries.map((entry) => 
            Padding(
              padding: EdgeInsets.only(bottom: BosoneSpacing.space2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${entry.key}: ',
                    style: BosoneTypography.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: BosoneColors.textPrimary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      entry.value,
                      style: BosoneTypography.bodySmall.copyWith(
                        color: BosoneColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidelineSection(String title, List<String> guidelines) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: BosoneTypography.labelLarge.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: BosoneSpacing.space2),
        ...guidelines.map((guideline) => Padding(
          padding: EdgeInsets.only(bottom: BosoneSpacing.space1),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 4,
                margin: EdgeInsets.only(
                  top: 6,
                  right: BosoneSpacing.space2,
                ),
                decoration: BoxDecoration(
                  color: BosoneColors.primary500,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Text(
                  guideline,
                  style: BosoneTypography.bodySmall.copyWith(
                    color: BosoneColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }
}
