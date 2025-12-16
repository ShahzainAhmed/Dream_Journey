// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:dream_journey/view/detail/widgets/bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:dream_journey/models/travel_card_model.dart';

class DetailScreen extends StatelessWidget {
  final VideoPlayerController controller;
  final TravelCardModel card;

  const DetailScreen({
    super.key,
    required this.controller,
    required this.card,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.kWhiteColor,
            )),
      ),
      body: Stack(
        children: [
          Hero(
            tag: card.title,
            child: controller.value.isInitialized
                ? SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    ),
                  )
                : const ColoredBox(color: AppColors.kBlackColor),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.kTransparentColor,
                  AppColors.kBlackColor.withOpacity(0.8),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              height: Get.height * 0.45,
              width: Get.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.kWhiteColor,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          card.distance,
                          style: AppTypography.interMedium(12)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  FadeInUp(
                    delay: const Duration(milliseconds: 250),
                    child: Text(
                      card.title,
                      style: AppTypography.playfairBold(30)
                          .copyWith(color: AppColors.kWhiteColor),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: Row(
                      children: [
                        ...List.generate(5, (index) {
                          return Icon(
                            index < card.rating.floor()
                                ? Icons.star
                                : Icons.star_border,
                            size: 18,
                            color: AppColors.kWhiteColor,
                          );
                        }),
                        SizedBox(width: 4.w),
                        Text(
                          card.rating.toString(),
                          style: AppTypography.interMedium(14)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  FadeInUp(
                    delay: const Duration(milliseconds: 550),
                    child: Text(
                      card.description,
                      style: AppTypography.interLight(13).copyWith(
                          color: AppColors.kWhiteColor, wordSpacing: 4),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: BottomSheetWidget(
        price: int.parse(card.price),
        travelCardModel: card,
      ),
    );
  }
}
