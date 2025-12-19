import 'package:bounce/bounce.dart';
import 'package:dream_journey/resources/app_assets.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:dream_journey/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(AppRoutes.bottomNavigationBar);
    });
  }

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
            Text(
              "Explore.",
              style: AppTypography.interExtraBold(48).copyWith(color: AppColors.kWhiteColor),
            ),
            Text("Travel.", style: AppTypography.interExtraBold(48)),
            Text("Inspire.", style: AppTypography.interExtraBold(48)),
            SizedBox(height: 10.h),
            Text("Life is all about journey.", style: AppTypography.interLight(14)),
            SizedBox(height: 2.h),
            Text("Find yours.", style: AppTypography.interLight(14)),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Bounce(
              child: Container(
                height: 55.h,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.kButtonColor,
                  borderRadius: BorderRadius.circular(20.r),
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
    );
  }
}
