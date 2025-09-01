import 'package:bon_demo/components/components.dart';
import 'package:bon_demo/constants/app_constants.dart';
import 'package:bon_demo/models/bill_model.dart';
import 'package:bon_demo/services/bill_service.dart';
import 'package:flutter/material.dart';

class BillsView extends StatelessWidget {
  const BillsView({super.key});

  @override
  Widget build(BuildContext context) {
    List<BillModel> bills = BillService.getMockBills();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomBackButton(),
            SizedBox(
              height: 400,
              child: ListView.builder(
                itemExtent: 300,
                scrollDirection: Axis.horizontal,
                itemCount: bills.length,
                padding: EdgeInsets.symmetric(
                  horizontal:
                      AppConstants.spacingXLarge + AppConstants.spacingLarge,
                  vertical: AppConstants.spacingLarge,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    margin: EdgeInsets.only(right: AppConstants.spacingLarge),
                    child: BillCard(
                      bill: bills[index],
                      onPayPressed: () {
                        _handlePayment(context, bills[index]);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handlePayment(BuildContext context, BillModel bill) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Payment for ${bill.bankName} of \$${bill.amount.toStringAsFixed(2)} initiated',
        ),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Handle undo action
          },
        ),
      ),
    );
  }
}
