import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/vendor_provider.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorProvider>(context);
    final tickets = provider.supportTickets;

    return Scaffold(
      appBar: AppBar(title: const Text('Support Tickets')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          final ticket = tickets[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(ticket['subject'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('ID: ${ticket['id']} • Date: ${ticket['date']}'),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ticket['status'] == 'Resolved' ? Colors.green.shade100 : Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  ticket['status'],
                  style: TextStyle(
                    color: ticket['status'] == 'Resolved' ? Colors.green.shade800 : Colors.orange.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewTicketDialog(context, provider),
        backgroundColor: const Color(0xFF2AB391),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Raise Ticket', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showNewTicketDialog(BuildContext context, VendorProvider provider) {
    final subjectController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Raise Support Ticket'),
        content: TextField(
          controller: subjectController,
          decoration: const InputDecoration(labelText: 'Describe your issue or query'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (subjectController.text.isNotEmpty) {
                provider.addSupportTicket(subjectController.text);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Support ticket raised successfully!')));
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
