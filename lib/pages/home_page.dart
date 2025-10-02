import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../design_system/design_system.dart';
import '../utils/responsive_helper.dart';

/// Home page showcasing the design system overview
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(BosoneSpacing.containerPaddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroSection(),
            SizedBox(height: BosoneSpacing.sectionSpacingLG),
            _buildStatsSection(),
            SizedBox(height: BosoneSpacing.sectionSpacingLG),
            _buildFeaturesSection(),
            SizedBox(height: BosoneSpacing.sectionSpacingLG),
            _buildQuickLinksSection(context),
            SizedBox(height: BosoneSpacing.sectionSpacingLG),
            _buildPrinciplesSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            BosoneDesignSystem.name,
            style: BosoneTypography.display2.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          Text(
            BosoneDesignSystem.description,
            style: BosoneTypography.bodyLarge.copyWith(
              color: BosoneColors.textSecondary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space8),
          Row(
            children: [
              BosoneButton.primary(
                onPressed: () {
                  // TODO: Navigate to getting started
                },
                child: const Text('Get Started'),
              ),
              SizedBox(width: BosoneSpacing.space4),
              BosoneButton.outline(
                icon: Icons.code,
                onPressed: () {
                  // TODO: Open GitHub
                },
                child: const Text('View Source'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    final stats = BosoneDesignSystem.statistics;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Design System Overview',
          style: BosoneTypography.heading3.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space6),
        ResponsiveGrid(
          mobileColumns: 2,
          tabletColumns: 3,
          desktopColumns: stats.length > 4 ? 4 : stats.length,
          aspectRatio: 1.5,
          spacing: BosoneSpacing.space4,
          children: stats.entries.map((entry) {
            return _buildStatCard(entry.key, entry.value);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, int value) {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value.toString(),
            style: BosoneTypography.display3.copyWith(
              color: BosoneColors.primary500,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: BosoneSpacing.space2),
          Text(
            label,
            style: BosoneTypography.labelMedium.copyWith(
              color: BosoneColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Features',
          style: BosoneTypography.heading3.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space6),
        ResponsiveGrid(
          mobileColumns: 1,
          tabletColumns: 2,
          desktopColumns: 3,
          aspectRatio: 1.2,
          spacing: BosoneSpacing.space4,
          children: BosoneDesignSystem.features.entries.map((entry) {
            return _buildFeatureCard(entry.key, entry.value);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFeatureCard(String title, String description) {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: BosoneColors.primary100,
                  borderRadius: BosoneBorderRadius.radiusMD,
                ),
                child: Icon(
                  _getFeatureIcon(title),
                  color: BosoneColors.primary500,
                  size: 20,
                ),
              ),
              SizedBox(width: BosoneSpacing.space3),
              Expanded(
                child: Text(
                  title,
                  style: BosoneTypography.heading6.copyWith(
                    color: BosoneColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: BosoneSpacing.space4),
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

  Widget _buildQuickLinksSection(BuildContext context) {
    final quickLinks = [
      _QuickLink('Colors', 'Explore color palettes', '/tokens/colors', Icons.palette),
      _QuickLink('Typography', 'View text styles', '/tokens/typography', Icons.text_fields),
      _QuickLink('Buttons', 'Interactive elements', '/components/buttons', Icons.smart_button),
      _QuickLink('Cards', 'Content containers', '/components/cards', Icons.card_membership),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: BosoneTypography.heading3.copyWith(
            color: BosoneColors.textPrimary,
          ),
        ),
        SizedBox(height: BosoneSpacing.space6),
        ResponsiveGrid(
          mobileColumns: 1,
          tabletColumns: 2,
          desktopColumns: 2,
          aspectRatio: ResponsiveHelper.getAspectRatio(
            context,
            mobile: 3.0,
            tablet: 2.5,
            desktop: 2.5,
          ),
          spacing: BosoneSpacing.space4,
          children: quickLinks.map((link) {
            return _buildQuickLinkCard(context, link);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildQuickLinkCard(BuildContext context, _QuickLink link) {
    return BosoneCard(
      elevation: BosoneCardElevation.low,
      onTap: () => context.go(link.route),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: BosoneColors.primary100,
              borderRadius: BosoneBorderRadius.radiusMD,
            ),
            child: Icon(
              link.icon,
              color: BosoneColors.primary500,
              size: 24,
            ),
          ),
          SizedBox(width: BosoneSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  link.title,
                  style: BosoneTypography.labelLarge.copyWith(
                    color: BosoneColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: BosoneSpacing.space1),
                Text(
                  link.description,
                  style: BosoneTypography.bodySmall.copyWith(
                    color: BosoneColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: BosoneColors.textTertiary,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildPrinciplesSection() {
    return BosoneCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Design Principles',
            style: BosoneTypography.heading3.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
          SizedBox(height: BosoneSpacing.space6),
          ...BosoneDesignSystem.principles.map((principle) {
            final parts = principle.split(' - ');
            final title = parts.first;
            final description = parts.length > 1 ? parts.last : '';
            
            return Padding(
              padding: EdgeInsets.only(bottom: BosoneSpacing.space4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: BosoneTypography.labelLarge.copyWith(
                            color: BosoneColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (description.isNotEmpty) ...[
                          SizedBox(height: BosoneSpacing.space1),
                          Text(
                            description,
                            style: BosoneTypography.bodyMedium.copyWith(
                              color: BosoneColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  IconData _getFeatureIcon(String title) {
    switch (title.toLowerCase()) {
      case 'design tokens': return Icons.palette;
      case 'components': return Icons.widgets;
      case 'multi-platform': return Icons.devices;
      case 'accessibility': return Icons.accessibility;
      case 'documentation': return Icons.description;
      case 'theming': return Icons.brightness_6;
      case 'responsive': return Icons.devices;
      case 'performance': return Icons.speed;
      default: return Icons.star;
    }
  }

}

class _QuickLink {
  final String title;
  final String description;
  final String route;
  final IconData icon;

  const _QuickLink(this.title, this.description, this.route, this.icon);
}
