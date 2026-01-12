import 'package:flutter/material.dart';

class CategoryBreakdown extends StatelessWidget {
  final Map<String, double> categories;

  const CategoryBreakdown({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: categories.entries.map((e) {
        return ListTile(
          title: Text(e.key),
          trailing: Text('₹${e.value.toStringAsFixed(2)}'),
        );
      }).toList(),
    );
  }
}
