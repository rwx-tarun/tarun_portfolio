import 'package:flutter/material.dart';
import 'package:tarun_portfolio/components/components.dart';
import 'package:tarun_portfolio/data/portfolio.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      title: 'Skills | $ownerName',
      children: [
        const TextHeadline(text: 'Skills'),
        const SizedBox(height: 12),
        for (final group in skillGroups) ...[
          TextHeadlineSecondary(text: group.title),
          TagWrapper(tags: group.skills),
        ],
        const SizedBox(height: 40),
      ],
    );
  }
}
