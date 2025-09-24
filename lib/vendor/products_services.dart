import 'package:flutter/material.dart';

class ProductsServicesPage extends StatelessWidget {
  const ProductsServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add/Manage Products & Services')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text('Manage Products'),
            subtitle: const Text('Add, edit, or remove products'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.room_service),
            title: const Text('Manage Services'),
            subtitle: const Text('Add, edit, or remove services'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
