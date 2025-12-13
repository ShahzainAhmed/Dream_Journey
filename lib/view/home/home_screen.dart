import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40.h),
            Text(
              "Dream Journey",
              style: AppTypography.playfairBold(24),
            ),
            SizedBox(height: 4.h),
            Text(
              "Open your Global Dream Journey",
              style: AppTypography.interMedium(14)
                  .copyWith(color: AppColors.kGreyColor),
            ),
          ],
        ),
      ),
    );
  }
}
