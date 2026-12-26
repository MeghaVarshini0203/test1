class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizContent {
  static const List<QuizQuestion> questions = <QuizQuestion>[
    QuizQuestion(
      id: 'q1',
      question: 'What should you do before entering your PIN at an ATM?',
      options: <String>[
        'Ask a nearby person to watch the screen',
        'Cover the keypad with your free hand',
        'Say your PIN quietly to yourself',
        'Type it quickly without checking surroundings',
      ],
      correctIndex: 1,
      explanation:
          'Shielding the keypad prevents shoulder surfing and hidden cameras from capturing your PIN.',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'A stranger offers to help because your card is stuck. What is safest?',
      options: <String>[
        'Let them retrieve it',
        'Give them your PIN to cancel',
        'Decline help and call your bank’s official helpline',
        'Call the number on a sticker attached to the ATM',
      ],
      correctIndex: 2,
      explanation:
          'Only official bank channels are trustworthy; strangers and ATM stickers may be part of a card-trapping scam.',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'Which detail should you never share with anyone?',
      options: <String>[
        'ATM location',
        'Transaction date',
        'PIN, OTP or CVV',
        'Whether the ATM is busy',
      ],
      correctIndex: 2,
      explanation:
          'Banks never ask for your PIN, OTP or CVV. Sharing them enables unauthorized withdrawals.',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'What is a visible sign of possible ATM skimming?',
      options: <String>[
        'A well-lit bank branch',
        'A bulky or loose card slot attachment',
        'A functional receipt printer',
        'A security guard nearby',
      ],
      correctIndex: 1,
      explanation:
          'Skimmers are often fitted over the card slot and may look misaligned, bulky or unusually coloured.',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'Cash was not dispensed but your account shows a debit. What first?',
      options: <String>[
        'Withdraw the same amount again immediately',
        'Press cancel repeatedly',
        'Note the ATM details and report to your bank',
        'Share the debit SMS with a bystander',
      ],
      correctIndex: 2,
      explanation:
          'Record the ATM ID, time and debit, then raise a dispute through your bank’s official channels.',
    ),
    QuizQuestion(
      id: 'q6',
      question: 'Where is the safest place to use an ATM?',
      options: <String>[
        'An isolated machine in a dark alley',
        'A randomly placed unattended kiosk',
        'A well-lit bank ATM in a busy public area',
        'Any machine offering unusually high cash limits',
      ],
      correctIndex: 2,
      explanation:
          'Visibility, lighting and foot traffic deter tampering and opportunistic crime.',
    ),
    QuizQuestion(
      id: 'q7',
      question: 'You get an SMS asking you to "verify" your card details on a link. What do you do?',
      options: <String>[
        'Click and enter details quickly',
        'Ignore or delete it and open the official bank app',
        'Reply with your OTP',
        'Forward it to friends',
      ],
      correctIndex: 1,
      explanation:
          'Smishing links lead to fake sites. Always access banking services through official apps or websites.',
    ),
    QuizQuestion(
      id: 'q8',
      question: 'How should you handle your ATM receipt?',
      options: <String>[
        'Leave it in the ATM tray',
        'Keep it until the transaction is verified, then dispose of it safely',
        'Show it to anyone who asks',
        'Post a photo of it online',
      ],
      correctIndex: 1,
      explanation:
          'Receipts help resolve failed transactions but may contain account details, so discard them securely.',
    ),
    QuizQuestion(
      id: 'q9',
      question: 'What should you do if an ATM screen asks for your PIN after cancelling?',
      options: <String>[
        'Enter it to finish faster',
        'Enter it upside down',
        'Leave without entering your PIN and report the ATM',
        'Ask the person behind you for advice',
      ],
      correctIndex: 2,
      explanation:
          'Unusual prompts after cancellation can indicate tampering. Walk away and report the machine.',
    ),
    QuizQuestion(
      id: 'q10',
      question: 'If your bank does not resolve an ATM complaint, what is your next option?',
      options: <String>[
        'Share your card PIN online',
        'Stop using all banks forever',
        'Escalate to the banking regulator or Ombudsman',
        'Pay an unknown "recovery agent"',
      ],
      correctIndex: 2,
      explanation:
          'After using the bank’s official grievance channel, you can escalate to the appropriate regulator or Ombudsman.',
    ),
  ];
}
