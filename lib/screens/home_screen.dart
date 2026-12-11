import 'package:flutter/material.dart';
import '../data/products.dart';
import '../widgets.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onProfileTap;
  const HomeScreen({super.key, required this.onProfileTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final searching = _query.isNotEmpty;
    final results = allProducts
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Column(
      children: [
        AppHeader(
          child: Row(
            children: [
              Expanded(child: SearchField(onChanged: (v) => setState(() => _query = v))),
              const SizedBox(width: 10),
              ProfileAvatar(onTap: widget.onProfileTap),
            ],
          ),
        ),
        Expanded(
          child: searching && results.isEmpty
              ? const EmptyState(icon: Icons.search_off, message: 'No products found')
              : CustomScrollView(
                  slivers: [
                    if (!searching)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              for (final c in categories)
                                InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => CategoryScreen(category: c)),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Column(
                                      children: [
                                        CircleAvatar(
                                          radius: 26,
                                          backgroundColor: c.color.withAlpha(35),
                                          child: Icon(c.icon, color: c.color, size: 26),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(c.name,
                                            style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(16, searching ? 16 : 4, 16, 16),
                      sliver: productSliverGrid(searching ? results : homeProducts),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
