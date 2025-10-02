# Bosone Design System

A comprehensive Flutter design system showcasing design tokens, components, and patterns for multi-platform deployment across web, Android, and iOS.

## 🎨 Features

- **Design Tokens**: Comprehensive token system for colors, typography, spacing, shadows, and border radius
- **Components**: Reusable UI components built with design tokens
- **Multi-Platform**: Consistent experience across web, Android, and iOS
- **Accessibility**: Built-in accessibility features and guidelines
- **Interactive Documentation**: Live examples and interactive showcases
- **Responsive Design**: Adaptive layouts for all screen sizes
- **Performance Optimized**: Smooth performance across all devices

## 📱 Platforms

- ✅ **Web** - Progressive Web App with responsive design
- ✅ **Android** - Native Android application
- ✅ **iOS** - Native iOS application
- ✅ **macOS** - Native macOS application
- ✅ **Windows** - Native Windows application
- ✅ **Linux** - Native Linux application

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK (included with Flutter)
- For web: Chrome browser
- For mobile: Android Studio / Xcode

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd bosone-design-system-sample-app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:

**Web:**
```bash
flutter run -d chrome
```

**Android:**
```bash
flutter run -d android
```

**iOS:**
```bash
flutter run -d ios
```

## 🏗️ Project Structure

```
lib/
├── design_system/           # Core design system
│   ├── tokens/             # Design tokens
│   │   ├── colors.dart     # Color palette and semantic colors
│   │   ├── typography.dart # Text styles and font definitions
│   │   ├── spacing.dart    # Spacing scale and semantic spacing
│   │   ├── shadows.dart    # Shadow and elevation tokens
│   │   └── border_radius.dart # Border radius tokens
│   ├── components/         # Reusable components
│   │   ├── buttons/        # Button components
│   │   ├── cards/          # Card components
│   │   └── inputs/         # Input components
│   └── design_system.dart  # Main design system export
├── pages/                  # Application pages
│   ├── home_page.dart      # Home page with overview
│   ├── tokens/             # Token showcase pages
│   └── components/         # Component showcase pages
├── utils/                  # Utility classes
│   └── responsive_helper.dart # Responsive design utilities
└── main.dart              # Application entry point
```

## 🎯 Design System Components

### Design Tokens

- **Colors**: Primary, secondary, neutral, semantic colors with accessibility considerations
- **Typography**: Font families, sizes, weights, and semantic text styles
- **Spacing**: Consistent spacing scale for margins, padding, and gaps
- **Shadows**: Elevation system with multiple shadow variants
- **Border Radius**: Consistent corner rounding values

### Components

- **Buttons**: Multiple variants (primary, secondary, outline, ghost, destructive) with sizes and states
- **Cards**: Flexible containers with elevation and specialized layouts
- **Inputs**: Form controls with validation and multiple variants

## 📖 Usage Examples

### Using Design Tokens

```dart
import 'package:bosone_design_system/design_system.dart';

// Colors
Container(
  color: BosoneColors.primary500,
  child: Text(
    'Hello World',
    style: BosoneTypography.heading1.copyWith(
      color: BosoneColors.textOnPrimary,
    ),
  ),
)

// Spacing
Padding(
  padding: EdgeInsets.all(BosoneSpacing.componentPaddingMD),
  child: child,
)
```

### Using Components

```dart
// Button
BosoneButton.primary(
  onPressed: () => print('Button pressed'),
  child: Text('Primary Button'),
)

// Card
BosoneCard(
  elevation: BosoneCardElevation.medium,
  child: Text('Card content'),
)

// Input
BosoneInput(
  label: 'Email',
  placeholder: 'Enter your email',
  validator: BosoneInputValidators.email,
)
```

## 🎨 Design Principles

1. **Consistency** - Maintain visual and behavioral consistency across all platforms
2. **Accessibility** - Ensure all components meet WCAG AA standards
3. **Scalability** - Design for growth and easy maintenance
4. **Flexibility** - Provide customization options while maintaining consistency
5. **Performance** - Optimize for smooth performance across all devices
6. **Developer Experience** - Make it easy for developers to build with the system

## 🌐 Deployment

### Web Deployment

Build for web:
```bash
flutter build web --release
```

The built files will be in the `build/web` directory and can be deployed to any static hosting service.

### Mobile Deployment

**Android:**
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🧪 Testing

Run tests:
```bash
flutter test
```

Run integration tests:
```bash
flutter test integration_test/
```

## 📱 Responsive Design

The design system includes responsive utilities that adapt to different screen sizes:

- **Mobile**: < 600px
- **Tablet**: 600px - 1024px
- **Desktop**: > 1024px

Components automatically adjust their layout and sizing based on the current screen size.

## ♿ Accessibility

The design system prioritizes accessibility with:

- WCAG AA compliant color contrast ratios
- Proper semantic markup
- Keyboard navigation support
- Screen reader compatibility
- Focus management
- Touch target sizing (minimum 44px)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Ensure all tests pass
6. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for design inspiration
- The open-source community for various packages used

## 📞 Support

For questions or support, please open an issue in the repository or contact the development team.

---

Built with ❤️ using Flutter