import 'package:equatable/equatable.dart';

class MenuItemModel extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final double price;
  final bool available;

  const MenuItemModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.price,
    required this.available,
  });

  MenuItemModel copyWith({bool? available}) =>
      MenuItemModel(
        id: id, name: name, imageUrl: imageUrl, category: category,
        price: price, available: available ?? this.available,
      );

  @override
  List<Object?> get props => [id, name, imageUrl, category, price, available];
}
