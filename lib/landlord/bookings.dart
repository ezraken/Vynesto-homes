import 'package:flutter/material.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Bookings')),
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
            leading: const Icon(Icons.book_online),
            title: const Text('View Bookings'),
            subtitle: const Text('See all current bookings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.cancel),
            title: const Text('Cancel Booking'),
            subtitle: const Text('Manage cancellations'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
