import 'package:animate_do/animate_do.dart';
import 'package:bounce/bounce.dart' as bounce;
import 'package:dream_journey/resources/app_assets.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:dream_journey/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Container(
        padding: EdgeInsets.only(left: 30.w, top: 70.h),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.backgroundImage),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: Text(
                "Explore.",
                style: AppTypography.playfairExtraBold(48)
                    .copyWith(color: AppColors.kWhiteColor),
              ),
            ),
            FadeInUp(
              delay: const Duration(milliseconds: 300),
              child:
                  Text("Travel.", style: AppTypography.playfairExtraBold(48)),
            ),
            FadeInUp(
              delay: const Duration(milliseconds: 500),
              child:
                  Text("Inspire.", style: AppTypography.playfairExtraBold(48)),
            ),
            SizedBox(height: 10.h),
            FadeInUp(
              delay: const Duration(milliseconds: 700),
              child: Text("Life is all about journey.",
                  style: AppTypography.interLight(14)),
            ),
            SizedBox(height: 2.h),
            FadeInUp(
                delay: const Duration(milliseconds: 900),
                child:
                    Text("Find yours.", style: AppTypography.interLight(14))),
          ],
        ),
      ),
      bottomSheet: FadeInUp(
        delay: const Duration(milliseconds: 1100),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              bounce.Bounce(
                onTap: () => Get.toNamed(AppRoutes.bottomNavigationBar),
                child: Container(
                  height: 55.h,
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: AppColors.kButtonColor,
                    borderRadius: BorderRadius.circular(100.r),
                    boxShadow: [
                      BoxShadow(
                        // color: Color(0xffb9c2c8),
                        color: Colors.white,
                        blurRadius: 8,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Get Started",
                          style: AppTypography.interBold(18)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                        SizedBox(width: 10.w),
                        Icon(Icons.arrow_forward,
                            color: AppColors.kWhiteColor, size: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
