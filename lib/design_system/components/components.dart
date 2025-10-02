/// Bosone Design System Components
/// 
/// This file exports all components for easy importing throughout the app.
/// Components are built using the design tokens and provide consistent
/// UI elements across the application.

// Export all component files
export 'buttons/bosone_button.dart';
export 'cards/bosone_card.dart';
export 'inputs/bosone_input.dart';

/// Design System Component Categories
/// 
/// This enum defines all the component categories available in the design system
enum ComponentCategory {
  buttons('Buttons', 'Interactive elements for actions and navigation'),
  inputs('Inputs', 'Form controls for user input and data entry'),
  cards('Cards', 'Containers for grouping related content'),
  navigation('Navigation', 'Components for app navigation and routing'),
  feedback('Feedback', 'Components for user feedback and status'),
  layout('Layout', 'Components for page structure and organization'),
  display('Display', 'Components for presenting information');

  const ComponentCategory(this.displayName, this.description);
  
  final String displayName;
  final String description;
}

/// Component Information Model
/// 
/// Base class for component information used in the showcase
abstract class ComponentInfo {
  const ComponentInfo({
    required this.name,
    required this.category,
    required this.description,
    required this.features,
    required this.useCases,
  });

  final String name;
  final ComponentCategory category;
  final String description;
  final List<String> features;
  final Map<String, String> useCases;
}

/// Available Components Registry
/// 
/// Registry of all available components in the design system
class ComponentRegistry {
  static const Map<ComponentCategory, List<String>> components = {
    ComponentCategory.buttons: [
      'BosoneButton - Primary action button with multiple variants',
    ],
    ComponentCategory.inputs: [
      'BosoneInput - Text input with validation and multiple variants',
    ],
    ComponentCategory.cards: [
      'BosoneCard - Flexible container with elevation and variants',
      'BosoneContentCard - Structured card with header/body/footer',
      'BosoneImageCard - Image card with overlay content',
    ],
    ComponentCategory.navigation: [
      // TODO: Add navigation components
    ],
    ComponentCategory.feedback: [
      // TODO: Add feedback components
    ],
    ComponentCategory.layout: [
      // TODO: Add layout components
    ],
    ComponentCategory.display: [
      // TODO: Add display components
    ],
  };

  /// Get all components for a specific category
  static List<String> getComponents(ComponentCategory category) {
    return components[category] ?? [];
  }

  /// Get all available component categories
  static List<ComponentCategory> getAllCategories() {
    return ComponentCategory.values;
  }

  /// Get components that have implementations
  static List<ComponentCategory> getImplementedCategories() {
    return components.entries
        .where((entry) => entry.value.isNotEmpty)
        .map((entry) => entry.key)
        .toList();
  }
}

/// Component Design Guidelines
class ComponentDesignGuidelines {
  static const Map<ComponentCategory, List<String>> guidelines = {
    ComponentCategory.buttons: [
      'Use clear, action-oriented labels',
      'Maintain consistent sizing and spacing',
      'Provide appropriate visual hierarchy',
      'Ensure adequate touch targets (44px minimum)',
      'Use loading states for async actions',
    ],
    ComponentCategory.inputs: [
      'Provide clear labels and placeholders',
      'Show validation feedback immediately',
      'Use appropriate input types for data',
      'Maintain consistent styling across forms',
      'Support keyboard navigation',
    ],
    ComponentCategory.cards: [
      'Group related content logically',
      'Use appropriate elevation for hierarchy',
      'Maintain consistent padding and spacing',
      'Provide clear visual boundaries',
      'Support interactive states when clickable',
    ],
    ComponentCategory.navigation: [
      'Provide clear navigation hierarchy',
      'Show current location/state',
      'Use consistent navigation patterns',
      'Support keyboard and screen reader navigation',
    ],
    ComponentCategory.feedback: [
      'Provide immediate feedback for user actions',
      'Use appropriate colors for different states',
      'Include clear, actionable messages',
      'Support dismissible states when appropriate',
    ],
    ComponentCategory.layout: [
      'Create consistent page structures',
      'Use responsive design principles',
      'Maintain proper content hierarchy',
      'Provide adequate whitespace',
    ],
    ComponentCategory.display: [
      'Present information clearly and concisely',
      'Use appropriate typography hierarchy',
      'Support different data types and formats',
      'Provide loading and empty states',
    ],
  };

  static List<String> getGuidelines(ComponentCategory category) {
    return guidelines[category] ?? [];
  }
}

/// Component Accessibility Guidelines
class ComponentAccessibilityGuidelines {
  static const Map<ComponentCategory, Map<String, String>> guidelines = {
    ComponentCategory.buttons: {
      'Focus': 'Provide clear focus indicators for keyboard navigation',
      'Labels': 'Use descriptive labels that explain the button action',
      'States': 'Clearly indicate disabled and loading states',
      'Touch': 'Ensure minimum 44px touch target size',
    },
    ComponentCategory.inputs: {
      'Labels': 'Associate labels with form controls properly',
      'Validation': 'Provide clear error messages and instructions',
      'Navigation': 'Support keyboard navigation between fields',
      'Autocomplete': 'Use appropriate autocomplete attributes',
    },
    ComponentCategory.cards: {
      'Structure': 'Use proper heading hierarchy within cards',
      'Focus': 'Ensure interactive cards are keyboard accessible',
      'Content': 'Provide alternative text for images',
      'Navigation': 'Support screen reader navigation',
    },
    ComponentCategory.navigation: {
      'Landmarks': 'Use proper ARIA landmarks for navigation',
      'Current': 'Indicate current page/section clearly',
      'Skip': 'Provide skip navigation options',
      'Keyboard': 'Support full keyboard navigation',
    },
    ComponentCategory.feedback: {
      'Announcements': 'Use ARIA live regions for dynamic content',
      'Color': 'Don\'t rely solely on color for meaning',
      'Timing': 'Provide adequate time to read messages',
      'Dismissal': 'Allow keyboard dismissal of messages',
    },
    ComponentCategory.layout: {
      'Structure': 'Use semantic HTML elements',
      'Headings': 'Maintain proper heading hierarchy',
      'Landmarks': 'Define page regions with landmarks',
      'Responsive': 'Ensure content works at all zoom levels',
    },
    ComponentCategory.display: {
      'Alternative': 'Provide alternative formats for complex data',
      'Contrast': 'Ensure adequate color contrast',
      'Structure': 'Use proper markup for data tables',
      'Descriptions': 'Provide descriptions for visual content',
    },
  };

  static Map<String, String> getGuidelines(ComponentCategory category) {
    return guidelines[category] ?? {};
  }
}
