import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/vendor_provider.dart';
import '../../widgets/animated_section.dart';
import '../../widgets/inquiry_card.dart';

class InquiriesScreen extends StatefulWidget {
  const InquiriesScreen({super.key});

  @override
  State<InquiriesScreen> createState() => _InquiriesScreenState();
}

class _InquiriesScreenState extends State<InquiriesScreen> {
  String _filter = 'All';

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final provider = Provider.of<VendorProvider>(context);
    final inquiries = provider.inquiries.where((inq) {
      if (_filter == 'All') return true;
      return inq.status == _filter;
    }).toList();

    Widget bodyContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!canPop) ...[
            Text(
              'Customer Inquiries',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
          ],
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: ['All', 'New', 'Contacted', 'Converted'].map((status) {
                final isSelected = _filter == status;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: isSelected,
                    selectedColor: const Color(0xFF2AB391),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      setState(() => _filter = status);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Inquiries List with RefreshIndicator and smooth physics
          Expanded(
            child: inquiries.isEmpty
                ? RefreshIndicator(
                    onRefresh: _handleRefresh,
                    color: const Color(0xFF2AB391),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      child: Container(
                        height: 300,
                        alignment: Alignment.center,
                        child: const Text('No inquiries found for this filter'),
                      ),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _handleRefresh,
                    color: const Color(0xFF2AB391),
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      padding: const EdgeInsets.only(bottom: 24.0),
                      itemCount: inquiries.length,
                      itemBuilder: (context, index) {
                        final inq = inquiries[index];
                        return AnimatedSection(
                          duration: Duration(milliseconds: 250 + (index * 80)),
                          child: InquiryCard(
                            inquiry: inq,
                            onCallPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('Calling ${inq.customerName}...'),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );

    if (canPop) {
      return Scaffold(
        appBar: AppBar(title: const Text('Customer Inquiries')),
        body: bodyContent,
      );
    }
    return bodyContent;
  }
}
