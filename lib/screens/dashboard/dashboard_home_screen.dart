import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/vendor_provider.dart';
import '../../widgets/action_button.dart';
import '../../widgets/animated_section.dart';
import '../../widgets/inquiry_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/welcome_banner.dart';
import 'inquiries_screen.dart';
import 'magazine_screen.dart';
import 'membership_screen.dart';
import 'rfq_tenders_screen.dart';

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorProvider>(context);
    final vendor = provider.vendor;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Banner
          AnimatedSection(
            duration: const Duration(milliseconds: 500),
            child: WelcomeBanner(vendor: vendor),
          ),
          const SizedBox(height: 20),

          // Overview & Performance Grid
          AnimatedSection(
            duration: const Duration(milliseconds: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Overview & Performance'),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.35,
                  children: [
                    StatCard(
                      title: 'Total Inquiries',
                      value: '${provider.totalInquiriesCount}',
                      icon: Icons.chat_bubble_outline,
                      color: const Color(0xFF2AB391),
                    ),
                    StatCard(
                      title: 'Active Tenders',
                      value: '${provider.activeTendersCount}',
                      icon: Icons.assignment_outlined,
                      color: Colors.orange,
                    ),
                    StatCard(
                      title: 'Quotations Sent',
                      value: '${provider.totalQuotationsCount}',
                      icon: Icons.request_quote_outlined,
                      color: Colors.blue,
                    ),
                    StatCard(
                      title: 'Profile Strength',
                      value: '${provider.profileCompletion.toInt()}%',
                      icon: Icons.verified_user_outlined,
                      color: Colors.purple,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Quick Actions
          AnimatedSection(
            duration: const Duration(milliseconds: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Quick Actions'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  alignment: WrapAlignment.spaceAround,
                  children: [
                    ActionButton(
                      label: 'Open Tenders',
                      icon: Icons.work_outline,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RfqTendersScreen(),
                          ),
                        );
                      },
                    ),
                    ActionButton(
                      label: 'Inquiries',
                      icon: Icons.forum_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const InquiriesScreen(),
                          ),
                        );
                      },
                    ),
                    ActionButton(
                      label: 'Upgrade',
                      icon: Icons.workspace_premium,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MembershipScreen(),
                          ),
                        );
                      },
                    ),
                    ActionButton(
                      label: 'Magazine',
                      icon: Icons.menu_book,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MagazineScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Recent Inquiries Section
          AnimatedSection(
            duration: const Duration(milliseconds: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Recent Inquiries',
                  actionText: 'View All',
                  onActionPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const InquiriesScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                Column(
                  children: provider.inquiries.take(2).map((inq) {
                    return InquiryCard(inquiry: inq);
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
