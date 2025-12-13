import 'package:dream_journey/resources/app_assets.dart';

class TravelCardModel {
  final String video;
  final String title;
  final String distance;
  final double rating;

  TravelCardModel({
    required this.video,
    required this.title,
    required this.distance,
    required this.rating,
  });
}

List<TravelCardModel> cards = [
  TravelCardModel(
    video: AppAssets.travel1,
    title: 'Italian town',
    distance: '8.9 km nearby',
    rating: 4.5,
  ),
  TravelCardModel(
    video: AppAssets.travel2,
    title: 'Shanghai',
    distance: '12 km nearby',
    rating: 4.7,
  ),
  TravelCardModel(
    video: AppAssets.travel1,
    title: 'Greek coast',
    distance: '5.2 km nearby',
    rating: 4.6,
  ),
];
