// All site content lives here. Edit this file to update the portfolio.

class SiteLink {
  final String label;
  final String url;

  const SiteLink(this.label, this.url);
}

class Project {
  /// Used in the URL: `/projects/<slug>`.
  final String slug;
  final String title;
  final String category;
  final String image;
  final String summary;
  final List<String> details;
  final List<String> stack;
  final List<SiteLink> links;

  const Project({
    required this.slug,
    required this.title,
    required this.category,
    required this.image,
    required this.summary,
    required this.details,
    required this.stack,
    required this.links,
  });
}

class SkillGroup {
  final String title;
  final List<String> skills;

  const SkillGroup(this.title, this.skills);
}

const String ownerName = 'Tarun Singh';
const String ownerRole = 'Senior Mobile Engineer';
const String ownerLocation = 'Bangalore, India';
const String ownerEmail = 'tarun6937@gmail.com';

/// The document must be shared as "Anyone with the link" for visitors to see it.
const String resumeUrl =
    'https://docs.google.com/document/d/112laVMTwLXf3oiCixf6zcUCtNF7OzXCl/preview';

const String heroImage = 'assets/images/paper_flower_overhead_bw_w1080.jpg';

const String ownerSummary =
    'I have 6+ years of experience architecting and '
    'shipping 10+ production Flutter apps, with a focus on healthcare. I work '
    'across clean architecture, state management, CI/CD pipelines and '
    'third-party SDK integration, and I lead and mentor distributed teams.';

/// Headline numbers shown on the home page.
const List<(String, String)> stats = [
  ('6+', 'Years of experience'),
  ('10+', 'Production apps'),
  ('10+', 'Brands on one codebase'),
  ('90%+', 'Module reuse'),
];

/// The short list on the home page; `skillGroups` has everything.
const List<String> coreSkills = [
  'Flutter',
  'Dart',
  'Swift',
  'BLoC / Cubit',
  'Clean Architecture',
  'Firebase',
  'REST APIs',
  'GraphQL',
  'Bitrise',
  'Codemagic',
  'Stripe',
  'App Security',
];

const String availability =
    'Open to Senior, Lead and Staff Mobile Engineer roles: remote, hybrid, or '
    'relocation.';

const List<SiteLink> contactLinks = [
  SiteLink('Email', 'mailto:$ownerEmail'),
  SiteLink('Resume', resumeUrl),
  SiteLink('LinkedIn', 'https://www.linkedin.com/in/tarun-singh-41b89b131/'),
  SiteLink('GitHub', 'https://github.com/rwx-tarun/'),
  SiteLink('LeetCode', 'https://leetcode.com/u/wakeuptarun/'),
];

const List<Project> projects = [
  Project(
    slug: 'love-life',
    title: 'Love.Life',
    category: 'Healthcare  /  White-Label Brand',
    image: 'assets/images/joy_note_coffee_eyeglasses_overhead_bw_w1080.jpg',
    summary:
        'A cross-platform mobile app giving users access to personalized '
        'wellness and digital health services.',
    details: [
      'One of the 10+ brands on my shared Flutter framework',
      'Health analytics dashboards with charts',
      'Personalized care plans and membership packages',
      'Service booking, chat and real-time notifications',
      'AI-driven health monitoring features',
    ],
    stack: [
      'Flutter',
      'Firebase',
      'Push Notifications',
      'Stripe',
      'REST APIs',
      'Stacked',
    ],
    links: [
      SiteLink(
        'Play Store',
        'https://play.google.com/store/apps/details?id=life.love.member',
      ),
      SiteLink(
        'App Store',
        'https://apps.apple.com/in/app/love-life/id6502749135',
      ),
    ],
  ),
  Project(
    slug: 'cereneo-prevention',
    title: 'cereneo Prevention',
    category: 'Healthcare  /  White-Label Brand',
    image: 'assets/images/cereneo_prevention_bw_w1080.jpg',
    summary:
        'A brain health companion app that supports members with personalized '
        'prevention plans, during their stay and after it.',
    details: [
      'One of the 10+ brands on my shared Flutter framework',
      'Daily to-dos and goals from a personal care plan',
      'Lab results, assessments and health reports in one place',
      'Vitals, supplements and medications',
      'Bookable services, packages and memberships',
      'In-app messages and document alerts',
      'Zoom video appointments and Apple Health sync',
      'Encrypted storage with jailbreak and root detection',
    ],
    stack: [
      'Flutter',
      'Stacked',
      'Firebase Messaging',
      'Zoom Video SDK',
      'Apple Health',
      'REST APIs',
    ],
    links: [
      SiteLink(
        'Play Store',
        'https://play.google.com/store/apps/details?id=com.cereneoprevention.member&hl=en',
      ),
      SiteLink(
        'App Store',
        'https://apps.apple.com/in/app/cereneo-prevention/id6760455471',
      ),
    ],
  ),
  Project(
    slug: 'morrow',
    title: 'MORROW',
    category: 'Longevity & Wellness  /  White-Label Brand',
    image: 'assets/images/morrow_bw_w1080.jpg',
    summary:
        'A longevity and wellness app that brings health data, appointments '
        'and care team support together for members.',
    details: [
      'One of the 10+ brands on my shared Flutter framework',
      'Health dashboard with vitals and health reports',
      'Daily to-dos, goals and meal logging',
      'Secure chat with the care team',
      'Appointment scheduling and rescheduling',
      'In-app purchase of packages, therapies and services',
      'Zoom video appointments and Apple Health sync',
      'Encrypted storage with jailbreak and root detection',
    ],
    stack: [
      'Flutter',
      'Stacked',
      'Firebase Messaging',
      'Braze',
      'Zoom Video SDK',
      'Apple Health',
      'REST APIs',
    ],
    links: [
      SiteLink(
        'Play Store',
        'https://play.google.com/store/apps/details?id=com.morrowhealth.member&hl=en',
      ),
      SiteLink(
        'App Store',
        'https://apps.apple.com/in/app/morrow/id6753286469',
      ),
    ],
  ),
  Project(
    slug: 'reya-diabetes-remote-care',
    title: 'Reya Diabetes Remote Care',
    category: 'Healthcare',
    image: 'assets/images/iphone_cactus_tea_overhead_bw_w1080.jpg',
    summary:
        'A remote diabetes care platform that lets patients monitor and manage '
        'their blood glucose through connected healthcare workflows.',
    details: [
      'Bluetooth glucometer integration for real-time glucose tracking',
      'Automated health insights and alerts',
      'Remote monitoring and personalized care management',
    ],
    stack: ['Flutter', 'Firebase', 'AI/ML APIs', 'REST', 'Redux'],
    links: [
      SiteLink(
        'Play Store',
        'https://play.google.com/store/apps/details?id=tech.cura.diabetes&hl=en_IN',
      ),
    ],
  ),
  Project(
    slug: 'currynest',
    title: 'CurryNest',
    category: 'Food Ordering  /  Sole Developer',
    image: 'assets/images/mugs_side_bw_w1080.jpg',
    summary:
        'A food ordering app with restaurant search, cart, checkout and live '
        'order tracking.',
    details: [
      'Live order tracking in the app and in an Android live notification',
      'Dynamic Island and lock screen design for iPhone, in code',
      'Restaurant search, categories, cart and order history',
      'English, Hindi, Tamil and Telugu, with light and dark themes',
    ],
    stack: ['Flutter', 'BLoC', 'Firebase', 'go_router', 'Live Activities'],
    links: [
      SiteLink(
        'Play Store',
        'https://play.google.com/store/apps/details?id=com.zesty.food',
      ),
      SiteLink('GitHub', 'https://github.com/rwx-tarun/food_delivery_app'),
    ],
  ),
  Project(
    slug: 'sunseva',
    title: 'SunSeva',
    category: 'Solar CRM  /  Sole Developer',
    image: 'assets/images/sunseva_bw_w1080.jpg',
    summary:
        'A solar service CRM where customers report problems and follow them '
        'until they are fixed, while admins manage every complaint.',
    details: [
      'Ticket numbers and live status tracking for customers',
      'Admin overview with search, status updates and internal notes',
      'Call, WhatsApp or map directions to the customer in one tap',
      'English and Hindi, with on-device translation of complaints',
      'Categories, rules and banners editable without an app release',
    ],
    stack: [
      'Flutter',
      'Firebase Auth',
      'Cloud Firestore',
      'Provider',
      'ML Kit Translation',
    ],
    links: [SiteLink('GitHub', 'https://github.com/rwx-tarun/sunseva')],
  ),
  Project(
    slug: 'chatterbox',
    title: 'ChatterBox',
    category: 'Social Messaging  /  Sole Developer',
    image: 'assets/images/typewriter_overhead_bw_w1080.jpg',
    summary:
        'A full-featured, real-time messaging platform with built-in video '
        'calling.',
    details: [
      'One-to-one, group, broadcast and channel chats',
      'Email login flow designed around user data privacy',
      'Video calls powered by Jitsi Meet and WebRTC',
    ],
    stack: ['Flutter', 'Jitsi Meet', 'WebRTC', 'Firebase'],
    links: [SiteLink('GitHub', 'https://github.com/rwx-tarun/ChatterBox-repo')],
  ),
  Project(
    slug: 'app-metric',
    title: 'App Metric',
    category: 'Self Improvement  /  Contract  /  Sole Developer',
    image: 'assets/images/coffee_paperclips_pencil_angled_bw_w1080.jpg',
    summary:
        'A screen time analytics app that tracks daily usage across all '
        'installed apps.',
    details: [
      'Daily usage tracking for every installed app',
      'Interactive pie charts highlighting the five most-used apps',
    ],
    stack: ['Flutter', 'App Usage'],
    links: [
      SiteLink('GitHub', 'https://github.com/rwx-tarun/app_metric_repop'),
    ],
  ),
];

const String jobTitle = 'Senior Flutter Developer';
const String jobMeta = 'Reya AI  /  Bangalore (Remote)  /  Jul 2021 – Present';
const String jobHighlight =
    'Architected a white-label Flutter framework supporting 10+ brands, '
    'including Love.Life, cereneo Prevention and MORROW, from a single '
    'codebase, with 90%+ module reuse. Delivery time per brand went from '
    '6 weeks to under 1 week.';
const List<String> jobDetails = [
  'Build and release apps for Android, iOS and Web with shared business '
      'logic, cutting QA cycles by approximately 50% compared with separate '
      'native apps.',
  'Manage Bitrise CI/CD pipelines for fully automated Android and iOS '
      'release builds.',
  'Own the complete mobile delivery lifecycle: requirements, system design, '
      'development, QA, store release and post-launch analytics.',
  'Integrated Firebase, Stripe, Twilio, Braze and other SDKs through '
      'standardized internal wrappers, reducing integration time on new '
      'projects by approximately 60%.',
  'Implemented app security measures including jailbreak/root detection, '
      'integrity checks, secure local storage and runtime protection.',
  'Mentored junior developers, who were promoted to mid-level within 18 '
      'months.',
];

const List<(String, String)> recognition = [
  ('Ace Card Award', 'Performer of the Quarter, Reya AI, 2024'),
  ('eLitmus', '98.4 percentile in the eLitmus exam'),
];

const String degree = 'Bachelor of Technology, Computer Engineering';
const String degreeMeta = 'AKTU  /  2016 – 2020  /  CGPA 7.77 / 10';
const String languages =
    'English (professional working proficiency), Hindi (native)';

const List<SkillGroup> skillGroups = [
  SkillGroup('Languages', [
    'Dart',
    'Python',
    'C++',
    'Swift',
    'Shell Scripting',
  ]),
  SkillGroup('Mobile Development', [
    'Flutter',
    'iOS (SwiftUI)',
    'Android Fundamentals',
    'Cross-Platform',
  ]),
  SkillGroup('Architecture', [
    'Clean Architecture',
    'MVVM',
    'MVC',
    'SOLID',
    'Modular Architecture',
  ]),
  SkillGroup('State Management', [
    'BLoC / Cubit',
    'Provider',
    'GetX',
    'Stacked',
  ]),
  SkillGroup('API & Backend', [
    'REST APIs',
    'GraphQL',
    'Django REST Framework',
    'Firebase',
  ]),
  SkillGroup('Platform Features', [
    'Deep Linking',
    'Push Notifications (FCM, APNs)',
    'Live Activities (Dynamic Island)',
    'Background Services',
    'App Shortcuts',
    'QR Scanning',
    'Biometric Authentication',
  ]),
  SkillGroup('Performance & Security', [
    'Performance Optimization',
    'Memory Management',
    'Secure Coding',
    'Jailbreak / Root Detection',
    'Crash Analysis',
  ]),
  SkillGroup('Testing', ['Unit', 'Widget', 'Integration', 'Patrol', 'Mockito']),
  SkillGroup('CI/CD & DevOps', [
    'Bitrise',
    'Codemagic',
    'Shorebird OTA',
    'GitHub Actions',
  ]),
  SkillGroup('Databases & Storage', [
    'PostgreSQL',
    'Cloud Firestore',
    'Hive',
    'SharedPreferences',
  ]),
  SkillGroup('Payments', ['Stripe', 'Google Pay']),
  SkillGroup('SDKs & Monitoring', [
    'Twilio',
    'Zoom SDK',
    'Jitsi Meet',
    'WebRTC',
    'Braze',
    'Sentry',
    'Firebase Crashlytics',
  ]),
  SkillGroup('AI-Assisted Development', [
    'Claude',
    'ChatGPT',
    'Gemini',
    'Flutter MCP',
    'Prompt Engineering',
  ]),
];
