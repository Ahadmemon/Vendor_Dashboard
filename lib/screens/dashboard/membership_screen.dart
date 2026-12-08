import 'package:flutter/material.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upgrade Membership')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text('Choose Your Vendor Membership', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('Unlock priority leads, verified badges, and zero commission.'),
          const SizedBox(height: 16),
          _buildPlanCard(context, 'Silver Partner', '₹9,999 / yr', ['50 Verified Leads', 'Standard Listing', 'Email Support'], false),
          const SizedBox(height: 16),
          _buildPlanCard(context, 'Gold Partner', '₹19,999 / yr', ['200 Verified Leads', 'Featured Listing Badge', 'Priority Support', 'Direct Client Calling'], true),
          const SizedBox(height: 16),
          _buildPlanCard(context, 'Platinum Enterprise', '₹39,999 / yr', ['Unlimited Verified Leads', 'Top Banner Placement', 'Dedicated Account Manager', 'Magazine Feature'], false),
        ],
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, String title, String price, List<String> features, bool isPopular) {
    return Card(
      elevation: isPopular ? 3 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isPopular ? const Color(0xFF2AB391) : Colors.grey.shade300, width: isPopular ? 2 : 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isPopular)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFF2AB391), borderRadius: BorderRadius.circular(4)),
                child: const Text('Most Popular', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 4),
            Text(price, style: const TextStyle(color: Color(0xFF2AB391), fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...features.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Color(0xFF2AB391), size: 16),
                      const SizedBox(width: 8),
                      Text(f),
                    ],
                  ),
                )),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upgrading to $title...')));
              },
              child: const Text('Upgrade Plan'),
            ),
          ],
        ),
      ),
    );
  }
}
