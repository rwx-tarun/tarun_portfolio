import 'package:flutter/material.dart';

/// A made-up brand skin for the phone in the hero.
class BrandSkin {
  final Color primary;
  final Color background;
  final IconData icon;

  const BrandSkin(this.primary, this.background, this.icon);
}

const List<BrandSkin> brandSkins = [
  BrandSkin(Color(0xFFE8694A), Color(0xFFFFF4EC), Icons.favorite),
  BrandSkin(Color(0xFF2F6FDE), Color(0xFFEDF3FF), Icons.water_drop),
  BrandSkin(Color(0xFF3E8E5A), Color(0xFFEFF8F0), Icons.eco),
  BrandSkin(Color(0xFF7A4FC9), Color(0xFFF5EFFF), Icons.nightlight_round),
  BrandSkin(Color(0xFFD9930D), Color(0xFFFFF8E6), Icons.wb_sunny),
];

class Strength {
  final String name;
  final String headline;
  final String text;
  final IconData icon;

  const Strength(this.name, this.headline, this.text, this.icon);
}

const List<Strength> strengths = [
  Strength(
    'Architecture',
    'Build It Once.',
    'A modular, white-label Flutter framework with a plugin architecture. '
        'Each brand gets its own look and features, and nobody forks the code.',
    Icons.layers_outlined,
  ),
  Strength(
    'Releases',
    'Nobody Touches the Button.',
    'Bitrise pipelines build and release the Android and iOS apps with zero '
        'manual intervention.',
    Icons.rocket_launch_outlined,
  ),
  Strength(
    'Integrations',
    'Plug It In.',
    'Firebase, Stripe, Twilio and Braze sit behind standard internal '
        'wrappers. That cut integration time on new projects by about 60%. '
        'I also built live order tracking in Android notifications, with '
        'Dynamic Island code for iPhone.',
    Icons.power_outlined,
  ),
  Strength(
    'Security',
    'Lock the Door.',
    'Jailbreak and root detection, app integrity checks, secure local storage '
        'and runtime protection for sensitive user data.',
    Icons.lock_outline,
  ),
  Strength(
    'Mentoring',
    'Leave the Team Better.',
    'I mentored junior developers through code reviews and architecture '
        'pairing. They reached mid-level within 18 months.',
    Icons.groups_outlined,
  ),
];

const List<(String, String)> record = [
  ('90%+', 'of modules reused across brands'),
  ('98.4', 'percentile in the eLitmus exam'),
  ('2024', 'Ace Card Award, Performer of the Quarter at Reya AI'),
];
