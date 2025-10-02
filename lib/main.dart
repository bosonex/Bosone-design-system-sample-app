import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'design_system/design_system.dart';
import 'pages/home_page.dart';
import 'pages/tokens/colors_page.dart';
import 'pages/tokens/typography_page.dart';
import 'pages/tokens/tokens_showcase_page.dart';
import 'pages/components/buttons_page.dart';

void main() {
  runApp(
    ProviderScope(
      child: const BosoneDesignSystemApp(),
    ),
  );
}

class BosoneDesignSystemApp extends StatelessWidget {
  const BosoneDesignSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 900), // Desktop design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Bosone Design System',
          debugShowCheckedModeBanner: false,
          theme: BosoneTheme.lightTheme,
          darkTheme: BosoneTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: _router,
        );
      },
    );
  }
}

// Router configuration
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/tokens/colors',
          builder: (context, state) => const ColorsPage(),
        ),
        GoRoute(
          path: '/tokens/typography',
          builder: (context, state) => const TypographyPage(),
        ),
        GoRoute(
          path: '/tokens/showcase',
          builder: (context, state) => const TokensShowcasePage(),
        ),
        GoRoute(
          path: '/components/buttons',
          builder: (context, state) => const ButtonsPage(),
        ),
      ],
    ),
  ],
);

// App shell with navigation
class AppShell extends StatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 1024;
    
    return Scaffold(
      appBar: _buildAppBar(context, isDesktop),
      drawer: isDesktop ? null : _buildDrawer(context),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(context),
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDesktop) {
    return AppBar(
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: BosoneColors.primary500,
              borderRadius: BosoneBorderRadius.radiusSM,
            ),
            child: Icon(
              Icons.palette,
              color: BosoneColors.textOnPrimary,
              size: 20,
            ),
          ),
          SizedBox(width: BosoneSpacing.space3),
            Text(
            'Bosone Design System',
            style: BosoneTypography.heading6.copyWith(
              color: BosoneColors.textPrimary,
            ),
          ),
        ],
      ),
      backgroundColor: BosoneColors.surfacePrimary,
      elevation: 1,
      shadowColor: BosoneShadows.shadowColor,
      leading: isDesktop ? null : IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.brightness_6),
          onPressed: () {
            // TODO: Implement theme toggle
          },
          tooltip: 'Toggle theme',
        ),
        IconButton(
          icon: const Icon(Icons.code),
          onPressed: () {
            // TODO: Open GitHub repository
          },
          tooltip: 'View source code',
        ),
        SizedBox(width: BosoneSpacing.space2),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: BosoneColors.surfaceSecondary,
        border: Border(
          right: BorderSide(
            color: BosoneColors.borderSecondary,
            width: 1,
          ),
        ),
      ),
      child: _buildNavigationContent(context),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: _buildNavigationContent(context),
    );
  }

  Widget _buildNavigationContent(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(BosoneSpacing.space4),
      children: [
        _buildNavigationSection('Overview', [
          _NavigationItem('Home', '/', Icons.home),
        ]),
        SizedBox(height: BosoneSpacing.space6),
        _buildNavigationSection('Design Tokens', [
          _NavigationItem('Tokens Showcase', '/tokens/showcase', Icons.dashboard),
          _NavigationItem('Colors', '/tokens/colors', Icons.palette),
          _NavigationItem('Typography', '/tokens/typography', Icons.text_fields),
          _NavigationItem('Spacing', '/tokens/spacing', Icons.space_bar),
          _NavigationItem('Shadows', '/tokens/shadows', Icons.layers),
          _NavigationItem('Border Radius', '/tokens/border-radius', Icons.rounded_corner),
        ]),
        SizedBox(height: BosoneSpacing.space6),
        _buildNavigationSection('Components', [
          _NavigationItem('Buttons', '/components/buttons', Icons.smart_button),
          _NavigationItem('Cards', '/components/cards', Icons.card_membership),
          _NavigationItem('Inputs', '/components/inputs', Icons.input),
          _NavigationItem('Navigation', '/components/navigation', Icons.navigation),
          _NavigationItem('Feedback', '/components/feedback', Icons.feedback),
        ]),
      ],
    );
  }

  Widget _buildNavigationSection(String title, List<_NavigationItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: BosoneSpacing.space3),
          child: Text(
            title,
            style: BosoneTypography.labelMedium.copyWith(
              color: BosoneColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: BosoneSpacing.space3),
        ...items.map((item) => _buildNavigationItem(context, item)),
      ],
    );
  }

  Widget _buildNavigationItem(BuildContext context, _NavigationItem item) {
    final currentLocation = GoRouterState.of(context).uri.toString();
    final isSelected = currentLocation == item.route;

    return Container(
      margin: EdgeInsets.only(bottom: BosoneSpacing.space1),
      child: ListTile(
        leading: Icon(
          item.icon,
          size: 20,
          color: isSelected ? BosoneColors.primary500 : BosoneColors.textSecondary,
        ),
        title: Text(
          item.title,
          style: BosoneTypography.bodyMedium.copyWith(
            color: isSelected ? BosoneColors.primary500 : BosoneColors.textPrimary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        selected: isSelected,
        selectedTileColor: BosoneColors.primary50,
        shape: RoundedRectangleBorder(
          borderRadius: BosoneBorderRadius.radiusMD,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: BosoneSpacing.space3,
          vertical: BosoneSpacing.space1,
        ),
        onTap: () {
          context.go(item.route);
          // Close drawer on mobile
          if (MediaQuery.of(context).size.width <= 1024) {
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }
}

class _NavigationItem {
  final String title;
  final String route;
  final IconData icon;

  const _NavigationItem(this.title, this.route, this.icon);
}