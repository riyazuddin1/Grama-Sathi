import 'package:flutter/material.dart';

import '../../models/gov_service.dart';
import '../../models/lesson.dart';
import '../../models/quiz_question.dart';
import 'content_service.dart';

class DummyContentService implements ContentService {
  final List<Lesson> _lessons = const [
    Lesson(
      id: 'whatsapp',
      title: 'WhatsApp Basics',
      shortDescription: 'Chat, call, share photos safely.',
      icon: Icons.chat_bubble_rounded,
      body:
          'WhatsApp helps you send messages, make voice/video calls, and share photos. Always verify unknown messages and avoid sharing OTPs.',
      tips: [
        'Use the microphone icon to send voice messages.',
        'Use “Status” to share updates.',
        'Block and report unknown spam numbers.',
      ],
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    ),
    Lesson(
      id: 'upi',
      title: 'UPI Payments',
      shortDescription: 'Pay using QR code or UPI ID.',
      icon: Icons.qr_code_2_rounded,
      body:
          'UPI lets you send/receive money instantly using your bank account. Never share your UPI PIN with anyone.',
      tips: [
        'Scan QR to pay at shops.',
        'Check name before confirming payment.',
        'Keep SMS alerts enabled for transactions.',
      ],
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    ),
    Lesson(
      id: 'maps',
      title: 'Google Maps',
      shortDescription: 'Find places and directions.',
      icon: Icons.map_rounded,
      body:
          'Maps helps you search for places, get directions, and share your location with family when needed.',
      tips: [
        'Tap the blue arrow for navigation.',
        'Share live location for safety.',
        'Download offline maps when traveling.',
      ],
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    ),
    Lesson(
      id: 'settings',
      title: 'Phone Settings',
      shortDescription: 'Wi‑Fi, brightness, language.',
      icon: Icons.settings_rounded,
      body:
          'Phone settings help you control internet, sound, display, and privacy. Keep auto updates ON for security.',
      tips: [
        'Connect to trusted Wi‑Fi only.',
        'Use screen lock (PIN/fingerprint).',
        'Check battery usage to save power.',
      ],
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    ),
  ];

  final List<GovServiceInfo> _services = const [
    GovServiceInfo(
      id: 'ration',
      title: 'Ration Card',
      icon: Icons.shopping_bag_rounded,
      description: 'Ration card helps families get subsidized food grains.',
      steps: [
        'Visit your state food civil supplies portal or nearest MeeSeva/CSC.',
        'Fill application form with family details.',
        'Upload required documents and submit.',
        'Track application status using reference number.',
      ],
      documents: [
        'Aadhaar of family members',
        'Address proof',
        'Income certificate (if required)',
        'Passport photo',
      ],
    ),
    GovServiceInfo(
      id: 'aadhaar',
      title: 'Aadhaar',
      icon: Icons.badge_rounded,
      description: 'Aadhaar is a unique identity number issued by UIDAI.',
      steps: [
        'Book appointment or visit Aadhaar Seva Kendra.',
        'Provide demographic details and biometrics.',
        'Collect acknowledgement slip.',
        'Download e-Aadhaar after approval.',
      ],
      documents: [
        'Proof of Identity (POI)',
        'Proof of Address (POA)',
        'Date of Birth proof (optional)',
      ],
    ),
    GovServiceInfo(
      id: 'pension',
      title: 'Pension',
      icon: Icons.volunteer_activism_rounded,
      description: 'Pension schemes support elderly, widows, and disabled persons.',
      steps: [
        'Check eligibility on your state portal or at Panchayat office.',
        'Fill the pension application form.',
        'Submit documents and bank details.',
        'Verify and receive pension in your bank account.',
      ],
      documents: [
        'Aadhaar',
        'Bank passbook',
        'Age proof / disability certificate (as applicable)',
        'Residence proof',
      ],
    ),
    GovServiceInfo(
      id: 'pmay',
      title: 'PMAY',
      icon: Icons.home_rounded,
      description: 'Pradhan Mantri Awas Yojana helps eligible families get housing.',
      steps: [
        'Check eligibility at nearest CSC or PMAY portal.',
        'Fill application with household details.',
        'Submit Aadhaar and income details.',
        'Wait for verification and sanction.',
      ],
      documents: [
        'Aadhaar',
        'Income proof',
        'Bank account details',
        'Land/property documents (if applicable)',
      ],
    ),
  ];

  final List<QuizQuestion> _quiz = const [
    QuizQuestion(
      id: 'q1',
      question: 'What should you NEVER share with anyone?',
      options: ['UPI PIN', 'Your name', 'Village name', 'Phone model'],
      correctIndex: 0,
      explanation: 'UPI PIN/OTP are secret. Sharing can cause fraud.',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'Which is safer?',
      options: ['Unknown links', 'Verified official website', 'Forwarded messages', 'Random apps'],
      correctIndex: 1,
      explanation: 'Use official/verified sources for services and information.',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'When paying by QR, you should check…',
      options: ['Shop name', 'Battery level', 'Wallpaper', 'Ringtone'],
      correctIndex: 0,
      explanation: 'Always verify the payee name before confirming.',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'A strong phone lock helps you…',
      options: ['Save data', 'Protect privacy', 'Increase volume', 'Charge faster'],
      correctIndex: 1,
      explanation: 'Screen lock prevents others from accessing your phone.',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'Best place to apply for services?',
      options: ['Unofficial agent', 'Random WhatsApp group', 'CSC/MeeSeva or official portal', 'Unknown app'],
      correctIndex: 2,
      explanation: 'Use trusted government portals or authorized centers.',
    ),
  ];

  @override
  List<Lesson> lessons() => List.unmodifiable(_lessons);

  @override
  Lesson lessonById(String id) => _lessons.firstWhere((l) => l.id == id);

  @override
  List<GovServiceInfo> services() => List.unmodifiable(_services);

  @override
  GovServiceInfo serviceById(String id) => _services.firstWhere((s) => s.id == id);

  @override
  List<QuizQuestion> quizQuestions() => List.unmodifiable(_quiz);
}

