import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_app/main.dart';

void main() {
  testWidgets('App loads and HomeScreen renders', (WidgetTester tester) async {
    // Load the real portfolio app
    await tester.pumpWidget(const PortfolioApp());

    // Check if any text from your home screen appears
    expect(find.byType(Scaffold), findsOneWidget);

    // You can also test for your portfolio name
    expect(find.text('Swati Panchal'), findsWidgets);
  });
}
