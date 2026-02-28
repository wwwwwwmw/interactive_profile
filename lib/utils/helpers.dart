import 'package:flutter/material.dart';

/// Maps icon name strings from JSON to Material Icons.
IconData getIconFromString(String iconName) {
  switch (iconName) {
    case 'task_alt':
      return Icons.task_alt;
    case 'home':
      return Icons.home;
    case 'account_balance_wallet':
      return Icons.account_balance_wallet;
    case 'rocket_launch':
      return Icons.rocket_launch;
    case 'bug_report':
      return Icons.bug_report;
    case 'chat':
      return Icons.chat;
    case 'code':
      return Icons.code;
    default:
      return Icons.folder;
  }
}

/// Parses hex color string to Color.
Color colorFromHex(String hex) {
  final buffer = StringBuffer();
  if (hex.length == 6 || hex.length == 7) buffer.write('FF');
  buffer.write(hex.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}
