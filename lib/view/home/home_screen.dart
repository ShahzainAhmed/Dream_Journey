import 'package:animate_do/animate_do.dart';
import 'package:dream_journey/models/travel_card_model.dart';
import 'package:dream_journey/resources/app_colors.dart';
import 'package:dream_journey/resources/app_typography.dart';
import 'package:dream_journey/view/home/widgets/swipe_video_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:video_player/video_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<VideoPlayerController> controllers;

  @override
  void initState() {
    super.initState();

    controllers = cards.map((card) {
      final controller = VideoPlayerController.asset(card.video)
        ..setLooping(true)
        ..setVolume(0)
        ..initialize().then((_) => setState(() {})) // loads video in memory
        ..play();
      return controller;
    }).toList();
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60.h),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                "Welcome to",
                style: AppTypography.interMedium(14)
                    .copyWith(color: AppColors.kGreyColor),
              ),
            ),
            SizedBox(height: 4.h),
            FadeInUp(
              delay: const Duration(milliseconds: 300),
              child:
                  Text("Dream Journey", style: AppTypography.playfairBold(28)),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 450.h,
              width: 250.w,
              child: BounceInRight(
                delay: const Duration(milliseconds: 600),
                child: CardSwiper(
                  cardsCount: 3,
                  numberOfCardsDisplayed: 3,
                  backCardOffset: Offset(45.w, 0.h),
                  padding: EdgeInsets.zero,
                  cardBuilder: (
                    context,
                    index,
                    percentThresholdX,
                    percentThresholdY,
                  ) {
                    return SwipeVideoCard(
                      controller: controllers[index],
                      card: cards[index],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
