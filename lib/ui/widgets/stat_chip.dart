import 'package:flutter/material.dart';

class StatChip extends StatelessWidget {
  final String label;
  final String value;
  const StatChip({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Chip(
      label: Row(children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(width: 6),
        Text(label),
      ]),
      backgroundColor: cs.primaryContainer.withOpacity(.4),
    );
  }
}
