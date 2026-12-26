import 'package:material_ui/material_ui.dart';

class BankingRight {
  const BankingRight({
    required this.id,
    required this.title,
    required this.summary,
    required this.details,
    required this.icon,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> details;
  final IconData icon;
}

class RightsContent {
  static const List<BankingRight> rights = <BankingRight>[
    BankingRight(
      id: 'safe_banking',
      title: 'Right to Safe Banking',
      summary: 'Banks must provide a secure environment and protect your data.',
      details: <String>[
        'Maintain secure ATM premises and functioning security features.',
        'Keep customer information confidential and prevent unauthorized access.',
        'Warn customers about known fraud risks through official channels.',
      ],
      icon: Icons.verified_user_rounded,
    ),
    BankingRight(
      id: 'transparent_charges',
      title: 'Right to Transparent Charges',
      summary: 'Fees and interest must be disclosed clearly in advance.',
      details: <String>[
        'Publish applicable ATM, card and service charges clearly.',
        'Provide a receipt or electronic record for every transaction.',
        'Give prior notice before changing fee structures.',
      ],
      icon: Icons.receipt_long_rounded,
    ),
    BankingRight(
      id: 'timely_resolution',
      title: 'Right to Timely Complaint Resolution',
      summary: 'You can report an issue and expect a tracked response.',
      details: <String>[
        'Raise ATM disputes through branch, helpline, app or email.',
        'Ask for a complaint or ticket reference number.',
        'Follow up within the bank’s published resolution timeline.',
      ],
      icon: Icons.schedule_rounded,
    ),
    BankingRight(
      id: 'failed_transaction',
      title: 'Right to Relief for Failed Transactions',
      summary: 'Verified debits for transactions that did not complete should be reversed.',
      details: <String>[
        'Preserve the receipt, SMS alert or statement entry.',
        'Report cash not dispensed or duplicate debits promptly.',
        'Banks are expected to credit back verified failed debits.',
      ],
      icon: Icons.restore_rounded,
    ),
    BankingRight(
      id: 'consent_privacy',
      title: 'Right to Consent and Privacy',
      summary: 'Your personal and banking details cannot be shared without consent.',
      details: <String>[
        'Do not have to disclose PIN, OTP or CVV to anyone.',
        'Can opt out of unsolicited marketing communications.',
        'Banks must not sell your transaction data to third parties.',
      ],
      icon: Icons.lock_rounded,
    ),
    BankingRight(
      id: 'escalation',
      title: 'Right to Escalate',
      summary: 'If the bank does not resolve your complaint, escalate externally.',
      details: <String>[
        'First use the bank’s official complaint channel and keep records.',
        'If unresolved, approach the banking regulator or Ombudsman in your country.',
        'Keep copies of complaint letters, receipts and response timelines.',
      ],
      icon: Icons.gavel_rounded,
    ),
  ];

  static const List<String> grievanceSteps = <String>[
    'Note the ATM ID, location, time, amount and transaction reference.',
    'Save receipts, SMS alerts and screenshots from the official bank app.',
    'Contact the bank’s official helpline, branch or grievance portal.',
    'Record the ticket number and expected resolution date.',
    'If unresolved after the bank’s review, escalate to the regulator or Ombudsman.',
  ];
}
