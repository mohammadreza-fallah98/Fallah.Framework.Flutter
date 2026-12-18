import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.item, this.onTap});

  final Product item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final owner = item.createdByName;
    return Card(
      child: ListTile(
        title: Text(item.title),
        subtitle: owner == null ? null : Text(owner),
        onTap: onTap,
      ),
    );
  }
}
