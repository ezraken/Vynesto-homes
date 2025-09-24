import 'package:flutter/material.dart';

class PropertiesPage extends StatelessWidget {
  const PropertiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List/Manage Properties')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.home_work),
            title: const Text('View Properties'),
            subtitle: const Text('See all listed properties'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.add_business),
            title: const Text('Add New Property'),
            subtitle: const Text('List a new property'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
