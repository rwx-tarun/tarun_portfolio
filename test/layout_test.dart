import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarun_portfolio/components/typography.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/main.dart';
import 'package:tarun_portfolio/pages/page_home.dart';
import 'package:tarun_portfolio/routes.dart';
import 'package:tarun_portfolio/showcase/showcase_data.dart';
import 'package:tarun_portfolio/showcase/showcase_page.dart';

/// Layout overflows throw in tests, so opening a page is enough to catch them.
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadFonts();
  });

  Future<void> open(WidgetTester tester, String route, double width) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 800);
    tester.platformDispatcher.defaultRouteNameTestValue = route;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);
    await tester.pumpWidget(PortfolioApp(key: UniqueKey()));
    await tester.pumpAndSettle();
  }

  Future<void> tapCentred(WidgetTester tester, Finder finder) async {
    // Centred, so a section still sliding into view stays on screen.
    Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('buttons switch between the two sites', (tester) async {
    await open(tester, Routes.home, 390);
    await tapCentred(tester, find.text('Switch to the classic site'));
    expect(find.byType(HomePage), findsOneWidget);
    // Back returns to the showcase.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(ShowcasePage), findsOneWidget);

    await tapCentred(tester, find.text('Switch to the classic site'));
    await tapCentred(tester, find.text('SHOWCASE'));
    expect(find.byType(ShowcasePage), findsOneWidget);
    expect(find.byType(HomePage), findsNothing);

    // An old link to the showcase still opens it.
    await open(tester, '/showcase', 390);
    expect(find.byType(ShowcasePage), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 768.0, 900.0, 1000.0, 1440.0, 2200.0]) {
    testWidgets('pages fit at ${width.toInt()}px', (tester) async {
      for (final route in [
        Routes.home,
        Routes.experience,
        Routes.skills,
        Routes.contact,
        Routes.classic,
        for (final project in projects) Routes.project(project.slug),
      ]) {
        await open(tester, route, width);
        expect(tester.takeException(), isNull, reason: route);
      }
    });

    testWidgets('showcase controls work at ${width.toInt()}px', (tester) async {
      await open(tester, Routes.home, width);
      await tester.tap(find.byTooltip('Turn the lamp off'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Turn the lamp on'), findsOneWidget);

      for (final project in projects.reversed) {
        final name = find.text(project.title);
        await tapCentred(tester, name);
        expect(find.text(project.summary), findsOneWidget);
      }
      for (final strength in strengths.skip(1)) {
        final name = find.text(strength.name);
        await tapCentred(tester, name);
        expect(find.text(strength.headline), findsOneWidget);
      }
      await tapCentred(tester, find.widgetWithText(TextButton, 'Skills'));
      for (final group in skillGroups) {
        expect(find.text(group.title), findsWidgets);
        for (final skill in group.skills) {
          expect(find.text(skill), findsWidgets, reason: skill);
        }
      }
      final shared = find.text('Shared framework');
      await tapCentred(tester, shared);
      expect(find.textContaining('Under a week.'), findsOneWidget);
    });
  }
}
