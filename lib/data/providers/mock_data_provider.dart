import '../models/menu_item_model.dart';
import '../models/order_model.dart';

class MockDataProvider {
  static final List<MenuItemModel> menu = [
    const MenuItemModel(
      id: 'm1',
      name: 'Margherita Pizza',
      imageUrl: 'https://images.unsplash.com/photo-1604382354936-07c5f2828c56',
      category: 'Pizza',
      price: 199.0,
      available: true,
    ),
    const MenuItemModel(
      id: 'm2',
      name: 'Paneer Tikka',
      imageUrl: 'https://images.unsplash.com/photo-1595854341625-f33ee10dbf94',
      category: 'Starters',
      price: 159.0,
      available: true,
    ),
    const MenuItemModel(
      id: 'm3',
      name: 'Veg Biryani',
      imageUrl: 'https://images.unsplash.com/photo-1604908554007-65c9d2f7a89b',
      category: 'Biryani',
      price: 229.0,
      available: false,
    ),
  ];

  static List<OrderModel> orders = [
    OrderModel(
      id: 'o1',
      customerName: 'Ananya',
      address: 'Indiranagar, BLR',
      createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
      status: OrderStatus.newOrder,
      lines: [OrderLine(menu[0], 1), OrderLine(menu[1], 2)],
    ),
    OrderModel(
      id: 'o2',
      customerName: 'Rahul',
      address: 'Hebbal, BLR',
      createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
      status: OrderStatus.preparing,
      lines: [OrderLine(menu[2], 1)],
    ),
    OrderModel(
      id: 'o3',
      customerName: 'Nikita',
      address: 'Kormangla, BLR',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
      status: OrderStatus.ready,
      lines: [OrderLine(menu[0], 2)],
    ),
  ];
}
