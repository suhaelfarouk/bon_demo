import 'package:flutter/material.dart';
import '../models/bill_model.dart';

class BillService {
  static List<BillModel> getMockBills() {
    return [
      BillModel(
        bankName: 'HDFC BANK',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 1234',
        dueIn: '5 days',
        amount: 250.75,
        logoUrl: 'https://logo.clearbit.com/hdfc.com',
        backgroundBankColor: Colors.redAccent,
      ),
      BillModel(
        bankName: 'CHASE BANK',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 5678',
        dueIn: '10 days',
        amount: 120.00,
        logoUrl: 'https://logo.clearbit.com/chase.com',
        backgroundBankColor: Colors.blue,
      ),
      BillModel(
        bankName: 'WELLS FARGO',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 9012',
        dueIn: '3 days',
        amount: 89.99,
        logoUrl: 'https://logo.clearbit.com/wellsfargo.com',
        backgroundBankColor: Colors.deepOrange,
      ),
      BillModel(
        bankName: 'BANK OF AMERICA',
        cardType: 'Credit Card',
        accountNumber: 'XXXX 3456',
        dueIn: '7 days',
        amount: 340.25,
        logoUrl: 'https://logo.clearbit.com/bankofamerica.com',
        backgroundBankColor: Colors.green,
      ),
    ];
  }

  static List<BillModel> getBillsByDueDays(int maxDays) {
    return getMockBills().where((bill) {
      final days = int.parse(bill.dueIn.split(' ')[0]);
      return days <= maxDays;
    }).toList();
  }

  static double getTotalAmountDue() {
    return getMockBills().fold(0.0, (sum, bill) => sum + bill.amount);
  }
}
