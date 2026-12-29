import 'package:flutter/material.dart';
import 'package:tarun_portfolio/components/color.dart';
import 'package:tarun_portfolio/components/spacing.dart';
import 'package:tarun_portfolio/components/text.dart';
import 'package:tarun_portfolio/components/typography.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/routes.dart';
import 'package:url_launcher/url_launcher.dart';

const Widget divider = Divider(color: dividerColor, thickness: 1);

Future<void> openLink(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.of(context);
  bool opened = false;
  try {
    opened = await launchUrl(Uri.parse(url));
  } catch (_) {
    // Reported below.
  }
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text('Could not open $url')));
  }
}

class ImageWrapper extends StatelessWidget {
  final String image;

  const ImageWrapper({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: AspectRatio(
        aspectRatio: 1.618,
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
        ),
      ),
    );
  }
}

class TagWrapper extends StatelessWidget {
  final List<String> tags;

  const TagWrapper({super.key, required this.tags});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: marginBottom24,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final tag in tags)
            Container(
              color: tagBackground,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(tag, style: tagTextStyle),
            ),
        ],
      ),
    );
  }
}

/// Outlined button that inverts to solid black on hover, focus and press.
class MinimalButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const MinimalButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    const active = <WidgetState>{
      WidgetState.focused,
      WidgetState.hovered,
      WidgetState.pressed,
    };
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        overlayColor: const WidgetStatePropertyAll(textPrimary),
        side: const WidgetStatePropertyAll(
          BorderSide(color: textPrimary, width: 2),
        ),
        shape: const WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(2)),
          ),
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.any(active.contains) ? Colors.white : textPrimary,
        ),
        // The colour comes from foregroundColor above.
        textStyle: WidgetStatePropertyAll(buttonTextStyle),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
      child: Text(label.toUpperCase()),
    );
  }
}

class LinkButtons extends StatelessWidget {
  final List<SiteLink> links;

  const LinkButtons({super.key, required this.links});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: marginBottom24,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final link in links)
            MinimalButton(
              label: link.label,
              onPressed: () => openLink(context, link.url),
            ),
        ],
      ),
    );
  }
}

/// Clickable project summary. The border darkens on hover and focus.
class ProjectCard extends StatefulWidget {
  final Project project;

  /// Places the image beside the text instead of above it.
  final bool horizontal;

  const ProjectCard({
    super.key,
    required this.project,
    this.horizontal = false,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final image = AspectRatio(
      aspectRatio: 1.618,
      child: Image.asset(
        project.image,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
    );
    final text = Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextHeadlineSecondary(text: project.title),
          TextBodySecondary(text: project.category),
          TextBody(text: project.summary),
          TagWrapper(tags: project.stack.take(4).toList()),
        ],
      ),
    );

    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, Routes.project(project.slug)),
        onHover: (value) => setState(() => _hovered = value),
        onFocusChange: (value) => setState(() => _focused = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            border: Border.all(
              color: _hovered || _focused ? textPrimary : dividerColor,
            ),
          ),
          child: widget.horizontal
              ? Row(
                  children: [
                    Expanded(child: image),
                    Expanded(child: text),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [image, text],
                ),
        ),
      ),
    );
  }
}
