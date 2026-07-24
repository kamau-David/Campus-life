import 'package:flutter/material.dart';

String kes(int n) {
  final s = n.abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  final sign = n < 0 ? '-' : '';
  return 'KES $sign$buf';
}

Color categoryColor(String category) {
  switch (category) {
    case 'Exams':
      return Colors.red;
    case 'Fees':
      return Colors.orange;
    case 'Events':
      return Colors.purple;
    default:
      return Colors.teal;
  }
}

IconData categoryIcon(String category) {
  switch (category) {
    case 'Exams':
      return Icons.edit_note_rounded;
    case 'Fees':
      return Icons.account_balance_wallet_outlined;
    case 'Events':
      return Icons.celebration_outlined;
    default:
      return Icons.campaign_outlined;
  }
}
