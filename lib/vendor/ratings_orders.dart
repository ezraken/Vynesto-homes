import 'package:flutter/material.dart';

class RatingsOrdersPage extends StatelessWidget {
  const RatingsOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ratings & Orders')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('View Ratings'),
            subtitle: const Text('See product/service ratings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.list_alt),
            title: const Text('Manage Orders'),
            subtitle: const Text('View and manage orders'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
