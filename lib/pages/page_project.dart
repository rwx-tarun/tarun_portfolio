import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:tarun_portfolio/components/components.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/routes.dart';

class ProjectPage extends StatelessWidget {
  final Project project;

  const ProjectPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      title: '${project.title} | $ownerName',
      children: [
        ImageWrapper(image: project.image),
        TextHeadline(text: project.title),
        TextBodySecondary(text: project.category),
        TextBlockquote(text: project.summary),
        const TextHeadlineSecondary(text: 'Highlights'),
        BulletList(items: project.details),
        const TextHeadlineSecondary(text: 'Built with'),
        TagWrapper(tags: project.stack),
        if (project.links.isNotEmpty) LinkButtons(links: project.links),
        divider,
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: _ProjectNavigation(project: project),
        ),
      ],
    );
  }
}

class _ProjectNavigation extends StatelessWidget {
  final Project project;

  const _ProjectNavigation({required this.project});

  @override
  Widget build(BuildContext context) {
    final index = projects.indexOf(project);
    final showLabels = ResponsiveBreakpoints.of(context).largerThan(MOBILE);

    Widget button(Project target, {required bool next}) {
      final icon = Icon(
        next ? Icons.keyboard_arrow_right : Icons.keyboard_arrow_left,
        size: 25,
        color: textSecondary,
      );
      final label = Text(
        showLabels ? target.title.toUpperCase() : (next ? 'NEXT' : 'PREVIOUS'),
        style: buttonTextStyle,
      );
      return TextButton(
        style: menuButtonStyle,
        onPressed: () => Navigator.pushReplacementNamed(
          context,
          Routes.project(target.slug),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: next ? [label, icon] : [icon, label],
        ),
      );
    }

    return Row(
      children: [
        if (index > 0) button(projects[index - 1], next: false),
        const Spacer(),
        if (index < projects.length - 1)
          button(projects[index + 1], next: true),
      ],
    );
  }
}
