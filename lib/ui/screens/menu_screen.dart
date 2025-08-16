import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/menu/menu_bloc.dart';
import '../../bloc/menu/menu_event.dart';
import '../../bloc/menu/menu_state.dart';
import '../widgets/menu_item_tile.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
          title: const Text('Menu')),
      body: BlocBuilder<MenuBloc, MenuState>(
        builder: (context, state) {
          if (state is MenuLoading) return const Center(child: CircularProgressIndicator());
          if (state is MenuError) return Center(child: Text(state.message));
          final items = (state as MenuLoaded).items;
          if (items.isEmpty) return const Center(child: Text('Add your first item'));
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MenuItemTile(
                item: items[i],
                onToggle: () => context.read<MenuBloc>().add(ToggleItemAvailability(items[i].id)),
              ),
            ),
          );
        },
      ),
    );
  }
}
