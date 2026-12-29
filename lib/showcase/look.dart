import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color ink = Color(0xFF0B1416);
const Color cream = Color(0xFFF7ECD9);
const Color marigold = Color(0xFFF4B23E);
const Color coral = Color(0xFFE8694A);

/// Colours that change with the lamp switch.
class Look {
  final bool lampOn;

  const Look({required this.lampOn});

  Color get wall => lampOn ? const Color(0xFF17605A) : const Color(0xFF0E3230);
  Color get wallShade =>
      lampOn ? const Color(0xFF0F4743) : const Color(0xFF0A2423);
  Color get dark => lampOn ? const Color(0xFF102523) : ink;
}

TextStyle display(double size, Color color) => GoogleFonts.fraunces(
  fontSize: size,
  height: 1.0,
  letterSpacing: -size * 0.015,
  fontWeight: FontWeight.w900,
  color: color,
);

TextStyle serif(double size, Color color) => GoogleFonts.fraunces(
  fontSize: size,
  height: 1.3,
  fontWeight: FontWeight.w500,
  color: color,
);

TextStyle copy(Color color, {double size = 16}) =>
    GoogleFonts.openSans(fontSize: size, height: 1.6, color: color);

TextStyle label(Color color) => GoogleFonts.montserrat(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: color,
);

class ShowcaseButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color fill;
  final Color foreground;

  /// Draws only the border, in [fill].
  final bool outlined;

  const ShowcaseButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fill = cream,
    this.foreground = ink,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: outlined ? Colors.transparent : fill,
        foregroundColor: outlined ? fill : foreground,
        side: BorderSide(color: fill, width: 1.5),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        textStyle: label(foreground),
      ),
      child: Text(text),
    );
  }
}

/// Fades and lifts [child] in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  final Widget child;

  const Reveal({super.key, required this.child});

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  ScrollPosition? _position;
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    if (_shown) return;
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.92) {
      _position?.removeListener(_check);
      setState(() => _shown = true);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    const duration = Duration(milliseconds: 600);
    return AnimatedOpacity(
      opacity: _shown ? 1 : 0,
      duration: duration,
      child: AnimatedSlide(
        offset: _shown ? Offset.zero : const Offset(0, 0.06),
        duration: duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
