import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:portfolio/controllers/portfolio_controller.dart';
import 'package:portfolio/screens/portfolio_screen.dart';

void main() {
  testWidgets('projects grid renders the 6 cards', (tester) async {
    Get.put(PortfolioController());
    await tester.pumpWidget(
      const GetMaterialApp(home: PortfolioScreen()),
    );
    // No pumpAndSettle: the aurora background animates forever.
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    await tester.scrollUntilVisible(
      find.text('Bakery Business Management App'),
      600,
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('QYVERO AI Assistant'), findsOneWidget);
    expect(find.text('Bakery Business Management App'), findsOneWidget);
    expect(find.text('Hostel Mess Management System'), findsOneWidget);
    expect(find.text('Income Tax Calculator'), findsOneWidget);
    expect(find.text('Expense Tracker App'), findsOneWidget);
    expect(find.text('Personal Portfolio App'), findsOneWidget);
  });

  testWidgets('certification cards show a verified badge each',
      (tester) async {
    Get.put(PortfolioController());
    await tester.pumpWidget(
      const GetMaterialApp(home: PortfolioScreen()),
    );
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    await tester.scrollUntilVisible(
      find.text('IBM Flutter & Dart (Coursera)'),
      600,
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.byIcon(Icons.verified), findsNWidgets(5));
  });
}
