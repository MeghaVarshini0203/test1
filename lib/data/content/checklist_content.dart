import 'package:material_ui/material_ui.dart';

class ChecklistItem {
  const ChecklistItem({required this.id, required this.text, this.detail});

  final String id;
  final String text;
  final String? detail;
}

class ChecklistCategory {
  const ChecklistCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.items,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<ChecklistItem> items;
}

class ChecklistContent {
  static const List<ChecklistCategory> categories = <ChecklistCategory>[
    ChecklistCategory(
      id: 'before_atm',
      title: 'Before ATM Usage',
      subtitle: 'Check before you insert your card',
      icon: Icons.directions_walk_rounded,
      items: <ChecklistItem>[
        ChecklistItem(
          id: 'before_1',
          text: 'Choose a well-lit, busy ATM',
          detail: 'Prefer bank branches or busy public areas.',
        ),
        ChecklistItem(
          id: 'before_2',
          text: 'Scan the surroundings for suspicious people',
          detail: 'Leave if anyone is loitering or watching users closely.',
        ),
        ChecklistItem(
          id: 'before_3',
          text: 'Inspect the card slot and keypad',
          detail: 'Look for loose plastic, extra attachments or odd colours.',
        ),
        ChecklistItem(
          id: 'before_4',
          text: 'Have your card ready and know your PIN',
          detail: 'Avoid searching your wallet or phone at the ATM.',
        ),
        ChecklistItem(
          id: 'before_5',
          text: 'Cancel the visit if the machine looks tampered with',
          detail: 'Report suspicious devices to the bank.',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'during_atm',
      title: 'During ATM Usage',
      subtitle: 'Protect your privacy while transacting',
      icon: Icons.lock_rounded,
      items: <ChecklistItem>[
        ChecklistItem(
          id: 'during_1',
          text: 'Cover the keypad while entering your PIN',
          detail: 'Use your free hand or body to block the view.',
        ),
        ChecklistItem(
          id: 'during_2',
          text: 'Refuse unsolicited assistance politely',
          detail: 'Never hand your card to a stranger.',
        ),
        ChecklistItem(
          id: 'during_3',
          text: 'Check the amount before confirming',
          detail: 'Read every on-screen prompt carefully.',
        ),
        ChecklistItem(
          id: 'during_4',
          text: 'Keep your card in sight at all times',
          detail: 'Take it as soon as the machine returns it.',
        ),
        ChecklistItem(
          id: 'during_5',
          text: 'Do not let anyone crowd the ATM space',
          detail: 'Cancel and move away if pressured.',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'after_atm',
      title: 'After ATM Usage',
      subtitle: 'Finish safely and verify',
      icon: Icons.check_circle_outline_rounded,
      items: <ChecklistItem>[
        ChecklistItem(
          id: 'after_1',
          text: 'Collect your card, cash and receipt',
          detail: 'Never leave anything behind at the counter.',
        ),
        ChecklistItem(
          id: 'after_2',
          text: 'Put cash away discreetly',
          detail: 'Do not count large amounts in public.',
        ),
        ChecklistItem(
          id: 'after_3',
          text: 'Press cancel if prompted',
          detail: 'Ensure the session ends before walking away.',
        ),
        ChecklistItem(
          id: 'after_4',
          text: 'Keep the receipt until the debit is verified',
          detail: 'Useful for failed transactions or disputes.',
        ),
        ChecklistItem(
          id: 'after_5',
          text: 'Check your bank SMS or app alert',
          detail: 'Report any mismatch immediately.',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'card_protection',
      title: 'Card Protection',
      subtitle: 'Habits that keep your card secure',
      icon: Icons.credit_card_rounded,
      items: <ChecklistItem>[
        ChecklistItem(
          id: 'card_1',
          text: 'Store cards separately in protective sleeves',
        ),
        ChecklistItem(
          id: 'card_2',
          text: 'Never give your card to another person',
        ),
        ChecklistItem(
          id: 'card_3',
          text: 'Know how to block your card via official channels',
        ),
        ChecklistItem(
          id: 'card_4',
          text: 'Check statements for unfamiliar transactions',
        ),
        ChecklistItem(
          id: 'card_5',
          text: 'Report a lost or retained card immediately',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'pin_protection',
      title: 'PIN Protection',
      subtitle: 'Keep your PIN known only to you',
      icon: Icons.password_rounded,
      items: <ChecklistItem>[
        ChecklistItem(id: 'pin_1', text: 'Memorise your PIN; never write it down'),
        ChecklistItem(id: 'pin_2', text: 'Never share your PIN with anyone'),
        ChecklistItem(id: 'pin_3', text: 'Never share OTPs or CVV over phone or messages'),
        ChecklistItem(id: 'pin_4', text: 'Avoid obvious PINs like birth dates'),
        ChecklistItem(id: 'pin_5', text: 'Change your PIN if you suspect it is exposed'),
      ],
    ),
    ChecklistCategory(
      id: 'warning_signs',
      title: 'Suspicious ATM Warning Signs',
      subtitle: 'Red flags that mean do not use the ATM',
      icon: Icons.warning_amber_rounded,
      items: <ChecklistItem>[
        ChecklistItem(id: 'warn_1', text: 'Loose or bulky card slot attachment'),
        ChecklistItem(id: 'warn_2', text: 'Keypad that looks thicker or misaligned'),
        ChecklistItem(id: 'warn_3', text: 'Tiny camera or pinhole aimed at the keypad'),
        ChecklistItem(id: 'warn_4', text: 'Someone offering help or distracting you'),
        ChecklistItem(id: 'warn_5', text: 'Scratches, glue marks or mismatched panels'),
        ChecklistItem(id: 'warn_6', text: 'Unusual messages asking for PIN or OTP'),
      ],
    ),
  ];
}
