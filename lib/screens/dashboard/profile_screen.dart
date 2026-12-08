import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/vendor_provider.dart';
import '../../providers/auth_provider.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vendor = Provider.of<VendorProvider>(context).vendor;

    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(vendor.profilePhotoUrl),
                ),
                const SizedBox(height: 12),
                Text(vendor.name, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(vendor.businessName, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.email_outlined, color: Color(0xFF2AB391)),
                  title: const Text('Email Address'),
                  subtitle: Text(vendor.email),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.phone_outlined, color: Color(0xFF2AB391)),
                  title: const Text('Mobile Number'),
                  subtitle: Text(vendor.mobile),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.location_city_outlined, color: Color(0xFF2AB391)),
                  title: const Text('City'),
                  subtitle: Text(vendor.city),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.category_outlined, color: Color(0xFF2AB391)),
                  title: const Text('Category'),
                  subtitle: Text(vendor.category),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
