import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/products.dart';
import 'models/models.dart';
import 'providers/app_state.dart';
import 'screens/cart_screen.dart';
import 'theme.dart';
import 'utils.dart';

PreferredSizeWidget petAppBar(String title, {List<Widget>? actions}) => AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: AppColors.maroon,
      foregroundColor: Colors.white,
      actions: actions,
    );

/// White app bar with a back arrow (used by the Active History page).
PreferredSizeWidget plainAppBar(String title) => AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: Colors.white,
      foregroundColor: AppColors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
    );

/// Maroon top bar used by Home, Explore and Activity.
class AppHeader extends StatelessWidget {
  final Widget child;
  const AppHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.maroon,
      padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 12),
      child: child,
    );
  }
}

class SearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String hint;
  const SearchField({
    super.key,
    required this.onChanged,
    this.hint = 'Search pet products',
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  final VoidCallback onTap;
  final double radius;
  const ProfileAvatar({super.key, required this.onTap, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.primary,
        child: Icon(Icons.person, color: Colors.white, size: radius * 1.1),
      ),
    );
  }
}

class CartButton extends StatelessWidget {
  final Color color;
  const CartButton({super.key, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<AppState>().cartCount;
    return IconButton(
      tooltip: 'Cart',
      onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const CartScreen())),
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: Icon(Icons.shopping_cart_outlined, color: color),
      ),
    );
  }
}

/// Product card with a gray image area on top, as in the Figma grid.
class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: const Color(0xFFD9D9D9),
              child: Icon(product.icon,
                  size: 44, color: AppColors.maroon.withAlpha(170)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 6, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                Text('${compactCount(product.sold)} sold',
                    style: const TextStyle(color: AppColors.grey, fontSize: 10)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: Text(peso(product.price),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
                    ),
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: IconButton.filled(
                        tooltip: 'Add to cart',
                        padding: EdgeInsets.zero,
                        iconSize: 18,
                        onPressed: () => addToCartWithSnack(context, product),
                        icon: const Icon(Icons.add),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Two-column grid of product cards, for use inside a CustomScrollView.
Widget productSliverGrid(List<Product> items) => SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.66,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, i) => ProductCard(product: items[i]),
        childCount: items.length,
      ),
    );

class OrderCard extends StatelessWidget {
  final Order order;
  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final action = order.status.actionLabel;
    return Card(
      elevation: 0,
      color: const Color(0xFFF7F7F7),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Order #${order.id}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(30),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(order.status.label,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            Text(formatDate(order.date),
                style: const TextStyle(color: AppColors.grey, fontSize: 12)),
            const Divider(height: 20),
            for (final i in order.items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(child: Text('${i.qty} × ${i.name}')),
                    Text(peso(i.price * i.qty)),
                  ],
                ),
              ),
            const Divider(height: 20),
            Row(
              children: [
                const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(peso(order.total),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            if (action != null)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: FilledButton(
                    onPressed: () => context.read<AppState>().advanceOrder(order),
                    child: Text(action),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  const EmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56, color: AppColors.grey),
          const SizedBox(height: 8),
          Text(message, style: const TextStyle(color: AppColors.grey)),
        ],
      ),
    );
  }
}

void addToCartWithSnack(BuildContext context, Product product) {
  context.read<AppState>().addToCart(product);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text('${product.name} added to cart'),
      duration: const Duration(seconds: 2),
      action: SnackBarAction(
        label: 'View cart',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CartScreen()),
        ),
      ),
    ));
}

/// A buyer's post: what they bought and what they think about it.
class PostCard extends StatefulWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final product = productById(post.productId);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primary.withAlpha(30),
                child: Text(post.author[0],
                    style: const TextStyle(
                        color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.author,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('Bought this · ${post.daysAgo}d ago',
                        style: const TextStyle(color: AppColors.grey, fontSize: 11)),
                  ],
                ),
              ),
              Row(
                children: [
                  for (var i = 1; i <= 5; i++)
                    Icon(i <= post.rating ? Icons.star : Icons.star_border,
                        size: 16, color: const Color(0xFFFFB300)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(post.thoughts, style: const TextStyle(height: 1.35)),
          if (product != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(product.icon,
                        color: AppColors.maroon.withAlpha(170)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 13)),
                        Text(peso(product.price),
                            style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 12)),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 34,
                    height: 34,
                    child: IconButton.filled(
                      tooltip: 'Add to cart',
                      padding: EdgeInsets.zero,
                      iconSize: 18,
                      onPressed: () => addToCartWithSnack(context, product),
                      icon: const Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 6),
          TextButton.icon(
            onPressed: () => setState(() => _liked = !_liked),
            icon: Icon(_liked ? Icons.favorite : Icons.favorite_border,
                size: 18, color: AppColors.primary),
            label: Text('${post.likes + (_liked ? 1 : 0)}',
                style: const TextStyle(color: AppColors.text)),
          ),
        ],
      ),
    );
  }
}
