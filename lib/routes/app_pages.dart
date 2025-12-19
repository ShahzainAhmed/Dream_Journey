import 'package:dream_journey/routes/app_routes.dart';
import 'package:dream_journey/view/detail/detail_screen.dart';
import 'package:dream_journey/view/home/home_screen.dart';
import 'package:dream_journey/view/home/widgets/navigation_bar.dart';
import 'package:dream_journey/view/onboarding/onboarding_screen.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._(); // private
  static var getPages = [
    GetPage(
        name: AppRoutes.onboardingScreen, page: () => const OnboardingScreen()),
    GetPage(
        name: AppRoutes.bottomNavigationBar, page: () => const NavigationBar()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(
      name: AppRoutes.detailScreen,
      page: () {
        final args = Get.arguments as Map;
        return DetailScreen(
          controller: args['controller'],
          card: args['card'],
        );
      },
    ),
  ];
}
