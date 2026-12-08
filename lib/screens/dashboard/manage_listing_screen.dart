import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/vendor_provider.dart';

class ManageListingScreen extends StatefulWidget {
  const ManageListingScreen({super.key});

  @override
  State<ManageListingScreen> createState() => _ManageListingScreenState();
}

class _ManageListingScreenState extends State<ManageListingScreen> {
  late TextEditingController _businessController;
  late TextEditingController _nameController;
  late TextEditingController _cityController;
  late TextEditingController _categoryController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final vendor = Provider.of<VendorProvider>(context, listen: false).vendor;
    _businessController = TextEditingController(text: vendor.businessName);
    _nameController = TextEditingController(text: vendor.name);
    _cityController = TextEditingController(text: vendor.city);
    _categoryController = TextEditingController(text: vendor.category);
  }

  @override
  void dispose() {
    _businessController.dispose();
    _nameController.dispose();
    _cityController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    Provider.of<VendorProvider>(context, listen: false).updateVendorProfile(
      name: _nameController.text.trim(),
      businessName: _businessController.text.trim(),
      city: _cityController.text.trim(),
      category: _categoryController.text.trim(),
    );
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Listing updated successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final vendor = Provider.of<VendorProvider>(context).vendor;

    Widget bodyContent = SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Manage Business Listing',
                  style: Theme.of(context).textTheme.titleLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () {
                  if (_isEditing) {
                    _saveChanges();
                  } else {
                    setState(() => _isEditing = true);
                  }
                },
                icon: Icon(_isEditing ? Icons.save : Icons.edit, size: 16),
                label: Text(_isEditing ? 'Save' : 'Edit Listing'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Banner & Logo Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(vendor.profilePhotoUrl),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFF2AB391),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    vendor.businessName,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          vendor.category,
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Text(' • '),
                      Flexible(
                        child: Text(
                          vendor.city,
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified, color: Colors.green, size: 16),
                        SizedBox(width: 6),
                        Text(
                          'Verified Business Listing',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Form fields
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Business Details',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _businessController,
                    readOnly: !_isEditing,
                    decoration: InputDecoration(
                      labelText: 'Business Name',
                      fillColor: _isEditing ? Colors.white : Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _nameController,
                    readOnly: !_isEditing,
                    decoration: InputDecoration(
                      labelText: 'Contact Person Name',
                      fillColor: _isEditing ? Colors.white : Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _categoryController,
                    readOnly: !_isEditing,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      fillColor: _isEditing ? Colors.white : Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _cityController,
                    readOnly: !_isEditing,
                    decoration: InputDecoration(
                      labelText: 'City',
                      fillColor: _isEditing ? Colors.white : Colors.grey.shade100,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (canPop) {
      return Scaffold(
        appBar: AppBar(title: const Text('Manage Business Listing')),
        body: bodyContent,
      );
    }
    return bodyContent;
  }
}
