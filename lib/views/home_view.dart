import 'package:bon_demo/components/components.dart';
import 'package:bon_demo/constants/app_constants.dart';
import 'package:bon_demo/styles/color_styles.dart';
import 'package:bon_demo/views/bills_view.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: RewardCard(amount: 10, showAnimation: true)),
          SizedBox(height: AppConstants.spacingSmall),
          CustomButton(
            width: AppConstants.defaultButtonWidth,
            height: AppConstants.defaultButtonHeight,
            backgroundColor: AppColors.baseColorsPopBlack500,
            textColor: AppColors.baseColorsPopWhite500,
            text: 'choose brand   →',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BillsView()),
              );
            },
          ),
        ],
      ),
    );
  }
}
