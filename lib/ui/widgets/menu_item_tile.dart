import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/models/menu_item_model.dart';

class MenuItemTile extends StatelessWidget {
  final MenuItemModel item;
  final VoidCallback onToggle;
  const MenuItemTile({super.key, required this.item, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: item.imageUrl,
            width: 56, height: 56, fit: BoxFit.cover,
          ),
        ),
        title: Text(item.name),
        subtitle: Text('${item.category} • ₹${item.price.toStringAsFixed(0)}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: item.available ? cs.primaryContainer : cs.errorContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(item.available ? 'Available' : 'Off',
                  style: Theme.of(context).textTheme.labelSmall),
            ),
            const SizedBox(width: 8),
            Switch(value: item.available, onChanged: (_) => onToggle()),
          ],
        ),
      ),
    );
  }
}
