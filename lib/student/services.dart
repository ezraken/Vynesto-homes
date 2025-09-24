import 'package:flutter/material.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Services')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.local_laundry_service),
            title: const Text('Laundry'),
            subtitle: const Text('Book laundry services'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.fastfood),
            title: const Text('Food Delivery'),
            subtitle: const Text('Order meals to your door'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.cleaning_services),
            title: const Text('Cleaning'),
            subtitle: const Text('Request cleaning services'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
