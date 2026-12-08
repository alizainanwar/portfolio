import 'package:get/get.dart';

import '../models/project.dart';

/// Holds all portfolio data in one place.
class PortfolioController extends GetxController {
  // Profile
  final String name = 'Ali Zain Anwar';
  final String headline =
      'Flutter Developer | Building Clean, Scalable Mobile Apps for Android & iOS';
  final String location = 'Lahore, Punjab, Pakistan';
  final String email = 'zain715741@gmail.com';
  final String phone = '03451314782';
  final String github = 'https://github.com/alizainanwar';
  final String linkedin =
      'https://www.linkedin.com/in/ali-zain-anwar-a47666346';

  final String about =
      'Flutter developer with 1+ year of experience building clean, '
      'scalable cross-platform apps. Freelance Flutter Developer since '
      'January 2025, working remotely for clients in the UK and Pakistan. '
      'Also experienced in taxation freelance work (50+ clients) and led '
      'the Character Building Society at the University of Gujrat, rising '
      'from General Member to President.';

  // Skills, grouped for the Tech Stack section.
  final List<(String, List<String>)> skillGroups = [
    ('Flutter & Dart', ['Flutter', 'Dart']),
    (
      'Backend & Data',
      ['Firebase', 'Cloud Firestore', 'SQLite', 'REST API', 'JWT Auth'],
    ),
    (
      'Languages & Tools',
      ['Java', 'Python', 'C++', 'HTML / CSS / JS', 'Git / GitHub'],
    ),
  ];

  // Projects
  final List<Project> projects = const [
    Project(
      title: 'QYVERO AI Assistant',
      description:
          'AI chat assistant with Firebase Auth login, per-account chat '
          'sync, and multiple AI models (Gemini + Groq) with automatic '
          'fallback when one hits its limit. Image and PDF uploads, '
          'markdown replies, guest mode, dark/light themes.',
      techs: ['Flutter', 'Firebase', 'Gemini', 'Groq'],
      type: 'Personal',
      link: 'https://github.com/alizainanwar/flutter-ai-chat-assistant',
      liveLink: 'https://aiassistant-58273.web.app',
    ),
    Project(
      title: 'Bakery Business Management App',
      description:
          'Built for a UK-based client: recipes and inventory, staff roles, '
          'and PDF invoices. Offline-first, works on Android, iOS and Web.',
      techs: ['Flutter', 'Firebase', 'Firestore', 'SQLite'],
      type: 'Client',
      link: 'https://github.com/alizainanwar/bakery',
    ),
    Project(
      title: 'Hostel Mess Management System',
      description:
          'Final Year Project: role-based mess management for Admin, '
          'Manager and Staff, with Firebase backend.',
      techs: ['Flutter', 'Firebase'],
      type: 'University',
      link: 'https://github.com/alizainanwar/mess_management_system',
    ),
    Project(
      title: 'Income Tax Calculator',
      description:
          'Flutter app to calculate income tax quickly and clearly.',
      techs: ['Flutter', 'Dart'],
      type: 'Personal',
    ),
    Project(
      title: 'Expense Tracker App',
      description:
          'Track daily expenses with categories and a monthly summary. '
          'GetX state management and local storage.',
      techs: ['Flutter', 'GetX', 'GetStorage'],
      type: 'Personal',
      link: 'https://github.com/alizainanwar/flutter-expense-tracker',
    ),
    Project(
      title: 'Personal Portfolio App',
      description:
          'This portfolio itself: a single-page Flutter app with GetX, '
          'Stateless screens and custom widgets, live on Firebase Hosting.',
      techs: ['Flutter', 'GetX', 'Firebase Hosting'],
      type: 'Personal',
      link: 'https://portfolio-667c2.web.app',
    ),
  ];

  // Project filter
  final List<String> filters = ['All', 'Client', 'University', 'Personal'];
  final RxString filter = 'All'.obs;

  List<Project> get filteredProjects {
    if (filter.value == 'All') return projects;
    return projects.where((p) => p.type == filter.value).toList();
  }

  // Experience & education
  final String experienceRole = 'Freelance Flutter Developer';
  final String experienceOrg = 'Self-Employed';
  final String experiencePeriod = 'Jan 2025 - Present';
  final String experiencePlace = 'Lahore / Remote';

  final String education =
      'BS Software Engineering, University of Gujrat (CGPA 3.09)';

  final List<String> certifications = [
    'Flutter Mobile App Development (Creattorz)',
    'IBM Flutter & Dart (Coursera)',
    'Python for Everybody',
    'DevOps Culture and Mindset',
    'IBM DevOps',
  ];
}
