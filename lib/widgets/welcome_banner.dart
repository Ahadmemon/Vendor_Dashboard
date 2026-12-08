import 'package:flutter/material.dart';
import '../models/vendor_model.dart';

class WelcomeBanner extends StatelessWidget {
  final VendorModel vendor;

  const WelcomeBanner({
    super.key,
    required this.vendor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0C1E2E), Color(0xFF162D42)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Welcome back, ${vendor.name}!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    if (vendor.isVerified)
                      const Icon(
                        Icons.verified,
                        color: Color(0xFF2AB391),
                        size: 18,
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Category: ${vendor.category}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'City: ${vendor.city} | Plan: ${vendor.membershipPlan}',
                  style: const TextStyle(
                    color: Color(0xFF2AB391),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF2AB391).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.trending_up,
              color: Color(0xFF2AB391),
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}
