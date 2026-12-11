import 'package:flutter/material.dart';
import '../data/products.dart';
import '../models/models.dart';
import '../widgets.dart';

class CategoryScreen extends StatelessWidget {
  final Category category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final items = allProducts.where((p) => p.category == category.name).take(4).toList();
    return Scaffold(
      appBar: petAppBar(category.name, actions: const [CartButton()]),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: productSliverGrid(items),
          ),
        ],
      ),
    );
  }
}
