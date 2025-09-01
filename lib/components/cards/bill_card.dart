import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../constants/asset_constants.dart';
import '../../models/bill_model.dart';
import '../../styles/color_styles.dart';
import '../buttons/custom_button.dart';

class BillCard extends StatelessWidget {
  const BillCard({
    super.key,
    required this.bill,
    required this.onPayPressed,
    this.width = AppConstants.billCardWidth,
  });

  final BillModel bill;
  final VoidCallback onPayPressed;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      color: bill.backgroundBankColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardHeader(),
          const Spacer(),
          _buildDueTag(),
          SizedBox(height: AppConstants.spacingSmall),
          _buildAmountDisplay(),
          SizedBox(height: AppConstants.spacingXLarge),
          CustomButton(
            width: width,
            height: AppConstants.defaultButtonHeight,
            backgroundColor: AppColors.baseColorsPopWhite500,
            textColor: AppColors.baseColorsPopBlack500,
            text: 'pay now   →',
            onPressed: onPayPressed,
          ),
        ],
      ),
    );
  }

  Widget _buildCardHeader() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              bill.bankName,
              style: const TextStyle(
                fontSize: 19,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: [
                Image.asset(AssetConstants.visaLogo, scale: 3.5),
                SizedBox(width: AppConstants.spacingSmall),
                Text(
                  bill.accountNumber,
                  style: TextStyle(color: Colors.grey[100]),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        Image.network(
          bill.logoUrl,
          width: 50,
          height: 50,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.account_balance, color: Colors.white);
          },
        ),
      ],
    );
  }

  Widget _buildDueTag() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppConstants.spacingMedium,
        vertical: AppConstants.spacingSmall / 2,
      ),
      color: Colors.orange,
      child: Text(
        'DUE IN ${bill.dueIn.toUpperCase()}',
        style: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          letterSpacing: 2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildAmountDisplay() {
    return Text(
      '\$${bill.amount.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 30,
        color: Colors.white,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}
