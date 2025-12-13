import 'package:dream_journey/models/travel_card_model.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:dream_journey/resources/app_typography.dart';

class TravelVideoCard extends StatelessWidget {
  final TravelCardModel card;
  final VideoPlayerController controller;

  const TravelVideoCard({
    super.key,
    required this.card,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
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
                : const ColoredBox(color: Colors.black),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.6),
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
                      const Icon(Icons.location_on,
                          size: 14, color: Colors.white),
                      SizedBox(width: 4.w),
                      Text(
                        card.distance,
                        style: AppTypography.interMedium(12)
                            .copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    card.title,
                    style: AppTypography.playfairBold(30)
                        .copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 18,
                        color: AppColors.kWhiteColor,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        card.rating.toString(),
                        style: AppTypography.interMedium(14)
                            .copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
