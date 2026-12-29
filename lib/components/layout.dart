import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarun_portfolio/components/color.dart';
import 'package:tarun_portfolio/components/typography.dart';
import 'package:tarun_portfolio/components/widgets.dart';
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/routes.dart';

/// Shared page frame: menu bar, centred white column, and footer.
class PageLayout extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const PageLayout({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Title(
      title: title,
      color: textPrimary,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: pageBackground,
          body: SafeArea(
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: Center(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    // Short pages still fill the screen, with the footer at the
                    // bottom.
                    constraints: BoxConstraints(
                      maxWidth: 1200,
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(children: [const MinimalMenuBar(), ...children]),
                        const Column(children: [divider, Footer()]),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Top menu bar with a text logo and navigation links. The links collapse
/// into a hamburger menu on phones and tablets.
class MinimalMenuBar extends StatefulWidget {
  const MinimalMenuBar({super.key});

  @override
  State<MinimalMenuBar> createState() => _MinimalMenuBarState();
}

class _MinimalMenuBarState extends State<MinimalMenuBar> {
  static const _items = [
    ('HOME', Routes.classic),
    ('PROJECTS', Routes.projects),
    ('EXPERIENCE', Routes.experience),
    ('SKILLS', Routes.skills),
    ('CONTACT', Routes.contact),
    ('SHOWCASE', Routes.home),
  ];

  bool _open = false;

  void _go(String route) {
    setState(() => _open = false);
    if (route == Routes.home) {
      Navigator.pushNamedAndRemoveUntil(context, route, (_) => false);
    } else if (route == Routes.classic) {
      // Keeps the showcase underneath, so Back returns to it.
      Navigator.pushNamedAndRemoveUntil(
        context,
        route,
        ModalRoute.withName(Routes.home),
      );
    } else if (ModalRoute.of(context)?.settings.name != route) {
      Navigator.pushNamed(context, route);
    }
  }

  List<Widget> _links() => [
    for (final (label, route) in _items)
      TextButton(
        onPressed: () => _go(route),
        style: menuButtonStyle,
        child: Text(label),
      ),
  ];

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1000;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () => _go(Routes.classic),
                    child: Text(ownerName.toUpperCase(), style: logoTextStyle),
                  ),
                ),
              ),
              if (compact)
                Transform.translate(
                  offset: const Offset(12, 0),
                  child: IconButton(
                    tooltip: _open ? 'Close menu' : 'Open menu',
                    icon: Icon(_open ? Icons.close : Icons.menu),
                    onPressed: () => setState(() => _open = !_open),
                  ),
                )
              else
                ..._links(),
            ],
          ),
        ),
        if (compact && _open)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Transform.translate(
              offset: const Offset(-16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _links(),
              ),
            ),
          ),
        Container(
          height: 1,
          margin: const EdgeInsets.only(bottom: 30),
          color: dividerColor,
        ),
      ],
    );
  }
}

final ButtonStyle menuButtonStyle = TextButton.styleFrom(
  foregroundColor: textSecondary,
  textStyle: buttonTextStyle,
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
);

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          'Copyright © ${DateTime.now().year} $ownerName',
          style: bodyTextStyle,
        ),
      ),
    );
  }
}
