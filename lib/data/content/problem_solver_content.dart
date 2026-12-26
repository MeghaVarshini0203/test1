import 'package:material_ui/material_ui.dart';

class ProblemType {
  const ProblemType({
    required this.id,
    required this.title,
    required this.shortHint,
    required this.immediateAction,
    required this.steps,
    required this.escalation,
    required this.icon,
  });

  final String id;
  final String title;
  final String shortHint;
  final String immediateAction;
  final List<String> steps;
  final String escalation;
  final IconData icon;
}

class ProblemSolverContent {
  static const List<ProblemType> problems = <ProblemType>[
    ProblemType(
      id: 'card_retained',
      title: 'Card Retained by ATM',
      shortHint: 'Machine keeps your card',
      immediateAction: 'Do NOT enter your PIN again.',
      steps: <String>[
        'Press cancel and wait to see if the card is returned.',
        'Check the screen for a message and note the ATM ID and location.',
        'Never accept help from a stranger near the machine.',
        'Call your bank’s official helpline from your own phone to block or retrieve the card.',
      ],
      escalation:
          'If the card is not returned after the official helpline confirms, file a written report with your bank branch.',
      icon: Icons.credit_card_rounded,
    ),
    ProblemType(
      id: 'cash_not_dispensed',
      title: 'Cash Not Dispensed',
      shortHint: 'Screen says success, no cash',
      immediateAction: 'Stay at the ATM and check the dispenser slot.',
      steps: <String>[
        'Look carefully in the cash outlet before pressing any key.',
        'Check your bank SMS or app for a debit entry.',
        'Note the exact time, ATM location and transaction reference if shown.',
        'Contact your bank through the official app or helpline to raise a dispute.',
      ],
      escalation:
          'Keep your receipt and follow up with the bank within its dispute window; most banks auto-reverse verified failed withdrawals.',
      icon: Icons.money_off_rounded,
    ),
    ProblemType(
      id: 'debited_twice',
      title: 'Amount Debited Twice',
      shortHint: 'Duplicate debit entry',
      immediateAction: 'Do not withdraw again until you verify your balance.',
      steps: <String>[
        'Collect all receipts and note both transaction times.',
        'Check your bank statement or passbook for the exact entries.',
        'Call the official bank helpline and report the duplicate debit.',
        'Submit the receipt and transaction ID if requested by the bank.',
      ],
      escalation:
          'Banks typically investigate and reverse duplicate ATM debits once verified; request a written acknowledgement.',
      icon: Icons.receipt_long_rounded,
    ),
    ProblemType(
      id: 'wrong_amount',
      title: 'Wrong Amount Dispensed',
      shortHint: 'Cash does not match request',
      immediateAction: 'Do not spend the cash; count it privately.',
      steps: <String>[
        'Take the receipt and move to a safe, well-lit place to count the cash.',
        'Compare the dispensed amount with your request and the receipt.',
        'Note the ATM ID, time and exact shortfall or excess.',
        'Report the mismatch to your bank’s official helpline.',
      ],
      escalation:
          'Keep the receipt and cooperate with the bank’s reconciliation process.',
      icon: Icons.account_balance_wallet_rounded,
    ),
    ProblemType(
      id: 'declined',
      title: 'Transaction Declined',
      shortHint: 'Cash or card rejected',
      immediateAction: 'Cancel and try a different official ATM if needed.',
      steps: <String>[
        'Read the decline reason on screen before trying again.',
        'Check your available balance, daily ATM limit or card expiry.',
        'Inspect the card slot for tampering before re-inserting.',
        'If declines persist, contact your bank through official channels.',
      ],
      escalation:
          'Call your bank if the decline persists at multiple bank ATMs or you suspect a block.',
      icon: Icons.cancel_outlined,
    ),
    ProblemType(
      id: 'receipt_missing',
      title: 'Receipt Not Printed',
      shortHint: 'No paper receipt',
      immediateAction: 'Do not re-run the transaction for a receipt.',
      steps: <String>[
        'Check the receipt printer slot once; avoid pulling forcefully.',
        'Verify the debit in your official bank app or SMS alert.',
        'Take a photo of the ATM screen only if no sensitive data is visible.',
        'Use your bank statement or mini-statement as proof if needed.',
      ],
      escalation:
          'Request an ATM transaction receipt or statement from your bank branch if a dispute arises.',
      icon: Icons.description_rounded,
    ),
    ProblemType(
      id: 'suspicious_behaviour',
      title: 'Suspicious ATM Behaviour',
      shortHint: 'Tampering or fake messages',
      immediateAction: 'Cancel and walk away without entering your PIN.',
      steps: <String>[
        'Do not insert your card or type your PIN.',
        'Note the ATM location and describe the suspicious device or message.',
        'Use another official bank ATM or branch instead.',
        'Report the machine to your bank and, if needed, local police.',
      ],
      escalation:
          'Report suspicious attachments immediately so the bank can inspect and secure the ATM.',
      icon: Icons.warning_amber_rounded,
    ),
  ];
}
