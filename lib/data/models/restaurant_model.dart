import 'package:equatable/equatable.dart';

class RestaurantModel extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final String cuisine;
  final String address;
  final double rating;
  final int deliveryTimeMins;

  const RestaurantModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.cuisine,
    required this.address,
    required this.rating,
    required this.deliveryTimeMins,
  });

  @override
  List<Object?> get props => [id, name, imageUrl, cuisine, address, rating, deliveryTimeMins];
}
