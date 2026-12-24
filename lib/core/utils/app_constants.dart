import 'package:flutter/material.dart';

import '../../data/models/custom_service.dart';
import '../../data/models/experience_item.dart';
import '../../data/models/project.dart';
import '../../data/models/skill_group.dart';
import 'app_assets.dart';
import 'app_strings.dart';

const _shots = 'assets/shots';
const _appStoreCdn = 'https://is1-ssl.mzstatic.com/image/thumb';

abstract class AppConstants {
  static const double appBarHeight = 76;

  /// Content frame cap. Below this the layout uses responsive gutters; only on
  /// genuinely ultra-wide screens is content centered within this width.
  static const double maxContentWidth = 1520;

  /// How many projects get the large editorial treatment; the rest are shown
  /// in the compact grid below them.
  static const int featuredProjectCount = 4;

  static const List<CustomService> services = [
    CustomService(
      service: 'Flutter',
      logo: AppAssets.flutterLogo,
      description:
          'I am a Senior mobile developer. I have experience using Dart and Flutter Framework.',
    ),
    CustomService(
      service: 'iOS',
      logo: AppAssets.swiftLogo,
      description:
          'I am a junior mobile developer specializing in iOS development using Swift and the native framework.',
    ),
  ];

  static const List<Stat> stats = [
    Stat(value: AppStrings.numOfExperience, label: 'Years\nexperience'),
    Stat(value: '13+', label: 'Apps\nshipped'),
    Stat(value: '3', label: 'Companies\nworldwide'),
  ];

  /// Technologies shown in the scrolling strip under the hero.
  static const List<String> marquee = [
    'Flutter',
    'Dart',
    'Bloc',
    'Clean Architecture',
    'Firebase',
    'REST APIs',
    'Stripe',
    'Agora',
    'Swift',
    'CI / CD',
  ];

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Mobile engineering',
      summary:
          'Cross-platform apps in Flutter, with native iOS and Android integrations where the platform calls for it.',
      icon: Icons.phone_iphone_rounded,
      skills: [
        'Flutter',
        'Dart',
        'Flutter Web',
        'Native iOS & Android integrations',
        'Swift',
        'iOS / SwiftUI',
      ],
    ),
    SkillGroup(
      title: 'State management',
      summary: 'Predictable state for complex screens and flows.',
      icon: Icons.account_tree_outlined,
      skills: ['Bloc', 'Cubit', 'GetX', 'Provider'],
    ),
    SkillGroup(
      title: 'Architecture',
      summary: 'Codebases that stay maintainable as products and teams grow.',
      icon: Icons.layers_outlined,
      skills: ['Clean Architecture', 'MVVM', 'DDD', 'SOLID'],
    ),
    SkillGroup(
      title: 'Backend & integrations',
      summary:
          'From the API to third-party SDKs — payments, real-time communication and cloud services.',
      icon: Icons.hub_outlined,
      skills: [
        'REST APIs',
        'Firebase',
        'ABP backend development',
        'Payment integrations',
        'Stripe',
        'Agora',
      ],
    ),
    SkillGroup(
      title: 'Delivery & tooling',
      summary: 'Version control, pipelines and store releases.',
      icon: Icons.rocket_launch_outlined,
      skills: [
        'CI / CD',
        'Git',
        'GitLab',
        'Azure DevOps',
        'App Store & Google Play releases',
        'Figma',
      ],
    ),
  ];

  /// Outermost layer first. Dependencies point from each layer to the next.
  static const List<ArchitectureLayer> architectureLayers = [
    ArchitectureLayer(
      name: 'Presentation',
      role: 'What the user sees',
      description:
          'Widgets stay thin and declarative. Bloc and Cubit own presentation logic and expose state the UI simply renders.',
      parts: ['Widgets', 'Bloc / Cubit', 'View models'],
    ),
    ArchitectureLayer(
      name: 'Domain',
      role: 'What the product does',
      description:
          'Business rules in plain Dart — entities, use cases and repository contracts that know nothing about Flutter, APIs or storage.',
      parts: ['Entities', 'Use cases', 'Repository contracts'],
    ),
    ArchitectureLayer(
      name: 'Data',
      role: 'Where it comes from',
      description:
          'Repositories implement the domain contracts on top of REST APIs, Firebase and native platform integrations.',
      parts: [
        'Repositories',
        'REST clients',
        'Firebase',
        'Native integrations'
      ],
    ),
  ];

  static const List<Principle> principles = [
    Principle(
      name: 'Clean Architecture',
      description: 'Layers with dependencies pointing inward to the domain.',
    ),
    Principle(
      name: 'SOLID',
      description: 'Small, single-purpose classes behind clear abstractions.',
    ),
    Principle(
      name: 'DDD',
      description: 'Code modelled on the language of the business domain.',
    ),
    Principle(
      name: 'MVVM',
      description: 'Views bound to state, with logic kept out of widgets.',
    ),
    Principle(
      name: 'Testing & debugging',
      description: 'Issues caught before release rather than in production.',
    ),
    Principle(
      name: 'Code reviews',
      description: 'Shared standards and knowledge across the team.',
    ),
  ];

  static const List<ExperienceItemData> experiences = [
    ExperienceItemData(
      company: 'Technolanes',
      role: 'Senior Flutter Developer',
      period: '2025 - present',
      location: 'Baghdad, Iraq (Remote, Part-time)',
      highlights: [
        'Worked remotely on 6+ mobile applications across different domains.',
        'Designed and developed high-performance Flutter apps with a focus on scalability and user experience.',
        'Integrated RESTful APIs and third-party services, including Stripe for secure payments.',
      ],
    ),
    ExperienceItemData(
      company: 'Nano Health Suite',
      role: 'Senior Flutter Developer',
      period: '2022 - 2025',
      location: 'Dubai, UAE',
      highlights: [
        'Designed and developed 3+ high-performance Flutter mobile applications focusing on scalability and UX.',
        'Integrated RESTful APIs and multiple third-party services including Stripe for secure digital payments.',
        'Performed comprehensive testing and debugging, reducing production issues and crashes by up to 20%.',
      ],
    ),
    ExperienceItemData(
      company: 'BigBang',
      role: 'Flutter Developer',
      period: '2019 - 2022',
      location: 'Damascus, Syria',
      highlights: [
        'Led the design and development of 3–4 Flutter mobile applications across healthcare, e-commerce, and service domains.',
        'Applied advanced state management (Bloc, Provider, GetX) to efficiently manage complex application states.',
        'Conducted regular code reviews, enforced coding standards, and mentored junior developers.',
      ],
    ),
  ];

  /// Outcomes already stated in the work history above, surfaced on their own.
  static const List<Achievement> achievements = [
    Achievement(
      headline: 'Up to 20%',
      detail:
          'fewer production issues and crashes through comprehensive testing and debugging.',
      source: 'Nano Health Suite',
    ),
    Achievement(
      headline: '6+ apps',
      detail: 'delivered remotely across different domains.',
      source: 'Technolanes',
    ),
    Achievement(
      headline: '3–4 apps led',
      detail:
          'from design through development, alongside code reviews and mentoring junior developers.',
      source: 'BigBang',
    ),
  ];

  static const String education =
      'Bachelor’s Degree in Information Technology Engineering';
  static const String educationMeta = 'Damascus, Syria · 2022';

  static const List<String> certificates = [
    'Introduction to iOS Mobile Application Development',
    'Programming Fundamentals in Swift',
    'Create the User Interface with SwiftUI',
  ];

  static const List<Project> projects = [
    Project(
      name: 'Medsooq',
      category: 'Medical marketplace',
      description:
          'Medsooq is an integrated medical marketplace that brings buyers and sellers of medical supplies together in one place. Whether you are a customer searching for the best prices and products or a merchant looking to grow sales and reach more clients, Medsooq offers a specialized platform for buying and selling with a wide variety of products and specialties through a fast, easy-to-use interface.',
      tags: ['Buyers & merchants', 'Product catalogue', 'Multi-specialty'],
      appStore: "https://apps.apple.com/us/app/medsooq/id6757357909",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.technolanes.medsooq",
      imageUrl: [
        "$_shots/medsooq1.webp",
        "$_shots/medsooq2.webp",
        "$_shots/medsooq3.webp"
      ],
    ),
    Project(
      name: 'Salama Doctor',
      category: 'Healthcare · Clinics',
      description:
          'Salama Doctor is a smart healthcare platform designed to help doctors manage their clinics and connect with patients easily and efficiently. The application simplifies appointment scheduling, patient management, and communication, allowing healthcare providers to deliver better services while saving time and reducing waiting queues.',
      tags: ['Appointment scheduling', 'Patient management', 'Communication'],
      appStore:
          "https://apps.apple.com/us/app/%D8%B3%D9%84%D8%A7%D9%85%D8%A9-%D8%AF%D9%83%D8%AA%D9%88%D8%B1/id6757869664",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.salama.doctor",
      imageUrl: [
        "$_shots/salamaD1.webp",
        "$_shots/salamaD2.webp",
        "$_shots/salamaD3.webp"
      ],
    ),
    Project(
      name: 'Salama',
      category: 'Healthcare · Patients',
      description:
          'Salama is a healthcare platform designed to help patients easily find the right doctors and book medical appointments quickly and conveniently. The app connects users with trusted healthcare providers, making it easier to access medical services without long waiting times.',
      tags: ['Doctor discovery', 'Appointment booking'],
      appStore:
          "https://apps.apple.com/us/app/%D8%B3%D9%84%D8%A7%D9%85%D8%A9/id6757387001",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.salama",
      imageUrl: [
        "$_shots/salama1.webp",
        "$_shots/salama2.webp",
        "$_shots/salama3.webp"
      ],
    ),
    Project(
      name: 'Dawaa24',
      category: 'Healthcare · Pharmacy',
      description:
          'Medical app that seamlessly connects you to an extensive range of products, essential medications, and nearby pharmacies. The app integrates Stripe for secure online payments and Agora for real-time chat, video, and voice calls, ensuring a smooth and efficient user experience.',
      tags: [
        'Stripe payments',
        'Agora chat, video & voice',
        'Nearby pharmacies'
      ],
      appStore: "https://apps.apple.com/kz/app/dawaa-24/id6503694719",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.nano.dawa&hl=en",
      imageUrl: [
        "$_shots/dawaa1.webp",
        "$_shots/dawaa2.webp",
        "$_shots/dawaa3.webp"
      ],
    ),
    Project(
      name: 'PonyGo',
      category: 'Delivery · Food & shopping',
      description:
          'PonyGo is a delivery app for ordering from restaurants, markets, stores and services in your area and following every order from confirmation to your door, with fast local delivery, live tracking and instant order-status notifications through a simple interface. Currently available in Al-Mahmoudiya and nearby areas.',
      tags: [
        'Live order tracking',
        'Order notifications',
        'Restaurants & stores'
      ],
      appStore: "https://apps.apple.com/us/app/ponygo/id6780833490",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.ponyGo",
      // Served from the App Store listing (CORS-enabled CDN).
      imageUrl: [
        "$_appStoreCdn/PurpleSource211/v4/ef/34/3a/ef343a40-720f-931a-dd72-85d68e1b77d8/11.jpg/600x1300bb.jpg",
        "$_appStoreCdn/PurpleSource211/v4/90/74/8a/90748a8f-4e34-4e64-871b-2cbcee36ad31/22.jpg/600x1300bb.jpg",
        "$_appStoreCdn/PurpleSource221/v4/ae/d7/c8/aed7c82f-31c8-ab25-fcd7-5a8596fd6f8f/33.jpg/600x1300bb.jpg",
      ],
    ),
    Project(
      name: 'Forma Gym',
      category: 'Fitness',
      description:
          'Forma Gym is a fitness companion with structured workouts and custom training plans, progress tracking and motivational reminders that help you build a stronger body and better health.',
      tags: ['Training plans', 'Progress tracking', 'Reminders'],
      appStore: "https://apps.apple.com/us/app/forma-gym/id6817441527",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.gym",
      imageUrl: [
        "$_appStoreCdn/PurpleSource211/v4/4b/d2/05/4bd205f7-a01b-b231-b328-cb017d25c595/Screenshot_iPhone_18_Pro_04-10-2026_at_9.46.07_U202fAM.png/600x1300bb.jpg",
        "$_appStoreCdn/PurpleSource221/v4/80/19/ae/8019ae0c-9fe8-4472-5aab-ae3061373afa/Screenshot_iPhone_18_Pro_04-10-2026_at_9.46.12_U202fAM.png/600x1300bb.jpg",
        "$_appStoreCdn/PurpleSource211/v4/ed/4c/40/ed4c4047-a93f-ef23-9628-6e5dedae8cad/Screenshot_iPhone_18_Pro_04-10-2026_at_9.45.30_U202fAM.png/600x1300bb.jpg",
      ],
    ),
    Project(
      name: 'Takaful Member',
      category: 'Health insurance',
      description:
          'ABNIC provides specially structured medical insurance plans to meet the needs of corporate organizations and individuals in the UAE. Plans cover the cost of medical treatment and protect individuals and their families, in compliance with the Health Authority of Abu Dhabi (HAAD) and the Dubai Health Authority (DHA), with access to the best medical facilities on the road to recovery.',
      tags: ['Insurance plans', 'HAAD & DHA compliant'],
      appStore: "https://apps.apple.com/us/app/abnic-health-vault/id1491122963",
      googlePlay:
          "https://play.google.com/store/apps/details?id=adntc.mamberapp.net",
      imageUrl: [
        "$_shots/abnic1.webp",
        "$_shots/abnic2.webp",
        "$_shots/abnic3.webp",
      ],
    ),
    Project(
      name: 'iZone Solutions',
      category: 'Ticketing system',
      description:
          'Ticketing system for iZone Company that makes service requests easy and tracks ticket progress from creation to completion, with real-time notifications.',
      tags: ['Ticket tracking', 'Real-time notifications'],
      appStore:
          "https://play.google.com/store/apps/details?id=com.izone.ticketing_system_izon",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.izone.ticketing_system_izon",
      imageUrl: [
        "$_shots/izon1.webp",
        "$_shots/izon2.webp",
        "$_shots/izon3.webp",
      ],
    ),
    Project(
      name: 'DentAll',
      category: 'Dental marketplace',
      description:
          'Dentall is Iraq’s first app for buying dental supplies and equipment from trusted brands, with features for ads, jobs, and courses—all in one easy platform.',
      tags: ['Supplies & equipment', 'Ads, jobs & courses'],
      appStore: "https://apps.apple.com/us/app/dentall/id6751957204",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.technolanes.pureDent",
      imageUrl: [
        "$_shots/dental1.webp",
        "$_shots/dental2.webp",
        "$_shots/dental3.webp",
      ],
    ),
    Project(
      name: 'المحطة لخطوط النقل',
      category: 'Student transport',
      description:
          'Al-Mahatta is an Iraqi student transport app offering safe, reliable rides with trip schedules and live tracking.',
      tags: ['Trip schedules', 'Live tracking'],
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.the_station",
      appStore:
          "https://apps.apple.com/us/app/%D8%A7%D9%84%D9%85%D8%AD%D8%B7%D8%A9-%D9%84%D8%AE%D8%B7%D9%88%D8%B7-%D8%A7%D9%84%D9%86%D9%82%D9%84/id6756845638",
      imageUrl: [
        "$_shots/mahta1.webp",
        "$_shots/mahta2.webp",
        "$_shots/mahta3.webp",
      ],
    ),
    Project(
      name: 'Quick Order',
      category: 'Pharmacy operations',
      appStore: "https://apps.apple.com/us/app/quick-order-app/id6444898814",
      description:
          'Quick Order is a mobile application that streamlines pharmaceutical inventory management and purchasing for pharmacies.',
      tags: ['Inventory management', 'Purchasing'],
      googlePlay:
          "https://play.google.com/store/apps/details?id=pharma.link.app",
      imageUrl: [
        "$_shots/quickIOrder1.webp",
        "$_shots/quickIOrder2.webp",
        "$_shots/quickIOrder3.webp",
      ],
    ),
  ];
}
