import 'package:flutter/material.dart';
import 'package:tarun_portfolio/components/components.dart';
import 'package:tarun_portfolio/data/portfolio.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      title: 'Experience | $ownerName',
      children: [
        const TextHeadline(text: 'Experience'),
        const SizedBox(height: 12),
        const TextHeadlineSecondary(text: jobTitle),
        const TextBodySecondary(text: jobMeta),
        const TextBlockquote(text: jobHighlight),
        const BulletList(items: jobDetails),
        divider,
        const SizedBox(height: 24),
        const TextHeadline(text: 'Recognition'),
        const SizedBox(height: 12),
        for (final (title, detail) in recognition) ...[
          TextHeadlineSecondary(text: title),
          TextBody(text: detail),
        ],
        divider,
        const SizedBox(height: 24),
        const TextHeadline(text: 'Education'),
        const SizedBox(height: 12),
        const TextHeadlineSecondary(text: degree),
        const TextBodySecondary(text: degreeMeta),
        const TextHeadlineSecondary(text: 'Languages'),
        const TextBody(text: languages),
        const SizedBox(height: 40),
      ],
    );
  }
}
