// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:bounce/bounce.dart' as bounce;
import 'package:dream_journey/models/travel_card_model.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BookingActionBar extends StatelessWidget {
  final TravelCardModel travelCardModel;
  final int price;
  const BookingActionBar(
      {super.key, required this.price, required this.travelCardModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: SizedBox(
        height: Get.height * 0.1,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FadeInUp(
              delay: const Duration(milliseconds: 650),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("from",
                      style: AppTypography.interLight(14)
                          .copyWith(color: AppColors.kWhiteColor)),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '\$ $price',
                          style: AppTypography.interBold(20)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                        TextSpan(
                          text: ' / day',
                          style: AppTypography.interLight(14)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            bounce.Bounce(
              child: FadeInUp(
                delay: const Duration(milliseconds: 1000),
                child: Container(
                  height: 46.h,
                  width: Get.width * 0.5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: AppColors.kWhiteColor.withOpacity(0.5),
                  ),
                  child: Center(
                    child: Text(
                      "Book Now",
                      style: AppTypography.interBold(16)
                          .copyWith(color: AppColors.kBlackColor),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
