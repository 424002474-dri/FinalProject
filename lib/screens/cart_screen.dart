import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/products.dart';
import '../providers/app_state.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final entries = state.cart.entries.toList();

    return Scaffold(
      appBar: petAppBar('My Cart'),
      body: entries.isEmpty
          ? const EmptyState(icon: Icons.shopping_cart_outlined, message: 'Your cart is empty')
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: entries.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (_, i) {
                      final p = productById(entries[i].key)!;
                      final qty = entries[i].value;
                      return Row(
                        children: [
                          Icon(p.icon, color: AppColors.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.name,
                                    style: const TextStyle(fontWeight: FontWeight.w600)),
                                Text(peso(p.price),
                                    style: const TextStyle(color: AppColors.grey)),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => context.read<AppState>().removeFromCart(p),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold)),
                          IconButton(
                            onPressed: () => context.read<AppState>().addToCart(p),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text('Total',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const Spacer(),
                            Text(peso(state.cartTotal),
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton(
                            onPressed: () {
                              final messenger = ScaffoldMessenger.of(context);
                              context.read<AppState>().checkout();
                              Navigator.pop(context);
                              messenger.showSnackBar(const SnackBar(
                                content: Text('Order placed! Pay for it under Me > To Pay.'),
                              ));
                            },
                            child: const Text('Place Order'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
