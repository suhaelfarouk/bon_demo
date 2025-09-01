import 'package:flutter_test/flutter_test.dart';
import 'package:bon_demo/models/bill_model.dart';
import 'package:bon_demo/services/bill_service.dart';
import 'package:flutter/material.dart';

void main() {
  group('BillService Tests', () {
    test('should return mock bills', () {
      final bills = BillService.getMockBills();
      expect(bills.isNotEmpty, true);
      expect(bills.length, greaterThan(0));
    });

    test('should calculate total amount due correctly', () {
      final total = BillService.getTotalAmountDue();
      expect(total, greaterThan(0));
    });

    test('should filter bills by due days', () {
      final bills = BillService.getBillsByDueDays(5);
      expect(bills.isNotEmpty, true);
    });
  });

  group('BillModel Tests', () {
    test('should create bill model with correct properties', () {
      final bill = BillModel(
        bankName: 'Test Bank',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 1234',
        dueIn: '5 days',
        amount: 100.0,
        logoUrl: 'https://test.com/logo.png',
        backgroundBankColor: Colors.blue,
      );

      expect(bill.bankName, 'Test Bank');
      expect(bill.amount, 100.0);
      expect(bill.dueIn, '5 days');
    });
  });
}
