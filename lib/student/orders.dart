import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Orders')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1515165562835-cf7747b6b3c5?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Order History'),
            subtitle: const Text('View past orders'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.manage_accounts),
            title: const Text('Manage Current Orders'),
            subtitle: const Text('Track and update orders'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
