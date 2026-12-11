import 'package:flutter/material.dart';
import '../data/posts.dart';
import '../data/products.dart';
import '../models/models.dart';
import '../widgets.dart';

class ExploreScreen extends StatefulWidget {
  final VoidCallback onProfileTap;
  const ExploreScreen({super.key, required this.onProfileTap});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const _areas = ['Metro Manila', 'Quezon City', 'Makati', 'Taguig', 'Pasig'];
  String _area = _areas.first;
  String _query = '';
  int _tab = 0; // 0 = For You (newest), 1 = Top Post (most liked)

  List<Post> get _posts {
    final base = [...allPosts];
    if (_tab == 0) {
      base.sort((a, b) => a.daysAgo.compareTo(b.daysAgo));
    } else {
      base.sort((a, b) => b.likes.compareTo(a.likes));
    }
    if (_query.isEmpty) return base;
    final q = _query.toLowerCase();
    return base.where((p) {
      final name = productById(p.productId)?.name.toLowerCase() ?? '';
      return name.contains(q) ||
          p.thoughts.toLowerCase().contains(q) ||
          p.author.toLowerCase().contains(q);
    }).toList();
  }

  Widget _tabLabel(String text, int index) {
    final selected = _tab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _tab = index),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? Colors.white : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final posts = _posts;
    return Column(
      children: [
        AppHeader(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  PopupMenuButton<String>(
                    onSelected: (v) => setState(() => _area = v),
                    itemBuilder: (_) =>
                        [for (final a in _areas) PopupMenuItem(value: a, child: Text(a))],
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_on, color: Colors.white, size: 18),
                        const SizedBox(width: 4),
                        Text(_area,
                            style: const TextStyle(
                                color: Colors.white, fontWeight: FontWeight.bold)),
                        const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                      ],
                    ),
                  ),
                  const Spacer(),
                  ProfileAvatar(onTap: widget.onProfileTap, radius: 14),
                ],
              ),
              const SizedBox(height: 8),
              SearchField(
                hint: 'Search posts',
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 8),
              Row(children: [_tabLabel('For You', 0), _tabLabel('Top Post', 1)]),
            ],
          ),
        ),
        Expanded(
          child: posts.isEmpty
              ? const EmptyState(icon: Icons.search_off, message: 'No posts found')
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text('Buyers near $_area share their thoughts',
                        style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 10),
                    for (final p in posts) PostCard(post: p),
                  ],
                ),
        ),
      ],
    );
  }
}
