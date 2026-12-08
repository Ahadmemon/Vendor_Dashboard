import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  Color _getBackgroundColor() {
    switch (status.toLowerCase()) {
      case 'new':
      case 'approved':
      case 'resolved':
      case 'converted':
        return Colors.green.shade100;
      case 'pending':
      case 'contacted':
      case 'in progress':
        return Colors.blue.shade100;
      case 'active':
        return const Color(0xFF2AB391).withValues(alpha: 0.15);
      default:
        return Colors.orange.shade100;
    }
  }

  Color _getTextColor() {
    switch (status.toLowerCase()) {
      case 'new':
      case 'approved':
      case 'resolved':
      case 'converted':
        return Colors.green.shade800;
      case 'pending':
      case 'contacted':
      case 'in progress':
        return Colors.blue.shade800;
      case 'active':
        return const Color(0xFF1F8A70);
      default:
        return Colors.orange.shade800;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: _getTextColor(),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
