import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bon_demo/components/components.dart';
import 'package:bon_demo/models/bill_model.dart';

void main() {
  group('Widget Tests', () {
    testWidgets('CustomButton should display text and respond to tap', (
      WidgetTester tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Test Button',
              onPressed: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Test Button'), findsOneWidget);

      await tester.tap(find.byType(CustomButton));
      await tester.pump();

      expect(tapped, true);
    });

    testWidgets('RewardCard should display amount and title', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RewardCard(
              amount: 50,
              title: 'Test Reward',
              subtitle: 'Test subtitle',
              showAnimation: false,
            ),
          ),
        ),
      );

      expect(find.text('Test Reward'), findsOneWidget);
      expect(find.text('Test subtitle'), findsOneWidget);
      expect(find.text('50'), findsOneWidget);
    });

    testWidgets('BillCard should display bill information', (
      WidgetTester tester,
    ) async {
      final testBill = BillModel(
        bankName: 'Test Bank',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 1234',
        dueIn: '5 days',
        amount: 250.75,
        logoUrl: 'https://test.com/logo.png',
        backgroundBankColor: Colors.blue,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BillCard(bill: testBill, onPayPressed: () {}),
          ),
        ),
      );

      expect(find.text('Test Bank'), findsOneWidget);
      expect(find.text('XXXX 1234'), findsOneWidget);
      expect(find.text('\$250.75'), findsOneWidget);
      expect(find.text('DUE IN 5 DAYS'), findsOneWidget);
    });

    testWidgets('CustomText should display text with correct style', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomText(
              text: 'Test Text',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

      expect(find.text('Test Text'), findsOneWidget);

      final textWidget = tester.widget<Text>(find.text('Test Text'));
      expect(textWidget.style?.fontSize, 20);
      expect(textWidget.style?.fontWeight, FontWeight.bold);
    });
  });
}
