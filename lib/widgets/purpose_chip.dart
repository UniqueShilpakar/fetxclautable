import 'package:flutter/material.dart';
class PurposeChip extends StatelessWidget {
  final String purpose;

  const PurposeChip({Key? key, required this.purpose}) : super(key: key);

  Color _getPurposeColor() {
    switch (purpose.toUpperCase()) {
      case 'HI':
        return Colors.pink;
      case 'IP':
        return Colors.blue;
      case 'REFUND':
        return Colors.green;
      case 'REISSUE':
        return Colors.grey;
      case 'CREDIT':
        return Colors.purple;
      case 'PENDING':
        return Colors.orange;
      case 'SEAT':
        return Colors.lightGreen;
      case 'MNSI':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  Color _getTextColor() {
    switch (purpose.toUpperCase()) {
      case 'HI':
        return Colors.pink.shade900;
      case 'IP':
        return Colors.blue.shade900;
      case 'REFUND':
        return Colors.green.shade900;
      case 'CREDIT':
        return Colors.purple.shade900;
      case 'PENDING':
        return Colors.orange.shade900;
      default:
        return Colors.grey.shade900;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getPurposeColor(),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        purpose.toUpperCase(),
        style: TextStyle(
          color: _getTextColor(),
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}