class DailySafetyContent {
  static const List<String> tips = <String>[
    'Cover the keypad with your free hand when entering your PIN, even if the ATM looks empty.',
    'Before inserting your card, wiggle the card slot and inspect it for an unusual extra attachment.',
    'Never accept assistance from a stranger at an ATM. Bank staff never ask for your PIN.',
    'If cash is not dispensed but your account is debited, keep the receipt and contact your bank immediately.',
    'Choose ATMs inside well-lit, busy locations or bank branches rather than isolated spots.',
    'Check your bank statement and SMS alerts regularly for transactions you do not recognise.',
    'Take your card, cash and receipt immediately when the ATM prompts you. Do not leave anything behind.',
    'If an ATM keeps your card, note the ATM location and time, then call your bank’s official helpline.',
    'Do not write your PIN on the back of your card or store it in your phone’s notes.',
    'Be alert to someone standing too close or distracting you while you transact.',
    'Avoid using an ATM that shows signs of tampering, loose panels or a flickering screen.',
    'Memorise your PIN rather than carrying a slip of paper with it.',
    'Report a suspicious device to the bank without touching or removing it yourself.',
    'Use the cancel option if you feel uncomfortable and take your card before walking away.',
  ];

  static String tipForDay(DateTime now) {
    final int day = DateTime(now.year, now.month, now.day)
        .difference(DateTime(now.year, 1, 1))
        .inDays;
    return tips[day.abs() % tips.length];
  }

  static const List<Map<String, String>> alerts = <Map<String, String>>[
    <String, String>{
      'title': 'Never share your PIN or OTP',
      'body':
          'No bank employee, police officer or technician will ever ask for your PIN, OTP or card number.',
      'severity': 'high',
    },
    <String, String>{
      'title': 'Watch for extra devices on the ATM',
      'body':
          'A loose card slot, bulky keypad or tiny camera near the screen can be a skimming device.',
      'severity': 'medium',
    },
    <String, String>{
      'title': 'Verify before acting on messages',
      'body':
          'Do not call numbers sent in SMS or messages about a "blocked card". Use your bank’s official app or helpline.',
      'severity': 'medium',
    },
  ];
}
