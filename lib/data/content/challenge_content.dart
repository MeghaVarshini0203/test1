import 'package:material_ui/material_ui.dart';

class DailyChallenge {
  const DailyChallenge({
    required this.dayIndex,
    required this.title,
    required this.action,
    required this.reason,
    required this.iconName,
  });

  final int dayIndex;
  final String title;
  final String action;
  final String reason;
  final String iconName;
}

class ChallengeContent {
  static const List<DailyChallenge> challenges = <DailyChallenge>[
    DailyChallenge(
      dayIndex: 0,
      title: 'Cover Your PIN',
      action:
          'At your next ATM visit, shield the keypad with your free hand for the entire PIN entry.',
      reason: 'Blocks shoulder surfers and tiny cameras.',
      iconName: 'lock',
    ),
    DailyChallenge(
      dayIndex: 1,
      title: 'Inspect the Card Slot',
      action:
          'Before inserting your card, pause for five seconds and check the slot and keypad for anything loose.',
      reason: 'Early detection is the best defence against skimming.',
      iconName: 'search',
    ),
    DailyChallenge(
      dayIndex: 2,
      title: 'Verify One Transaction',
      action:
          'Check one ATM debit in your official bank app or SMS alert and confirm the amount.',
      reason: 'Quick checks catch failed or duplicate debits early.',
      iconName: 'receipt',
    ),
    DailyChallenge(
      dayIndex: 3,
      title: 'Say No to Help',
      action:
          'If someone offers unsolicited ATM help, politely decline and handle the transaction yourself.',
      reason: 'Strangers may be attempting card trapping or distraction.',
      iconName: 'block',
    ),
    DailyChallenge(
      dayIndex: 4,
      title: 'Review Card Location',
      action:
          'Count how many cards you carry and store them separately so no single loss exposes everything.',
      reason: 'Reduces risk if a wallet or bag is stolen.',
      iconName: 'wallet',
    ),
    DailyChallenge(
      dayIndex: 5,
      title: 'Check Your Emergency Contacts',
      action:
          'Make sure your bank’s official helpline is saved in your phone from a trusted source.',
      reason: 'Fast reporting helps block cards and dispute debits.',
      iconName: 'phone',
    ),
    DailyChallenge(
      dayIndex: 6,
      title: 'Share One Safety Tip',
      action:
          'Teach one friend or family member to never share a PIN, OTP or CVV with anyone.',
      reason: 'Awareness protects your whole circle.',
      iconName: 'share',
    ),
  ];

  static DailyChallenge forDate(DateTime date) =>
      challenges[date.weekday % challenges.length];

  static String dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static IconData iconFor(String name) => switch (name) {
        'lock' => Icons.lock_rounded,
        'search' => Icons.search_rounded,
        'receipt' => Icons.receipt_long_rounded,
        'block' => Icons.block_rounded,
        'wallet' => Icons.account_balance_wallet_rounded,
        'phone' => Icons.call_rounded,
        _ => Icons.share_rounded,
      };
}
