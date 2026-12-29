import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tarun_portfolio/showcase/look.dart';
import 'package:tarun_portfolio/showcase/showcase_data.dart';

/// The hero backdrop: a hanging lamp, its light, a desk, a mug and a plant.
/// Everything is placed around [centerX], where the phone stands.
class DeskPainter extends CustomPainter {
  final Look look;
  final double centerX;
  final double deskHeight;

  const DeskPainter({
    required this.look,
    required this.centerX,
    required this.deskHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final deskTop = size.height - deskHeight;
    final fill = Paint()..isAntiAlias = true;
    canvas.drawRect(Offset.zero & size, fill..color = look.wall);

    const lampBottom = 92.0;
    // Hard-edged pool of light, like a poster.
    if (look.lampOn) {
      canvas.drawPath(
        Path()
          ..moveTo(centerX - 62, lampBottom)
          ..lineTo(centerX + 62, lampBottom)
          ..lineTo(centerX + 300, deskTop)
          ..lineTo(centerX - 300, deskTop)
          ..close(),
        fill..color = marigold.withValues(alpha: 0.20),
      );
    }

    // Phone shadow on the wall.
    canvas.drawRRect(
      RRect.fromLTRBR(
        centerX - 40,
        deskTop - 330,
        centerX + 150,
        deskTop + 10,
        const Radius.circular(26),
      ),
      fill..color = look.wallShade,
    );

    // Desk.
    canvas.drawRect(
      Rect.fromLTRB(0, deskTop, size.width, size.height),
      fill..color = look.dark,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, deskTop, size.width, 8),
      fill..color = look.lampOn ? marigold : const Color(0xFF7A5A20),
    );

    // Lamp.
    canvas.drawRect(Rect.fromLTWH(centerX - 1.5, 0, 3, 40), fill..color = ink);
    canvas.drawPath(
      Path()
        ..moveTo(centerX - 16, 38)
        ..lineTo(centerX + 16, 38)
        ..quadraticBezierTo(centerX + 34, 58, centerX + 80, lampBottom)
        ..lineTo(centerX - 80, lampBottom)
        ..quadraticBezierTo(centerX - 34, 58, centerX - 16, 38)
        ..close(),
      fill..color = ink,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(centerX, lampBottom),
        width: 52,
        height: 26,
      ),
      0,
      math.pi,
      true,
      fill..color = look.lampOn ? cream : const Color(0xFF3B4A48),
    );

    _mug(canvas, Offset(centerX - 158, deskTop), fill);
    _plant(canvas, Offset(centerX + 168, deskTop), fill);
  }

  void _mug(Canvas canvas, Offset base, Paint fill) {
    canvas.drawCircle(
      base + const Offset(-32, -30),
      15,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..color = coral,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(base.dx - 30, base.dy - 58, 60, 58),
        bottomLeft: const Radius.circular(12),
        bottomRight: const Radius.circular(12),
      ),
      fill..color = coral,
    );
    canvas.drawRect(
      Rect.fromLTWH(base.dx - 30, base.dy - 58, 60, 8),
      fill..color = const Color(0xFFB9472C),
    );
  }

  void _plant(Canvas canvas, Offset base, Paint fill) {
    fill.color = look.lampOn
        ? const Color(0xFF6FB07F)
        : const Color(0xFF3F7550);
    for (final angle in const [-0.85, -0.4, 0.0, 0.45, 0.9]) {
      canvas.save();
      canvas.translate(base.dx, base.dy - 48);
      canvas.rotate(angle);
      canvas.drawPath(
        Path()
          ..moveTo(0, 0)
          ..quadraticBezierTo(-20, -48, 0, -92)
          ..quadraticBezierTo(20, -48, 0, 0),
        fill,
      );
      canvas.restore();
    }
    canvas.drawPath(
      Path()
        ..moveTo(base.dx - 32, base.dy - 52)
        ..lineTo(base.dx + 32, base.dy - 52)
        ..lineTo(base.dx + 22, base.dy)
        ..lineTo(base.dx - 22, base.dy)
        ..close(),
      fill..color = cream,
    );
  }

  @override
  bool shouldRepaint(DeskPainter old) =>
      old.look.lampOn != look.lampOn ||
      old.centerX != centerX ||
      old.deskHeight != deskHeight;
}

/// A phone outline around a 180x360 [screen], scaled to [height].
class PhoneFrame extends StatelessWidget {
  final double height;
  final Widget screen;

  const PhoneFrame({super.key, required this.height, required this.screen});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: FittedBox(
        child: Container(
          width: 200,
          height: 380,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ink,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFF35484A), width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: screen,
          ),
        ),
      ),
    );
  }
}

Widget _bar(double width, Color color, {double height = 9}) => Container(
  width: width,
  height: height,
  decoration: BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(height / 2),
  ),
);

/// The same screen for every brand; only the skin changes.
class BrandScreen extends StatelessWidget {
  final BrandSkin skin;

  const BrandScreen({super.key, required this.skin});

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 350);
    final soft = skin.primary.withValues(alpha: 0.22);
    return AnimatedContainer(
      duration: duration,
      color: skin.background,
      child: Column(
        children: [
          AnimatedContainer(
            duration: duration,
            height: 138,
            color: skin.primary,
            alignment: Alignment.center,
            child: AnimatedSwitcher(
              duration: duration,
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                skin.icon,
                key: ValueKey(skin.icon),
                size: 62,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _bar(100, skin.primary, height: 12),
                  _bar(140, soft),
                  Row(
                    children: [
                      for (var i = 0; i < 2; i++) ...[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            height: 62,
                            decoration: BoxDecoration(
                              color: soft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  _bar(120, soft),
                  _bar(double.infinity, skin.primary, height: 34),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A simple drawing of what each project does. Not a screenshot.
class AppSketch extends StatelessWidget {
  final String slug;

  const AppSketch({super.key, required this.slug});

  @override
  Widget build(BuildContext context) {
    final (color, icon, body) = switch (slug) {
      'love-life' => (coral, Icons.favorite, _rings()),
      'cereneo-prevention' => (
        const Color(0xFF0F5C43),
        Icons.psychology,
        _plan(),
      ),
      'morrow' => (const Color(0xFF8F6068), Icons.wb_twilight, _week()),
      'reya-diabetes-remote-care' => (
        const Color(0xFF2F6FDE),
        Icons.water_drop,
        _glucose(),
      ),
      'currynest' => (const Color(0xFFD9730D), Icons.ramen_dining, _menu()),
      'sunseva' => (const Color(0xFF1B6B73), Icons.wb_sunny, _solar()),
      'chatterbox' => (const Color(0xFF3E8E5A), Icons.chat_bubble, _chat()),
      _ => (const Color(0xFF7A4FC9), Icons.pie_chart, _usage()),
    };
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            height: 74,
            color: color,
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 24),
                const SizedBox(width: 10),
                _bar(74, Colors.white70),
              ],
            ),
          ),
          Expanded(
            child: Padding(padding: const EdgeInsets.all(14), child: body),
          ),
        ],
      ),
    );
  }

  Widget _rings() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SizedBox(
        width: 120,
        height: 120,
        child: CustomPaint(
          painter: _ArcPainter(const [
            (coral, 0.78, 52),
            (marigold, 0.6, 38),
            (Color(0xFF17605A), 0.45, 24),
          ]),
        ),
      ),
      for (final color in [coral, marigold]) _row(Icons.event_available, color),
    ],
  );

  Widget _plan() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Icon(Icons.psychology, size: 100, color: Color(0xFF0F5C43)),
      _row(Icons.bedtime, const Color(0xFF2F6FDE)),
      _row(Icons.self_improvement, const Color(0xFF0F5C43)),
      _row(Icons.medication, coral),
    ],
  );

  Widget _week() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SizedBox(
        height: 110,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final (i, height) in const [
              52.0, 70.0, 46.0, 86.0, 74.0, 108.0, 92.0, //
            ].indexed)
              Container(
                width: 15,
                height: height,
                decoration: BoxDecoration(
                  color: i == 5 ? marigold : const Color(0xFFD3BCC0),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
          ],
        ),
      ),
      _row(Icons.favorite_border, coral),
      _row(Icons.restaurant, marigold),
      _row(Icons.calendar_month, const Color(0xFF8F6068)),
    ],
  );

  Widget _glucose() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SizedBox(
        height: 116,
        width: double.infinity,
        child: CustomPaint(painter: _LinePainter()),
      ),
      _row(Icons.bluetooth, const Color(0xFF2F6FDE)),
      _row(Icons.notifications, coral),
    ],
  );

  Widget _menu() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _row(Icons.rice_bowl, const Color(0xFFD9730D)),
      _row(Icons.local_pizza, coral),
      _row(Icons.icecream, marigold),
      Row(
        children: [
          const Icon(Icons.store, size: 20, color: Color(0xFFD9730D)),
          Expanded(child: Container(height: 3, color: const Color(0xFFD9730D))),
          const Icon(Icons.delivery_dining, size: 26, color: Color(0xFFD9730D)),
          Expanded(child: Container(height: 3, color: Colors.black12)),
          const Icon(Icons.home, size: 20, color: Colors.black26),
        ],
      ),
    ],
  );

  Widget _solar() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Icon(Icons.solar_power, size: 100, color: marigold),
      _row(Icons.report_problem, coral),
      _row(Icons.build, const Color(0xFF2F6FDE)),
      _row(Icons.check_circle, const Color(0xFF3E8E5A)),
    ],
  );

  Widget _chat() {
    Widget bubble(double width, {required bool mine}) => Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: width,
        height: 36,
        decoration: BoxDecoration(
          color: mine ? const Color(0xFF3E8E5A) : const Color(0xFFE6EDE8),
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        bubble(100, mine: false),
        bubble(84, mine: true),
        bubble(118, mine: false),
        bubble(64, mine: true),
        Row(
          children: [
            Expanded(
              child: _bar(double.infinity, const Color(0xFFE6EDE8), height: 30),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.videocam, color: Color(0xFF3E8E5A), size: 28),
          ],
        ),
      ],
    );
  }

  Widget _usage() => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SizedBox(
        width: 124,
        height: 124,
        child: CustomPaint(painter: _PiePainter()),
      ),
      for (final (color, width) in const [
        (Color(0xFF7A4FC9), 130.0),
        (coral, 96.0),
        (marigold, 70.0),
        (Color(0xFF3E8E5A), 48.0),
      ])
        Align(
          alignment: Alignment.centerLeft,
          child: _bar(width, color, height: 12),
        ),
    ],
  );

  Widget _row(IconData icon, Color color) => Row(
    children: [
      Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 22, color: color),
      ),
      const SizedBox(width: 10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bar(78, Colors.black26),
          const SizedBox(height: 7),
          _bar(50, Colors.black12),
        ],
      ),
    ],
  );
}

class _ArcPainter extends CustomPainter {
  /// Colour, filled fraction and radius of each ring.
  final List<(Color, double, double)> rings;

  const _ArcPainter(this.rings);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (final (color, fraction, radius) in rings) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 10;
      canvas.drawCircle(
        center,
        radius,
        paint..color = color.withValues(alpha: 0.18),
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        fraction * 2 * math.pi,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_ArcPainter old) => false;
}

class _LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const blue = Color(0xFF2F6FDE);
    canvas.drawRect(
      Rect.fromLTRB(0, size.height * .3, size.width, size.height * .7),
      Paint()..color = blue.withValues(alpha: 0.12),
    );
    const points = [.62, .5, .22, .4, .58, .45, .55];
    final path = Path();
    for (final (i, y) in points.indexed) {
      final p = Offset(
        6 + (size.width - 12) * i / (points.length - 1),
        size.height * y,
      );
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      canvas.drawCircle(p, 5, Paint()..color = y < .3 ? coral : blue);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = blue,
    );
  }

  @override
  bool shouldRepaint(_LinePainter old) => false;
}

class _PiePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var start = -math.pi / 2;
    for (final (color, share) in const [
      (Color(0xFF7A4FC9), .36),
      (coral, .25),
      (marigold, .18),
      (Color(0xFF3E8E5A), .12),
      (Color(0xFF2F6FDE), .09),
    ]) {
      final sweep = share * 2 * math.pi;
      canvas.drawArc(
        Offset.zero & size,
        start,
        sweep,
        true,
        Paint()..color = color,
      );
      start += sweep;
    }
    canvas.drawCircle(
      size.center(Offset.zero),
      size.width * .24,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_PiePainter old) => false;
}
