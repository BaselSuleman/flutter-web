import '../../data/models/custom_service.dart';
import '../../data/models/project.dart';
import 'app_assets.dart';

abstract class AppConstants {
  static const double appBarHeight = 80;
  static const List<CustomService> services = [
    CustomService(
      service: 'Flutter',
      logo: AppAssets.flutterLogo,
      description:
          'I am a Senior mobile developer. I have experience using Dart and Flutter Framework.',
    ),
    CustomService(
      service: 'IOS',
      logo: AppAssets.swiftLogo,
      description:
          'I am a junior mobile developer specializing in iOS development using Swift and the native framework.',
    ),
  ];
  static const List<Project> projects = [
    Project(
      name: 'Salama Doctor',
      description:
          'Salama Doctor is a smart healthcare platform designed to help doctors manage their clinics and connect with patients easily and efficiently. The application simplifies appointment scheduling, patient management, and communication, allowing healthcare providers to deliver better services while saving time and reducing waiting queues.',
      appStore:
          "https://apps.apple.com/us/app/%D8%B3%D9%84%D8%A7%D9%85%D8%A9-%D8%AF%D9%83%D8%AA%D9%88%D8%B1/id6757869664",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.salama.doctor",
      imageUrl: [
        "assets/apps/salamaD1.png",
        "assets/apps/salamaD2.png",
        "assets/apps/salamaD3.png"
      ],
    ),
    Project(
      name: 'Salama',
      description:
          'Salama is a healthcare platform designed to help patients easily find the right doctors and book medical appointments quickly and conveniently. The app connects users with trusted healthcare providers, making it easier to access medical services without long waiting times.',
      appStore:
          "https://apps.apple.com/us/app/%D8%B3%D9%84%D8%A7%D9%85%D8%A9/id6757387001",
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.salama",
      imageUrl: [
        "assets/apps/salama1.png",
        "assets/apps/salama2.png",
        "assets/apps/salama3.png"
      ],
    ),
    Project(
      name: 'Dawaa24',
      description:
          'Medical app that seamlessly connects you to an extensive range of products, essential medications, and nearbypharmacies. Easily pay online The app integrates Stripe for secure payments and Agora for real-time chat, video, andvoice call functionalities, ensuring a smooth and ecient user experience.',
      appStore: "https://apps.apple.com/kz/app/dawaa-24/id6503694719",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.nano.dawa&hl=en",
      imageUrl: [
        "assets/apps/dawaa1.png",
        "assets/apps/dawaa2.png",
        "assets/apps/dawaa3.png"
      ],
    ),
    Project(
      name: 'Takaful Member ',
      description:
          'ABNIC provides specially structured medical insurance plans to meet the specific needs of corporate organizations and individuals in the UAE. Our plans are specifically designed to increase the cost of medical treatment and to protect individuals and their families against Abu Dhabi (HAAD) and the Health Authority of Dubai Health Authority (DHA). We are committed to providing you access to the best medical facilities and help you get back on the road to recovery.',
      appStore: "https://apps.apple.com/us/app/abnic-health-vault/id1491122963",
      googlePlay:
          "https://play.google.com/store/apps/details?id=adntc.mamberapp.net",
      imageUrl: [
        "assets/apps/abnic1.webp",
        "assets/apps/abnic2.webp",
        "assets/apps/abnic3.webp",
      ],
    ),
    Project(
      name: 'iZone Solutions',
      description:
          'Ticketing System for iZone Company to make service request easiest and track ticket progress from creation to completion with Real-time notifications.',
      appStore:
          "https://play.google.com/store/apps/details?id=com.izone.ticketing_system_izon",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.izone.ticketing_system_izon",
      imageUrl: [
        "assets/apps/izon1.webp",
        "assets/apps/izon2.webp",
        "assets/apps/izon3.webp",
      ],
    ),
    Project(
      name: 'DentAll',
      description:
          'Dentall is Iraq’s first app for buying dental supplies and equipment from trusted brands, with features for ads, jobs, and courses—all in one easy platform.',
      appStore: "https://apps.apple.com/us/app/dentall/id6751957204",
      googlePlay:
          "https://play.google.com/store/apps/details?id=com.technolanes.pureDent",
      imageUrl: [
        "assets/apps/dental1.png",
        "assets/apps/dental2.png",
        "assets/apps/dental3.png",
      ],
    ),
    Project(
      name: 'المحطة لخطوط النقل',
      description:
          'Al-Mahatta is an Iraqi app for organizing student transport with safe, reliable trips, schedules, and tracking ,is a student transport app offering safe rides, schedules, and live tracking.',
      googlePlay:
          "https://play.google.com/store/apps/details?id=app.technolanes.the_station",
      appStore: "https://apps.apple.com/us/app/%D8%A7%D9%84%D9%85%D8%AD%D8%B7%D8%A9-%D9%84%D8%AE%D8%B7%D9%88%D8%B7-%D8%A7%D9%84%D9%86%D9%82%D9%84/id6756845638",
      imageUrl: [
        "assets/apps/mahta1.png",
        "assets/apps/mahta2.png",
        "assets/apps/mahta3.png",
      ],
    ),
    Project(
      name: 'Quick Order',
      appStore: "https://apps.apple.com/us/app/quick-order-app/id6444898814",
      description:
          'Quick Order is a revolutionary mobile application designed to streamline the process of managing pharmaceutical inventory and purchasing for pharmacies',
      googlePlay:
          "https://play.google.com/store/apps/details?id=pharma.link.app",
      imageUrl: [
        "assets/apps/quickIOrder1.webp",
        "assets/apps/quickIOrder2.webp",
        "assets/apps/quickIOrder3.webp",
      ],
    ),
  ];
}
