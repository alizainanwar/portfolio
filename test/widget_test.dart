// Smoke test: the portfolio app builds and shows the owner's name.
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:portfolio/controllers/portfolio_controller.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('portfolio app renders', (WidgetTester tester) async {
    Get.put(PortfolioController());
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('ALI ZAIN ANWAR'), findsOneWidget);
  });
}
