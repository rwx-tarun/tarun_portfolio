import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tarun_portfolio/components/widgets.dart' show openLink;
import 'package:tarun_portfolio/data/portfolio.dart';
import 'package:tarun_portfolio/routes.dart';
import 'package:tarun_portfolio/showcase/drawings.dart';
import 'package:tarun_portfolio/showcase/look.dart';
import 'package:tarun_portfolio/showcase/showcase_data.dart';

const _fast = Duration(milliseconds: 300);

void _openClassicSite(BuildContext context) =>
    Navigator.pushNamed(context, Routes.classic);

/// The default page: a bold, poster-style alternative to the classic site.
class ShowcasePage extends StatefulWidget {
  const ShowcasePage({super.key});

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage> {
  final _apps = GlobalKey();
  final _skills = GlobalKey();
  final _craft = GlobalKey();
  final _story = GlobalKey();
  final _contact = GlobalKey();
  bool _lampOn = true;

  void _scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final look = Look(lampOn: _lampOn);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final navigation = _Navigation(
      look: look,
      vertical: wide,
      items: [
        ('Apps', () => _scrollTo(_apps)),
        ('Skills', () => _scrollTo(_skills)),
        // Left out on phones, where five labels would shrink too far.
        if (wide) ('Craft', () => _scrollTo(_craft)),
        ('Story', () => _scrollTo(_story)),
        ('Contact', () => _scrollTo(_contact)),
      ],
      onLamp: () => setState(() => _lampOn = !_lampOn),
    );
    final sections = SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Hero(look: look, wide: wide, onApps: () => _scrollTo(_apps)),
          _Apps(key: _apps, look: look, wide: wide),
          _Skills(key: _skills, wide: wide),
          _Craft(key: _craft, look: look, wide: wide),
          _Story(key: _story, wide: wide),
          _Record(look: look, wide: wide),
          _Contact(key: _contact, wide: wide),
        ],
      ),
    );
    return Title(
      title: '$ownerName | $ownerRole',
      color: ink,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: look.dark,
          body: SafeArea(
            bottom: false,
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      navigation,
                      Expanded(child: sections),
                    ],
                  )
                : Column(
                    children: [
                      navigation,
                      Expanded(child: sections),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// A side rail with sideways labels on wide screens, a top bar on phones.
class _Navigation extends StatelessWidget {
  final Look look;
  final bool vertical;
  final List<(String, VoidCallback)> items;
  final VoidCallback onLamp;

  const _Navigation({
    required this.look,
    required this.vertical,
    required this.items,
    required this.onLamp,
  });

  @override
  Widget build(BuildContext context) {
    final home = Tooltip(
      message: 'Switch to the classic site',
      child: TextButton(
        onPressed: () => _openClassicSite(context),
        child: Text('TS', style: display(28, marigold)),
      ),
    );
    final lamp = IconButton(
      tooltip: look.lampOn ? 'Turn the lamp off' : 'Turn the lamp on',
      onPressed: onLamp,
      icon: Icon(
        look.lampOn ? Icons.lightbulb : Icons.lightbulb_outline,
        color: marigold,
        size: 28,
      ),
    );
    if (!vertical) {
      return Container(
        color: ink,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            home,
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  children: [
                    for (final (text, onTap) in items)
                      TextButton(
                        onPressed: onTap,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: const Size(0, 44),
                        ),
                        child: Text(text, style: serif(16, cream)),
                      ),
                  ],
                ),
              ),
            ),
            lamp,
          ],
        ),
      );
    }
    return Container(
      width: 84,
      color: ink,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          home,
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: RotatedBox(
                quarterTurns: 3,
                child: Row(
                  children: [
                    for (final (text, onTap) in items.reversed)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: TextButton(
                          onPressed: onTap,
                          child: Text(text, style: serif(18, cream)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          lamp,
        ],
      ),
    );
  }
}

/// Full-bleed colour band with centred content.
class _Band extends StatelessWidget {
  final Color color;
  final bool wide;
  final Widget child;

  const _Band({required this.color, required this.wide, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: _fast,
      color: color,
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 56 : 24,
        vertical: wide ? 104 : 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: SizedBox(
            width: double.infinity,
            child: Reveal(child: child),
          ),
        ),
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  final String text;
  final Color color;
  final bool wide;

  const _Headline(this.text, {required this.color, required this.wide});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(text, style: display(wide ? 72 : 44, color)),
    );
  }
}

class _Hero extends StatefulWidget {
  final Look look;
  final bool wide;
  final VoidCallback onApps;

  const _Hero({required this.look, required this.wide, required this.onApps});

  @override
  State<_Hero> createState() => _HeroState();
}

class _HeroState extends State<_Hero> {
  int _brand = 0;

  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: LayoutBuilder(
            builder: (context, constraints) => Text(
              'One Codebase.\nTen Brands.',
              style: display(
                (constraints.maxWidth / 7.4).clamp(38.0, 92.0),
                cream,
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          '$ownerName. Senior mobile engineer in Bangalore.',
          style: serif(22, cream),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Text(
            'I design, build, release and look after Flutter apps, mostly in '
            'healthcare. The team ships more brands. The code stays one.',
            style: copy(cream),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ShowcaseButton(text: 'See the apps', onPressed: widget.onApps),
            ShowcaseButton(
              text: 'Email me',
              outlined: true,
              onPressed: () => openLink(context, 'mailto:$ownerEmail'),
            ),
            ShowcaseButton(
              text: 'Resume',
              outlined: true,
              onPressed: () => openLink(context, resumeUrl),
            ),
          ],
        ),
      ],
    );
    final phone = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          label: 'Change the brand on the phone',
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () =>
                  setState(() => _brand = (_brand + 1) % brandSkins.length),
              child: PhoneFrame(
                height: 370,
                screen: BrandScreen(skin: brandSkins[_brand]),
              ),
            ),
          ),
        ),
      ],
    );
    final note = Transform.rotate(
      angle: -0.03,
      child: Container(
        color: cream,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        child: Text('Tap the phone. Same code, new brand.', style: label(ink)),
      ),
    );

    if (wide) {
      final height = (MediaQuery.sizeOf(context).height).clamp(640.0, 860.0);
      const desk = 130.0;
      return SizedBox(
        height: height,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final centerX = constraints.maxWidth * 0.76;
            return Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: DeskPainter(
                      look: widget.look,
                      centerX: centerX,
                      deskHeight: desk,
                    ),
                  ),
                ),
                Positioned(
                  left: 56,
                  top: 0,
                  bottom: desk,
                  width: constraints.maxWidth * 0.5 - 40,
                  child: Align(alignment: Alignment.centerLeft, child: intro),
                ),
                Positioned(
                  left: centerX - 150,
                  width: 300,
                  bottom: desk - 14,
                  child: Center(child: phone),
                ),
                Positioned(
                  left: centerX - 170,
                  width: 340,
                  bottom: 48,
                  child: Center(child: note),
                ),
              ],
            );
          },
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedContainer(
            duration: _fast,
            color: widget.look.wallShade,
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
            child: intro,
          ),
          SizedBox(
            height: 610,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: DeskPainter(
                      look: widget.look,
                      centerX: constraints.maxWidth / 2,
                      deskHeight: 100,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 86,
                  child: Center(child: phone),
                ),
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 26,
                  child: Center(
                    child: FittedBox(fit: BoxFit.scaleDown, child: note),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Apps extends StatefulWidget {
  final Look look;
  final bool wide;

  const _Apps({super.key, required this.look, required this.wide});

  @override
  State<_Apps> createState() => _AppsState();
}

class _AppsState extends State<_Apps> {
  int _selected = 0;

  void _select(int index) {
    if (index != _selected) setState(() => _selected = index);
  }

  Widget _name(int index) {
    final selected = index == _selected;
    return InkWell(
      onTap: () => _select(index),
      onHover: widget.wide
          ? (hovering) => hovering ? _select(index) : null
          : null,
      onFocusChange: (focused) => focused ? _select(index) : null,
      child: AnimatedPadding(
        duration: _fast,
        curve: Curves.easeOut,
        padding: EdgeInsets.fromLTRB(selected ? 14 : 0, 10, 0, 10),
        child: Text(
          projects[index].title,
          style: display(
            widget.wide ? 32 : 28,
            selected ? marigold : cream.withValues(alpha: 0.6),
          ).copyWith(height: 1.15),
        ),
      ),
    );
  }

  Widget _details(Project project) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(project.category, style: label(marigold)),
      const SizedBox(height: 12),
      Text(project.summary, style: serif(20, cream)),
      const SizedBox(height: 16),
      Text(project.stack.join('  /  '), style: copy(cream, size: 14)),
      const SizedBox(height: 24),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final (i, link) in project.links.indexed)
            ShowcaseButton(
              text: link.label,
              outlined: i > 0,
              onPressed: () => openLink(context, link.url),
            ),
        ],
      ),
    ],
  );

  Widget _phone(Project project, double height) => AnimatedSwitcher(
    duration: _fast,
    child: PhoneFrame(
      key: ValueKey(project.slug),
      height: height,
      screen: AppSketch(slug: project.slug),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    final project = projects[_selected];
    return _Band(
      color: widget.look.dark,
      wide: wide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Headline('Out in\nthe World.', color: cream, wide: wide),
          const SizedBox(height: 16),
          Text(
            'Eight apps I built. The screens are sketches, the apps are real.',
            style: copy(cream),
          ),
          const SizedBox(height: 40),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < projects.length; i++) _name(i),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                _phone(project, 430),
                const SizedBox(width: 40),
                Expanded(flex: 5, child: _details(project)),
              ],
            )
          else
            for (var i = 0; i < projects.length; i++) ...[
              _name(i),
              AnimatedSize(
                duration: _fast,
                alignment: Alignment.topCenter,
                child: i == _selected
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          children: [
                            _phone(project, 330),
                            const SizedBox(height: 28),
                            _details(project),
                          ],
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
        ],
      ),
    );
  }
}

/// Every skill, always visible, so it can be scanned quickly.
class _Skills extends StatelessWidget {
  final bool wide;

  const _Skills({super.key, required this.wide});

  Widget _group(SkillGroup group) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 20),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: ink.withValues(alpha: 0.25))),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(group.title, style: display(22, ink)),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final skill in group.skills)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Text(skill, style: label(ink)),
              ),
          ],
        ),
      ],
    ),
  );

  Widget _column(Iterable<SkillGroup> groups) =>
      Column(children: [for (final group in groups) _group(group)]);

  @override
  Widget build(BuildContext context) {
    final half = (skillGroups.length / 2).ceil();
    return _Band(
      color: cream,
      wide: wide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Headline('Skills.', color: ink, wide: wide),
          const SizedBox(height: 40),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _column(skillGroups.take(half))),
                const SizedBox(width: 64),
                Expanded(child: _column(skillGroups.skip(half))),
              ],
            )
          else
            _column(skillGroups),
        ],
      ),
    );
  }
}

/// Panels that slide open like books pulled from a shelf.
class _Craft extends StatefulWidget {
  final Look look;
  final bool wide;

  const _Craft({super.key, required this.look, required this.wide});

  @override
  State<_Craft> createState() => _CraftState();
}

class _CraftState extends State<_Craft> {
  static const _spine = 76.0;
  int _open = 0;

  Color _color(int index) => Color.lerp(
    widget.look.wall,
    widget.look.wallShade,
    index / (strengths.length - 1),
  )!;

  Widget _content(Strength strength) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(strength.name, style: label(marigold)),
      const SizedBox(height: 12),
      Text(strength.headline, style: display(widget.wide ? 44 : 32, cream)),
      const SizedBox(height: 18),
      Text(strength.text, style: copy(cream)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    return _Band(
      color: widget.look.dark,
      wide: wide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Headline('What I Bring.', color: cream, wide: wide),
          const SizedBox(height: 40),
          if (wide) _shelf() else _stack(),
        ],
      ),
    );
  }

  Widget _shelf() => LayoutBuilder(
    builder: (context, constraints) {
      final openWidth = constraints.maxWidth - _spine * (strengths.length - 1);
      return SizedBox(
        height: 490,
        // Clipped, because widths animate and can briefly add up to more.
        child: ClipRect(
          child: OverflowBox(
            alignment: Alignment.centerLeft,
            maxWidth: double.infinity,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, strength) in strengths.indexed)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 450),
                    curve: Curves.easeInOutCubic,
                    width: i == _open ? openWidth : _spine,
                    height: 490,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: _color(i),
                      border: Border(
                        right: BorderSide(color: widget.look.dark, width: 3),
                      ),
                    ),
                    child: i == _open
                        ? _openPanel(strength, openWidth)
                        : _closedPanel(i, strength),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );

  Widget _openPanel(Strength strength, double width) => OverflowBox(
    alignment: Alignment.centerLeft,
    minWidth: width,
    maxWidth: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Row(
        children: [
          Expanded(flex: 3, child: _content(strength)),
          const SizedBox(width: 32),
          Expanded(
            flex: 2,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  color: marigold,
                  shape: BoxShape.circle,
                ),
                child: Icon(strength.icon, size: 116, color: ink),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _closedPanel(int index, Strength strength) => InkWell(
    onTap: () => setState(() => _open = index),
    child: Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: RotatedBox(
          quarterTurns: 3,
          child: Text(
            strength.name,
            maxLines: 1,
            softWrap: false,
            style: display(26, cream).copyWith(height: 1.2),
          ),
        ),
      ),
    ),
  );

  Widget _stack() => Column(
    children: [
      for (final (i, strength) in strengths.indexed)
        InkWell(
          onTap: () => setState(() => _open = i),
          child: AnimatedSize(
            duration: _fast,
            alignment: Alignment.topCenter,
            child: Container(
              width: double.infinity,
              color: _color(i),
              margin: const EdgeInsets.only(bottom: 3),
              padding: EdgeInsets.all(i == _open ? 28 : 20),
              child: i == _open
                  ? _content(strength)
                  : Text(strength.name, style: display(24, cream)),
            ),
          ),
        ),
    ],
  );
}

/// Six weeks of work, struck out when the shared framework is on.
class _Story extends StatefulWidget {
  final bool wide;

  const _Story({super.key, required this.wide});

  @override
  State<_Story> createState() => _StoryState();
}

class _StoryState extends State<_Story> {
  bool _shared = false;

  Widget _choice(String text, bool value) {
    final selected = _shared == value;
    return Semantics(
      selected: selected,
      child: ShowcaseButton(
        text: text,
        fill: ink,
        foreground: cream,
        outlined: !selected,
        onPressed: () => setState(() => _shared = value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Headline('Six Weeks\nBecame One.', color: ink, wide: wide),
        const SizedBox(height: 24),
        Text(
          'Launching a new brand used to take six weeks. At Reya AI I '
          'architected one Flutter framework that every brand shares, and '
          'the same job now takes under one. Love.Life, cereneo Prevention '
          'and MORROW all run on it.',
          style: copy(ink, size: 17),
        ),
        const SizedBox(height: 16),
        Text('Try it with the switch.', style: serif(18, ink)),
      ],
    );
    final board = Container(
      color: Colors.white,
      padding: EdgeInsets.all(wide ? 36 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Time to launch a brand', style: display(24, ink)),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _choice('Before', false),
              _choice('Shared framework', true),
            ],
          ),
          const SizedBox(height: 24),
          for (var week = 1; week <= 6; week++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 200 + week * 70),
                curve: Curves.easeInOut,
                tween: Tween(end: _shared && week > 1 ? 0 : 1),
                builder: (context, value, _) => Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(height: 34, color: const Color(0xFFF1EADC)),
                    FractionallySizedBox(
                      widthFactor: value,
                      child: Container(
                        height: 34,
                        color: _shared ? const Color(0xFF17605A) : coral,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        'Week $week',
                        style: label(
                          value > 0.5 ? Colors.white : Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            _shared
                ? 'Under a week. 90%+ of the modules are already there.'
                : 'Six weeks for every single brand.',
            style: serif(20, ink),
          ),
        ],
      ),
    );
    return _Band(
      color: cream,
      wide: wide,
      child: wide
          ? Row(
              children: [
                Expanded(child: text),
                const SizedBox(width: 64),
                Expanded(child: board),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [text, const SizedBox(height: 40), board],
            ),
    );
  }
}

class _Record extends StatelessWidget {
  final Look look;
  final bool wide;

  const _Record({required this.look, required this.wide});

  @override
  Widget build(BuildContext context) {
    return _Band(
      color: look.wall,
      wide: wide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Headline('For the Record.', color: cream, wide: wide),
          const SizedBox(height: 40),
          for (final (value, text) in record)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: cream.withValues(alpha: 0.4)),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: wide ? 260 : 116,
                    child: Text(
                      value,
                      style: display(wide ? 56 : 34, marigold),
                    ),
                  ),
                  Expanded(
                    child: Text(text, style: serif(wide ? 24 : 18, cream)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Contact extends StatelessWidget {
  final bool wide;

  const _Contact({super.key, required this.wide});

  @override
  Widget build(BuildContext context) {
    return _Band(
      color: marigold,
      wide: wide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Headline('Let’s Ship\nSomething.', color: ink, wide: wide),
          const SizedBox(height: 24),
          Text(ownerEmail, style: serif(wide ? 28 : 22, ink)),
          const SizedBox(height: 28),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final (i, link) in contactLinks.indexed)
                ShowcaseButton(
                  text: link.label,
                  fill: ink,
                  foreground: cream,
                  outlined: i > 0,
                  onPressed: () => openLink(context, link.url),
                ),
            ],
          ),
          const SizedBox(height: 56),
          Wrap(
            spacing: 24,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton(
                onPressed: () => _openClassicSite(context),
                style: TextButton.styleFrom(
                  foregroundColor: ink,
                  padding: EdgeInsets.zero,
                ),
                child: Text(
                  'Switch to the classic site',
                  style: label(
                    ink,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
              Text(
                'Copyright © ${DateTime.now().year} $ownerName',
                style: copy(ink, size: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
