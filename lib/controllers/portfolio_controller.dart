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

  // Skills
  final List<String> skills = [
    'Flutter',
    'Dart',
    'Firebase',
    'Cloud Firestore',
    'SQLite',
    'REST API',
    'JWT Auth',
    'Java',
    'Python',
    'C++',
    'HTML / CSS / JS',
    'Git / GitHub',
  ];

  // Projects
  final List<Project> projects = const [
    Project(
      title: 'Bakery Business Management App',
      description:
          'Built for a UK-based client: recipes and inventory, staff roles, '
          'and PDF invoices. Offline-first, works on Android, iOS and Web.',
      techs: ['Flutter', 'Firebase', 'Firestore', 'SQLite'],
      type: 'Client',
    ),
    Project(
      title: 'Hostel Mess Management System',
      description:
          'Final Year Project: role-based mess management for Admin, '
          'Manager and Staff, with Firebase backend.',
      techs: ['Flutter', 'Firebase'],
      type: 'University',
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
