import 'package:flutter/material.dart';

class AdminRevenueReportsPage extends StatelessWidget {
  const AdminRevenueReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Revenue Reports')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('View Revenue'),
            subtitle: const Text('See revenue analytics'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Analytics'),
            subtitle: const Text('Detailed revenue reports'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
