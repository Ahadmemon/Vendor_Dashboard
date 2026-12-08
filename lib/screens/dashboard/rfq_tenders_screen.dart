import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/vendor_provider.dart';
import '../../widgets/animated_section.dart';
import '../../widgets/tender_card.dart';

class RfqTendersScreen extends StatefulWidget {
  const RfqTendersScreen({super.key});

  @override
  State<RfqTendersScreen> createState() => _RfqTendersScreenState();
}

class _RfqTendersScreenState extends State<RfqTendersScreen> {
  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final provider = Provider.of<VendorProvider>(context);
    final rfqs = provider.rfqs;

    Widget bodyContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!canPop) ...[
            Text(
              'Open RFQs & Tenders',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Browse and bid on verified interior design projects and tenders.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
          ],
          Expanded(
            child: RefreshIndicator(
              onRefresh: _handleRefresh,
              color: const Color(0xFF2AB391),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.only(bottom: 24.0),
                itemCount: rfqs.length,
                itemBuilder: (context, index) {
                  final rfq = rfqs[index];
                  return AnimatedSection(
                    duration: Duration(milliseconds: 250 + (index * 80)),
                    child: TenderCard(
                      rfq: rfq,
                      onApplyPressed: () {
                        provider.applyRfq(rfq.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Successfully applied for tender!'),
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
        appBar: AppBar(title: const Text('Open RFQs & Tenders')),
        body: bodyContent,
      );
    }
    return bodyContent;
  }
}
