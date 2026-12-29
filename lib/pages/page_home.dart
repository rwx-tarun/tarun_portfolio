import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:tarun_portfolio/components/components.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/routes.dart';

class HomePage extends StatefulWidget {
  /// Opens the page scrolled to the projects section.
  final bool showProjects;

  const HomePage({super.key, this.showProjects = false});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _projectsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.showProjects) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToProjects());
    }
  }

  void _scrollToProjects() {
    final target = _projectsKey.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final breakpoints = ResponsiveBreakpoints.of(context);
    final wide = !breakpoints.smallerThan(DESKTOP);
    final gridColumns = breakpoints.largerThan(MOBILE) ? 2 : 1;
    // The first project is full width. So is the last if the grid would
    // otherwise end with a gap.
    final gridProjects = projects.skip(1).toList();
    final last = gridProjects.length % gridColumns == 0
        ? null
        : gridProjects.removeLast();

    return PageLayout(
      title: '$ownerName | $ownerRole',
      children: [
        _Hero(wide: wide, onViewProjects: _scrollToProjects),
        _Stats(columns: wide ? 4 : 2),
        _Section(
          key: _projectsKey,
          title: 'Projects',
          child: Column(
            children: [
              ProjectCard(project: projects.first, horizontal: wide),
              const SizedBox(height: 24),
              _Grid(
                columns: gridColumns,
                children: [
                  for (final project in gridProjects)
                    ProjectCard(project: project),
                ],
              ),
              if (last != null) ...[
                const SizedBox(height: 24),
                ProjectCard(project: last, horizontal: wide),
              ],
            ],
          ),
        ),
        _Section(
          title: 'Experience',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TextHeadlineSecondary(text: jobTitle),
              const TextBodySecondary(text: jobMeta),
              const TextBlockquote(text: jobHighlight),
              MinimalButton(
                label: 'Full experience',
                onPressed: () =>
                    Navigator.pushNamed(context, Routes.experience),
              ),
            ],
          ),
        ),
        _Section(
          title: 'Skills',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TagWrapper(tags: coreSkills),
              MinimalButton(
                label: 'All skills',
                onPressed: () => Navigator.pushNamed(context, Routes.skills),
              ),
            ],
          ),
        ),
        const _Section(
          title: 'Get in touch',
          child: Column(
            children: [
              TextBody(text: '$ownerEmail  /  $ownerLocation'),
              LinkButtons(links: contactLinks),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  final bool wide;
  final VoidCallback onViewProjects;

  const _Hero({required this.wide, required this.onViewProjects});

  @override
  Widget build(BuildContext context) {
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Hello, I'm Tarun", style: subtitleTextStyle),
        const SizedBox(height: 12),
        Semantics(
          header: true,
          child: Text(
            ownerRole.toUpperCase(),
            style: headlineTextStyle.copyWith(
              fontSize: wide ? 44 : 32,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(ownerSummary, style: bodyTextStyle.copyWith(height: 1.7)),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            MinimalButton(label: 'View projects', onPressed: onViewProjects),
            MinimalButton(
              label: 'Contact me',
              onPressed: () => Navigator.pushNamed(context, Routes.contact),
            ),
            MinimalButton(
              label: 'Showcase',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.home,
                (_) => false,
              ),
            ),
          ],
        ),
      ],
    );
    final image = AspectRatio(
      aspectRatio: wide ? 1.15 : 1.618,
      child: Image.asset(
        heroImage,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 40),
      child: wide
          ? Row(
              children: [
                Expanded(child: intro),
                const SizedBox(width: 56),
                Expanded(child: image),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [intro, const SizedBox(height: 32), image],
            ),
    );
  }
}

class _Stats extends StatelessWidget {
  final int columns;

  const _Stats({required this.columns});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: pageBackground,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: _Grid(
        columns: columns,
        children: [
          for (final (value, label) in stats)
            Column(
              children: [
                Text(value, style: headlineTextStyle.copyWith(fontSize: 36)),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: subtitleTextStyle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextHeadline(text: title),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 40,
              height: 2,
              margin: marginBottom24,
              color: textPrimary,
            ),
          ),
          child,
        ],
      ),
    );
  }
}

/// Rows of equal-width, equal-height cells.
class _Grid extends StatelessWidget {
  final int columns;
  final List<Widget> children;

  const _Grid({required this.columns, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row = 0; row < children.length; row += columns) ...[
          if (row > 0) const SizedBox(height: 24),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = row; i < row + columns; i++) ...[
                  if (i > row) const SizedBox(width: 24),
                  Expanded(
                    child: i < children.length
                        ? children[i]
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
