import 'package:flutter/material.dart';

class BillModel {
  final String bankName;
  final String cardType;
  final String accountNumber;
  final String dueIn;
  final double amount;
  final String logoUrl;
  final Color backgroundBankColor;

  BillModel({
    required this.bankName,
    required this.cardType,
    required this.accountNumber,
    required this.dueIn,
    required this.amount,
    required this.logoUrl,
    required this.backgroundBankColor,
  });
}
