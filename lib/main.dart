import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/portfolio_controller.dart';
import 'screens/portfolio_screen.dart';

void main() {
  Get.put(PortfolioController());
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Ali Zain Anwar | Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PortfolioScreen(),
    );
  }
}
