import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/quotation_model.dart';
import '../../providers/vendor_provider.dart';
import '../../widgets/animated_section.dart';
import '../../widgets/quotation_card.dart';

class QuotationsScreen extends StatefulWidget {
  const QuotationsScreen({super.key});

  @override
  State<QuotationsScreen> createState() => _QuotationsScreenState();
}

class _QuotationsScreenState extends State<QuotationsScreen> {
  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final provider = Provider.of<VendorProvider>(context);
    final quotations = provider.quotations;

    return Scaffold(
      appBar: canPop ? AppBar(title: const Text('Sent Quotations')) : null,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!canPop) ...[
              Text(
                'Sent Quotations',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
            ],
            Expanded(
              child: quotations.isEmpty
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
                          child: const Text('No quotations submitted yet'),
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
                        padding: const EdgeInsets.only(bottom: 80.0),
                        itemCount: quotations.length,
                        itemBuilder: (context, index) {
                          final qt = quotations[index];
                          return AnimatedSection(
                            duration: Duration(
                              milliseconds: 250 + (index * 80),
                            ),
                            child: QuotationCard(quotation: qt),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateQuotationDialog(context, provider),
        backgroundColor: const Color(0xFF2AB391),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'New Quotation',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  void _showCreateQuotationDialog(
    BuildContext context,
    VendorProvider provider,
  ) {
    final projectController = TextEditingController();
    final clientController = TextEditingController();
    final amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Create New Quotation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: projectController,
              decoration: const InputDecoration(labelText: 'Project Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: clientController,
              decoration: const InputDecoration(labelText: 'Client Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount (₹)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (projectController.text.isNotEmpty &&
                  clientController.text.isNotEmpty &&
                  amountController.text.isNotEmpty) {
                provider.addQuotation(
                  QuotationModel(
                    id: 'qt_${DateTime.now().millisecondsSinceEpoch}',
                    projectName: projectController.text,
                    clientName: clientController.text,
                    amount: double.tryParse(amountController.text) ?? 0.0,
                    date: DateTime.now(),
                    status: 'Pending',
                  ),
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Quotation created successfully!'),
                  ),
                );
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
