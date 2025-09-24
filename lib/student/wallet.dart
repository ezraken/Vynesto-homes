import 'package:flutter/material.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewards Wallet')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1465101178521-c1a4c8a0f8f9?auto=format&fit=crop&w=800&q=80',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.wallet_giftcard),
            title: const Text('Points & Balance'),
            subtitle: const Text('View your Ksh balance and rewards'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.card_giftcard),
            title: const Text('Redeem Perks'),
            subtitle: const Text('Use points for discounts and gifts'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
