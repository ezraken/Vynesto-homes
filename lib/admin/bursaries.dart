import 'package:flutter/material.dart';

class AdminBursariesPage extends StatelessWidget {
  const AdminBursariesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bursaries')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.school),
            title: const Text('View Bursaries'),
            subtitle: const Text('See all bursary allocations'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Allocate Bursary'),
            subtitle: const Text('Allocate new bursary funds'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
