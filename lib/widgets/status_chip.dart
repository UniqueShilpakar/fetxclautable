import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status; // Fixed: lowercase

  const StatusChip({Key? key, required this.status}) : super(key: key); // Fixed: Key?

  Color _getStatusColor() {
    switch (status.toLowerCase()) { // Fixed: Added return
      case 'processing':
        return Colors.blue;
      case 'confirmed':
        return Colors.green;
      case 'credit':
        return Colors.purple;
      case 'pending':
        return Colors.orange;
      case 'reissue':
        return Colors.grey;
      case 'refund':
        return Colors.teal;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _getTextColor() {
    switch (status.toLowerCase()) { // Fixed: lowercase switch
      case 'processing':
        return Colors.blue.shade900;
      case 'confirmed':
        return Colors.green.shade900;
      case 'credit':
        return Colors.purple.shade900;
      case 'pending':
        return Colors.orange.shade900;
      case 'reissue': // Fixed: removed colon before case
        return Colors.white;
      case 'cancelled':
        return Colors.red.shade900;
      default:
        return Colors.grey.shade900;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric( // Fixed: EdgeInsets
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: _getStatusColor(),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status, // Fixed: use variable, not 'Status' string
        style: TextStyle(
          color: _getTextColor(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}