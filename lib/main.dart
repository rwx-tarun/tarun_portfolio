import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:tarun_portfolio/components/typography.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/pages/page_contact.dart';
import 'package:tarun_portfolio/pages/page_experience.dart';
import 'package:tarun_portfolio/pages/page_home.dart';
import 'package:tarun_portfolio/pages/page_project.dart';
import 'package:tarun_portfolio/pages/page_skills.dart';
import 'package:tarun_portfolio/routes.dart';
import 'package:tarun_portfolio/showcase/showcase_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadFonts();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$ownerName | $ownerRole',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
        ),
      ),
      builder: (context, child) => ResponsiveBreakpoints.builder(
        breakpoints: const [
          Breakpoint(start: 0, end: 450, name: MOBILE),
          Breakpoint(start: 451, end: 800, name: TABLET),
          Breakpoint(start: 801, end: 1920, name: DESKTOP),
          Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: child!,
      ),
      onGenerateInitialRoutes: (route) => [_buildRoute(route)],
      onGenerateRoute: (settings) => _buildRoute(settings.name ?? Routes.home),
    );
  }

  Route<dynamic> _buildRoute(String name) {
    final path = Uri.parse(name).path;
    final page = pageForPath(path);
    return PageRouteBuilder(
      // Unknown paths fall back to the home page.
      settings: RouteSettings(name: page == null ? Routes.home : path),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (_, _, _) =>
          SelectionArea(child: page ?? const ShowcasePage()),
    );
  }
}

/// The page served at [path], or null if there is none.
Widget? pageForPath(String path) {
  if (path.startsWith(Routes.projectPrefix)) {
    final slug = path.substring(Routes.projectPrefix.length);
    for (final project in projects) {
      if (project.slug == slug) return ProjectPage(project: project);
    }
    return null;
  }
  return switch (path) {
    Routes.home => const ShowcasePage(),
    Routes.classic => const HomePage(),
    Routes.projects => const HomePage(showProjects: true),
    Routes.experience => const ExperiencePage(),
    Routes.skills => const SkillsPage(),
    Routes.contact => const ContactPage(),
    _ => null,
  };
}
