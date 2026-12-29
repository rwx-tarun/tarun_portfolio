import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/main.dart';
import 'package:tarun_portfolio/pages/page_project.dart';
import 'package:tarun_portfolio/routes.dart';
import 'package:tarun_portfolio/showcase/showcase_page.dart';

void main() {
  test('every project has a unique slug, a page and an image', () {
    expect(projects.map((p) => p.slug).toSet(), hasLength(projects.length));
    for (final project in projects) {
      final page = pageForPath(Routes.project(project.slug));
      expect(page, isA<ProjectPage>());
      expect((page as ProjectPage).project, same(project));
      expect(File(project.image).existsSync(), isTrue, reason: project.image);
    }
    expect(File(heroImage).existsSync(), isTrue);
  });

  test('every menu route has a page', () {
    for (final path in [
      Routes.home,
      Routes.projects,
      Routes.experience,
      Routes.skills,
      Routes.contact,
      Routes.classic,
    ]) {
      expect(pageForPath(path), isNotNull, reason: path);
    }
  });

  test('the showcase is the default page', () {
    expect(pageForPath(Routes.home), isA<ShowcasePage>());
  });

  test('unknown paths have no page', () {
    expect(pageForPath('/nope'), isNull);
    expect(pageForPath(Routes.project('nope')), isNull);
  });

  test('links are absolute https or mailto URLs', () {
    final links = [...contactLinks, for (final p in projects) ...p.links];
    for (final link in links) {
      expect(Uri.parse(link.url).scheme, anyOf('https', 'mailto'));
    }
  });
}
