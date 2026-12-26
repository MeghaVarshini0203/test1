import 'package:material_ui/material_ui.dart';

class FraudTopic {
  const FraudTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.howItWorks,
    required this.warningSigns,
    required this.protection,
    required this.icon,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final String howItWorks;
  final List<String> warningSigns;
  final List<String> protection;
  final IconData icon;
}

class FraudContent {
  static const List<FraudTopic> topics = <FraudTopic>[
    FraudTopic(
      id: 'skimming',
      title: 'ATM Skimming',
      category: 'Card Data Theft',
      summary:
          'Criminals fit a hidden reader over the card slot to copy card data.',
      howItWorks:
          'A disguised device reads the magnetic stripe as you insert your card, often paired with a tiny camera or fake keypad to capture your PIN.',
      warningSigns: <String>[
        'Card slot looks bulky, loose or misaligned',
        'Unusual plastic trim or mismatched colours around the slot',
        'ATM feels slower than normal when accepting the card',
      ],
      protection: <String>[
        'Wiggle the card slot gently before inserting the card',
        'Use bank-branch ATMs with security staff where possible',
        'Cover the keypad and inspect the machine before use',
      ],
      icon: Icons.credit_card_rounded,
    ),
    FraudTopic(
      id: 'shimming',
      title: 'ATM Shimming',
      category: 'Card Data Theft',
      summary: 'A thin device inserted inside the card slot reads chip data.',
      howItWorks:
          'Unlike skimming, the shimmer sits inside the slot and is much harder to see. It targets chip transactions paired with PIN capture.',
      warningSigns: <String>[
        'Card gets stuck or needs repeated attempts',
        'Unusual resistance when inserting or removing the card',
        'ATM screen behaves oddly during card reading',
      ],
      protection: <String>[
        'Never force a card into a sticking slot',
        'Cancel the transaction and use another ATM',
        'Report a retained or misbehaving machine to the bank',
      ],
      icon: Icons.memory_rounded,
    ),
    FraudTopic(
      id: 'shoulder_surfing',
      title: 'Shoulder Surfing',
      category: 'Observation',
      summary: 'Someone watches or films you entering your PIN.',
      howItWorks:
          'An observer stands nearby, uses a mirror or plants a small camera to see your PIN or cash, then uses or sells the details.',
      warningSigns: <String>[
        'Strangers standing unusually close or facing the keypad',
        'Someone holding a phone towards the ATM',
        'People offering unsolicited help while you type',
      ],
      protection: <String>[
        'Always shield the keypad with your free hand',
        'Stand sideways to block the view of the screen',
        'Refuse help from strangers and move to a busier ATM',
      ],
      icon: Icons.visibility_off_rounded,
    ),
    FraudTopic(
      id: 'card_trapping',
      title: 'Card Trapping',
      category: 'Physical Tampering',
      summary: 'A device retains your card so it can be collected later.',
      howItWorks:
          'A trap placed at the slot holds the card inside while a screen message tells you to try again or call a fake help number.',
      warningSigns: <String>[
        'Card does not return after cancelling',
        'A stranger offers to "help" retrieve the card',
        'A sticker displays an unfamiliar phone number',
      ],
      protection: <String>[
        'Never enter your PIN again if the card is not returned',
        'Only use the bank’s official helpline on your card or app',
        'Block the card immediately through official channels',
      ],
      icon: Icons.block_rounded,
    ),
    FraudTopic(
      id: 'phishing_smishing',
      title: 'Phishing and Smishing',
      category: 'Social Engineering',
      summary:
          'Fake calls, SMS or messages trick you into sharing PIN, OTP or CVV.',
      howItWorks:
          'Attackers impersonate bank staff and claim your card is blocked or a reward is waiting, urging you to "verify" details on a fake link.',
      warningSigns: <String>[
        'Urgent threats or promises of easy money',
        'Requests for PIN, OTP, CVV or full card number',
        'Links from unknown senders or shortened URLs',
      ],
      protection: <String>[
        'Never share PIN, OTP, CVV or passwords with anyone',
        'Do not click unsolicited links; open the official bank app',
        'Hang up and call the official number printed on your card',
      ],
      icon: Icons.sms_failed_rounded,
    ),
    FraudTopic(
      id: 'fake_help',
      title: 'Fake Assistance and Fake ATMs',
      category: 'Social Engineering',
      summary:
          'Fraudsters pose as helpful bystanders or place counterfeit machines.',
      howItWorks:
          'A helpful stranger may swap your card or distract you. In some cases, fake ATMs sit in unauthorized locations to collect cards and PINs.',
      warningSigns: <String>[
        'Unattended ATM in an unusual temporary location',
        'Someone eager to guide every step of your transaction',
        'Poor build quality, odd signage or missing bank branding',
      ],
      protection: <String>[
        'Use well-known, permanent bank ATM locations',
        'Politely decline assistance and finish your transaction alone',
        'Report suspicious machines to the bank or local authorities',
      ],
      icon: Icons.gpp_maybe_rounded,
    ),
  ];
}
