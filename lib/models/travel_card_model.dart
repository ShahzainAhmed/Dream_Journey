import 'package:dream_journey/resources/app_assets.dart';

class TravelCardModel {
  final String video;
  final String title;
  final String distance;
  final double rating;
  final String description;
  final String price;

  TravelCardModel({
    required this.video,
    required this.title,
    required this.distance,
    required this.rating,
    required this.description,
    required this.price,
  });
}

List<TravelCardModel> cards = [
  TravelCardModel(
    video: AppAssets.travel1,
    title: 'Italian town',
    distance: '8.9 km nearby',
    rating: 4.5,
    description:
        'Experience the charm of the Italian town with its rich history, stunning architecture, and vibrant culture. Explore ancient ruins, indulge in authentic cuisine, and immerse yourself in the lively atmosphere that defines this beautiful destination.',
    price: '120',
  ),
  TravelCardModel(
    video: AppAssets.travel2,
    title: 'Shanghai',
    distance: '12 km nearby',
    rating: 4.7,
    description:
        'Discover the dynamic city of Shanghai, where modern skyscrapers meet traditional culture. Stroll along the Bund, visit historic temples, and savor world-class dining in this bustling metropolis that never sleeps.',
    price: '160',
  ),
  TravelCardModel(
    video: AppAssets.travel3,
    title: 'Dubai',
    distance: '5.2 km nearby',
    rating: 4.6,
    description:
        'Explore the luxurious city of Dubai, known for its futuristic architecture, lavish shopping malls, and vibrant nightlife. Experience desert safaris, relax on pristine beaches, and marvel at iconic landmarks like the Burj Khalifa in this dazzling destination.',
    price: '240',
  ),
];
