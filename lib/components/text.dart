import 'package:flutter/material.dart';
import 'package:tarun_portfolio/components/color.dart';
import 'package:tarun_portfolio/components/spacing.dart';
import 'package:tarun_portfolio/components/typography.dart';

/// Left-aligned text with a bottom margin; the base for the variants below.
class _TextBlock extends StatelessWidget {
  final String text;
  final TextStyle style;
  final EdgeInsets margin;
  final bool header;

  const _TextBlock(
    this.text, {
    required this.style,
    required this.margin,
    this.header = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: header,
      child: Container(
        alignment: Alignment.centerLeft,
        margin: margin,
        child: Text(text, style: style),
      ),
    );
  }
}

class TextHeadline extends StatelessWidget {
  final String text;

  const TextHeadline({super.key, required this.text});

  @override
  Widget build(BuildContext context) => _TextBlock(
    text.toUpperCase(),
    style: headlineTextStyle,
    margin: marginBottom12,
    header: true,
  );
}

class TextHeadlineSecondary extends StatelessWidget {
  final String text;

  const TextHeadlineSecondary({super.key, required this.text});

  @override
  Widget build(BuildContext context) => _TextBlock(
    text,
    style: headlineSecondaryTextStyle,
    margin: marginBottom12,
    header: true,
  );
}

class TextBody extends StatelessWidget {
  final String text;
  final EdgeInsets margin;

  const TextBody({super.key, required this.text, this.margin = marginBottom24});

  @override
  Widget build(BuildContext context) =>
      _TextBlock(text, style: bodyTextStyle, margin: margin);
}

class TextBodySecondary extends StatelessWidget {
  final String text;

  const TextBodySecondary({super.key, required this.text});

  @override
  Widget build(BuildContext context) =>
      _TextBlock(text, style: subtitleTextStyle, margin: marginBottom24);
}

class TextBlockquote extends StatelessWidget {
  final String text;

  const TextBlockquote({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: marginBottom24,
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(width: 2, color: blockquoteBorder)),
      ),
      padding: const EdgeInsets.only(left: 20),
      child: Text(text, style: bodyTextStyle),
    );
  }
}

class BulletList extends StatelessWidget {
  final List<String> items;

  const BulletList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: marginBottom12,
      child: Column(
        children: [
          for (final item in items)
            Padding(
              padding: marginBottom12,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 20, child: Text('–', style: bodyTextStyle)),
                  Expanded(child: Text(item, style: bodyTextStyle)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
