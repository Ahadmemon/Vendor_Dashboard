import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/vendor_provider.dart';
import 'auth/login_screen.dart';
import 'dashboard/dashboard_home_screen.dart';
import 'dashboard/inquiries_screen.dart';
import 'dashboard/magazine_screen.dart';
import 'dashboard/manage_listing_screen.dart';
import 'dashboard/membership_screen.dart';
import 'dashboard/profile_screen.dart';
import 'dashboard/quotations_screen.dart';
import 'dashboard/referrals_screen.dart';
import 'dashboard/reviews_screen.dart';
import 'dashboard/rfq_tenders_screen.dart';
import 'dashboard/support_tickets_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardHomeScreen(),
    const ManageListingScreen(),
    const InquiriesScreen(),
    const RfqTendersScreen(),
    const QuotationsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final vendorProvider = Provider.of<VendorProvider>(context);
    final vendor = vendorProvider.vendor;

    return Scaffold(
      appBar: AppBar(
        title: Text(vendor.businessName),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(vendor.profilePhotoUrl),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF0C1E2E)),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(vendor.profilePhotoUrl),
              ),
              accountName: Text(
                vendor.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(vendor.email),
            ),
            ListTile(
              leading: const Icon(
                Icons.dashboard_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Dashboard'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 0);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.store_mall_directory_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Manage Listing'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 1);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.question_answer_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Customer Inquiries'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 2);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.assignment_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Open RFQs & Tenders'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 3);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.request_quote_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Quotations'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 4);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(
                Icons.menu_book_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Magazine Subscription'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MagazineScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.workspace_premium_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Upgrade Membership'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MembershipScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.card_giftcard_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Referrals & Rewards'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReferralsScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.star_outline, color: Color(0xFF2AB391)),
              title: const Text('Client Reviews'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReviewsScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.support_agent_outlined,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Support Tickets'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SupportTicketsScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: Color(0xFF2AB391),
              ),
              title: const Text('Vendor Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () {
                Provider.of<AuthProvider>(context, listen: false).logout();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex > 4 ? 0 : _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2AB391),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store_rounded),
            label: 'Listing',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_rounded),
            label: 'Inquiries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_rounded),
            label: 'Tenders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_rounded),
            label: 'Quotes',
          ),
        ],
      ),
    );
  }
}
