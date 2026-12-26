import 'package:material_ui/material_ui.dart';

import '../../widgets/illustrations/cashora_illustrations.dart';
import '../models/content_item.dart';

class GuideContent {
  static const List<ContentItem> guides = <ContentItem>[
    ContentItem(
      id: 'atm_basics',
      title: 'ATM Safety Basics',
      summary: 'Core habits that protect your card, PIN and cash at every ATM.',
      category: 'Safety Guide',
      icon: Icons.verified_user_rounded,
      illustration: CashoraIllustrationType.atm,
      sections: <ContentSection>[
        ContentSection(
          id: 'atm_basics_1',
          heading: 'Treat every ATM visit as a routine safety check',
          body:
              'ATM safety begins before you reach the machine. Plan your visit '
              'in daylight when possible, carry only what you need and avoid '
              'showing cash or your card in public. A calm, unhurried approach '
              'helps you notice anything unusual.',
          example:
              'Example: Keep your card ready in your hand instead of rummaging '
              'through a wallet at the ATM counter.',
        ),
        ContentSection(
          id: 'atm_basics_2',
          heading: 'Protect your PIN and your personal space',
          body:
              'Your PIN is the key to your account. Always shield the keypad '
              'with your free hand or body, even when nobody appears to be '
              'nearby. Never speak your PIN aloud or enter it while someone '
              'stands close enough to see the screen or keys.',
          warning:
              'Warning: Bank staff, guards and police never ask for your PIN or OTP.',
        ),
        ContentSection(
          id: 'atm_basics_3',
          heading: 'Finish the transaction completely',
          body:
              'Take your card as soon as it is returned, collect your cash and '
              'receipt, and press cancel if you decide not to continue. Do not '
              'walk away while the screen is still active.',
          example:
              'Example: Some ATMs return the card before dispensing cash, '
              'while others dispense cash first. Watch the screen prompts.',
        ),
      ],
      tips: <String>[
        'Memorise your PIN instead of writing it down.',
        'Keep your card, cash and receipt together before leaving.',
        'Check your bank alerts after every withdrawal.',
      ],
    ),
    ContentItem(
      id: 'safe_atm',
      title: 'Choosing a Safe ATM',
      summary: 'How to pick a location and machine with lower risk.',
      category: 'Safety Guide',
      icon: Icons.location_on_rounded,
      illustration: CashoraIllustrationType.shield,
      sections: <ContentSection>[
        ContentSection(
          id: 'safe_atm_1',
          heading: 'Prefer well-lit and busy locations',
          body:
              'ATMs inside bank branches, shopping centres or busy public '
              'areas usually offer better lighting and more witnesses. Avoid '
              'isolated machines, especially late at night or in poorly lit '
              'corners.',
          example:
              'Example: If your usual ATM is in a dark alley, use the ATM '
              'inside a nearby bank branch or a busy supermarket instead.',
        ),
        ContentSection(
          id: 'safe_atm_2',
          heading: 'Inspect the machine before inserting your card',
          body:
              'Look for loose panels, mismatched colours, extra plastic around '
              'the card slot, a bulky keypad or a small camera pointed at the '
              'keypad. If anything looks out of place, do not use that machine.',
          warning:
              'Warning: Do not try to remove a suspicious device yourself; report it to the bank.',
        ),
        ContentSection(
          id: 'safe_atm_3',
          heading: 'Use familiar bank machines when possible',
          body:
              'ATMs belonging to your own bank often provide clearer on-screen '
              'help and faster complaint support. If you must use another '
              'bank’s ATM, be extra attentive to fees and transaction messages.',
        ),
      ],
      tips: <String>[
        'Choose ATMs with working lights and visible cameras.',
        'Avoid machines with unusual attachments or scratched panels.',
        'If you feel uneasy, leave and use another ATM.',
      ],
    ),
    ContentItem(
      id: 'surroundings',
      title: 'Checking Your Surroundings',
      summary: 'Stay aware of people and distractions around the ATM.',
      category: 'Safety Guide',
      icon: Icons.visibility_rounded,
      illustration: CashoraIllustrationType.fraud,
      sections: <ContentSection>[
        ContentSection(
          id: 'surroundings_1',
          heading: 'Scan the area before you step in',
          body:
              'Pause a few steps away and observe who is near the ATM, who is '
              'waiting and whether anyone is loitering without a clear purpose. '
              'If two people appear to be working together to distract users, '
              'choose a different location.',
        ),
        ContentSection(
          id: 'surroundings_2',
          heading: 'Watch for deliberate distraction techniques',
          body:
              'Fraudsters may drop an object, ask for change, pretend to help '
              'with the screen or stand too close to observe your PIN. Polite '
              'but firm refusal is enough; you do not need to explain.',
          example:
              'Example: Say "No thank you, I can manage" and cancel the '
              'transaction if the person continues to crowd you.',
        ),
        ContentSection(
          id: 'surroundings_3',
          heading: 'Keep valuables secure after leaving',
          body:
              'Put your cash away discreetly before stepping onto the street. '
              'Do not count large amounts of money at the ATM counter, and '
              'remain alert as you leave the area.',
          warning: 'Warning: Never hand your card to a stranger who offers help.',
        ),
      ],
      tips: <String>[
        'Trust your instincts and leave if the area feels unsafe.',
        'Stand with your back to a wall when possible.',
        'Avoid using headphones that block out your surroundings.',
      ],
    ),
    ContentItem(
      id: 'pin_privacy',
      title: 'Protecting PIN Privacy',
      summary: 'Simple habits that keep your PIN known only to you.',
      category: 'Safety Guide',
      icon: Icons.lock_rounded,
      illustration: CashoraIllustrationType.shield,
      sections: <ContentSection>[
        ContentSection(
          id: 'pin_privacy_1',
          heading: 'Always cover the keypad',
          body:
              'Use your non-card hand or your body to block the view of the '
              'keypad while entering your PIN. Shoulder surfing can also happen '
              'through reflections on a glossy screen or nearby glass.',
        ),
        ContentSection(
          id: 'pin_privacy_2',
          heading: 'Never share your PIN or OTP with anyone',
          body:
              'No legitimate bank representative, technician, customer care '
              'executive or government official will ever ask for your PIN, '
              'OTP, CVV or card number. End the call or conversation and call '
              'your bank using the number on your card or official website.',
          warning:
              'Warning: Urgent calls claiming your card will be blocked are a common scam.',
        ),
        ContentSection(
          id: 'pin_privacy_3',
          heading: 'Avoid predictable PINs and written reminders',
          body:
              'Do not use your birth date, phone number or repeated digits. '
              'Never write your PIN on the card, on a slip kept in your wallet '
              'or in a note on your phone.',
          example:
              'Example: Choose a PIN you can remember without carrying a '
              'physical reminder and change it if you suspect it is known.',
        ),
      ],
      tips: <String>[
        'Shield the keypad every single time.',
        'Do not let anyone crowd you while typing.',
        'Report any conversation asking for your PIN immediately.',
      ],
    ),
    ContentItem(
      id: 'card_handling',
      title: 'Safe Card Handling',
      summary: 'Keep physical control of your card from start to finish.',
      category: 'Safety Guide',
      icon: Icons.credit_card_rounded,
      illustration: CashoraIllustrationType.atm,
      sections: <ContentSection>[
        ContentSection(
          id: 'card_handling_1',
          heading: 'Never surrender your card',
          body:
              'Your card should stay in your sight at all times. Handing it to '
              'a stranger for "assistance" allows them to swap it, photograph '
              'it or attach a device. If a machine retains the card, it is the '
              'ATM taking it, not a person.',
        ),
        ContentSection(
          id: 'card_handling_2',
          heading: 'Insert and remove the card firmly',
          body:
              'Check the card slot for resistance or unusual tightness. If the '
              'card does not slide in smoothly, or the machine holds it without '
              'returning it after cancellation, stop and contact the bank.',
          example:
              'Example: If a card slot has a loose plastic lip that moves when '
              'touched, it may be a skimmer. Do not insert your card.',
        ),
        ContentSection(
          id: 'card_handling_3',
          heading: 'Store cards separately and report loss quickly',
          body:
              'Keep debit and credit cards in separate sleeves so they do not '
              'rub against each other. If a card is lost, stolen or retained, '
              'block it through your bank’s official app or helpline right away.',
          warning:
              'Warning: Blocking a card quickly limits the window for unauthorised use.',
        ),
      ],
      tips: <String>[
        'Keep your card visible during the entire transaction.',
        'Inspect the slot before inserting the card.',
        'Know your bank’s official card-blocking channel in advance.',
      ],
    ),
    ContentItem(
      id: 'secure_usage',
      title: 'Secure ATM Usage',
      summary: 'Follow on-screen steps carefully and avoid unsafe shortcuts.',
      category: 'Safety Guide',
      icon: Icons.security_rounded,
      illustration: CashoraIllustrationType.checklist,
      sections: <ContentSection>[
        ContentSection(
          id: 'secure_usage_1',
          heading: 'Read every on-screen prompt',
          body:
              'Do not rush through screens or accept default choices you do '
              'not understand. Check the amount carefully before confirming '
              'and avoid choosing options offered by unfamiliar third-party '
              'menus.',
        ),
        ContentSection(
          id: 'secure_usage_2',
          heading: 'Cancel cleanly when you are finished',
          body:
              'After taking your cash and card, press cancel or wait for the '
              'session to end. Some machines return the card only after you '
              'choose cancel, so never assume the transaction is complete.',
          example:
              'Example: If a screen asks "Take card?" followed by "Print '
              'receipt?", take the card first and then decide on the receipt.',
        ),
        ContentSection(
          id: 'secure_usage_3',
          heading: 'Be cautious with balance and mini statements',
          body:
              'Use balance enquiries and mini statements periodically to spot '
              'unfamiliar debits early. If a screen freezes or behaves oddly, '
              'cancel and use another ATM rather than repeating attempts.',
        ),
      ],
      tips: <String>[
        'Never rush or let anyone hurry you.',
        'Verify amounts before confirming.',
        'Use another machine if the screen behaves strangely.',
      ],
    ),
    ContentItem(
      id: 'transaction_precautions',
      title: 'Transaction Precautions',
      summary: 'Reduce the risk of failed, duplicated or disputed withdrawals.',
      category: 'Safety Guide',
      icon: Icons.account_balance_wallet_rounded,
      illustration: CashoraIllustrationType.atm,
      sections: <ContentSection>[
        ContentSection(
          id: 'transaction_precautions_1',
          heading: 'Stay with the transaction until completion',
          body:
              'Do not remove the card or walk away while the ATM is processing. '
              'Wait for the final message, take your cash and keep the receipt '
              'until you have verified your account.',
        ),
        ContentSection(
          id: 'transaction_precautions_2',
          heading: 'Know your daily limits and balance',
          body:
              'Attempting withdrawals beyond your daily ATM limit or available '
              'balance can cause declined transactions. Checking your balance '
              'in advance reduces repeated attempts and confusion.',
          example:
              'Example: If you need a larger amount, withdraw in permitted '
              ' instalments or use a bank branch instead of repeated failed tries.',
        ),
        ContentSection(
          id: 'transaction_precautions_3',
          heading: 'Act quickly if cash does not dispense',
          body:
              'If your account is debited but no cash comes out, note the ATM '
              'ID, location, time and amount. Keep the receipt or take a photo '
              'of the screen and raise a complaint with your bank immediately.',
          warning:
              'Warning: Do not repeatedly re-enter your PIN after a failed dispense without checking your balance.',
        ),
      ],
      tips: <String>[
        'Keep receipts until the debit is reflected correctly.',
        'Note the ATM location and time for every problem.',
        'Enable transaction SMS or app alerts.',
      ],
    ),
    ContentItem(
      id: 'receipt_safety',
      title: 'Receipt Safety',
      summary: 'Why your receipt matters and how to protect the details on it.',
      category: 'Safety Guide',
      icon: Icons.receipt_long_rounded,
      illustration: CashoraIllustrationType.rights,
      sections: <ContentSection>[
        ContentSection(
          id: 'receipt_safety_1',
          heading: 'Collect and keep the receipt',
          body:
              'A receipt records the date, time, ATM location, transaction '
              'reference and amount. This information helps your bank trace a '
              'failed or disputed transaction much faster.',
          example:
              'Example: When cash is not dispensed, the transaction reference '
              'on the receipt helps the bank verify the exact attempt.',
        ),
        ContentSection(
          id: 'receipt_safety_2',
          heading: 'Do not throw receipts at the ATM',
          body:
              'Receipts left near the machine can expose balance or account '
              'details and may be picked up by someone else. Take the receipt '
              'with you and store it safely.',
        ),
        ContentSection(
          id: 'receipt_safety_3',
          heading: 'Dispose of old receipts securely',
          body:
              'Once a transaction is verified in your statement, shred or '
              'tear old receipts into pieces before discarding them. Never '
              'share full receipt images on public messaging groups.',
          warning:
              'Warning: Receipts may show part of your card number and transaction reference.',
        ),
      ],
      tips: <String>[
        'Take every receipt with you.',
        'Keep problem receipts until the issue is resolved.',
        'Shred or tear receipts before disposal.',
      ],
    ),
  ];

  static ContentItem? byId(String id) {
    for (final ContentItem guide in guides) {
      if (guide.id == id) return guide;
    }
    return null;
  }
}
