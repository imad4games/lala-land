import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lala_land/screens/welcome_screen.dart';

void main() {
  testWidgets('تطبيق لالا لاند يعمل بشكل صحيح', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WelcomeScreen(),
      ),
    );
    expect(find.text('لالا لاند'), findsOneWidget);
  });
}