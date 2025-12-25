// ignore_for_file: deprecated_member_use

import 'package:dream_journey/models/travel_card_model.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:dream_journey/resources/app_typography.dart';

class SwipeVideoCard extends StatelessWidget {
  final TravelCardModel card;
  final VideoPlayerController controller;

  const SwipeVideoCard({
    super.key,
    required this.card,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          AppRoutes.detailScreen,
          arguments: {
            'controller': controller,
            'card': card,
          },
        );
      },
      child: Hero(
        tag: card.title,
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.kBlackColor.withOpacity(0.25),
                  offset: const Offset(0, 4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  controller.value.isInitialized
                      ? FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: controller.value.size.width,
                            height: controller.value.size.height,
                            child: VideoPlayer(controller),
                          ),
                        )
                      : const ColoredBox(color: AppColors.kBlackColor),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.kTransparentColor,
                          AppColors.kBlackColor.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 16, color: AppColors.kWhiteColor),
                            SizedBox(width: 4.w),
                            Text(
                              card.distance,
                              style: AppTypography.interMedium(12)
                                  .copyWith(color: AppColors.kWhiteColor),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          card.title,
                          style: AppTypography.playfairBold(30)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                        SizedBox(height: 10.h),
                        Row(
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
