import '../models/menu_item_model.dart';
import '../providers/mock_data_provider.dart';

class MenuRepository {
  Future<List<MenuItemModel>> getMenu() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<MenuItemModel>.from(MockDataProvider.menu);
  }

  Future<List<MenuItemModel>> toggleAvailability(String id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final idx = MockDataProvider.menu.indexWhere((m) => m.id == id);
    if (idx != -1) {
      final current = MockDataProvider.menu[idx];
      MockDataProvider.menu[idx] = current.copyWith(available: !current.available);
    }
    return List<MenuItemModel>.from(MockDataProvider.menu);
  }
}
