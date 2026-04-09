import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SurveyStore.load();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()..load()),
        ChangeNotifierProvider(create: (_) => AppSettingsProvider()..load()),
        ChangeNotifierProvider(create: (_) => AppSessionProvider()..load()),
        ChangeNotifierProvider(create: (_) => UserProgressProvider()..load()),
      ],
      child: const GramaSathiApp(),
    ),
  );
}

class GramaSathiApp extends StatelessWidget {
  const GramaSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguageProvider>();
    final session = context.watch<AppSessionProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GramaSathi',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5D64FF)),
        scaffoldBackgroundColor: const Color(0xFFF2F5FC),
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Roboto'),
      ),
      locale: Locale(lang.code),
      home: session.loggedIn ? const HomeScreen() : const LoginLanguageScreen(),
    );
  }
}

class AppLanguageProvider extends ChangeNotifier {
  static const _key = 'app_language_code';
  String _code = 'en';
  String get code => _code;

  Future<void> load() async {
    final pref = await SharedPreferences.getInstance();
    _code = pref.getString(_key) ?? 'en';
    notifyListeners();
  }

  Future<void> setLanguage(String code) async {
    _code = code;
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_key, code);
  }
}

class AppSettingsProvider extends ChangeNotifier {
  static const _audioKey = 'audio_enabled';
  bool _audioEnabled = false;
  bool get audioEnabled => _audioEnabled;

  Future<void> load() async {
    final pref = await SharedPreferences.getInstance();
    _audioEnabled = pref.getBool(_audioKey) ?? false;
    notifyListeners();
  }

  Future<void> setAudioEnabled(bool value) async {
    _audioEnabled = value;
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_audioKey, value);
  }
}

class AppSessionProvider extends ChangeNotifier {
  static const _loginKey = 'is_logged_in';
  bool _loggedIn = false;
  bool get loggedIn => _loggedIn;

  Future<void> load() async {
    final pref = await SharedPreferences.getInstance();
    _loggedIn = pref.getBool(_loginKey) ?? false;
    notifyListeners();
  }

  Future<void> login() async {
    _loggedIn = true;
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_loginKey, true);
  }

  Future<void> logout() async {
    _loggedIn = false;
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_loginKey, false);
  }
}

class UserProgressProvider extends ChangeNotifier {
  static const _completedKey = 'completed_lessons';
  static const _quizBestKey = 'quiz_best';
  final Set<String> completedLessonIds = {};
  int quizBest = 0;

  Future<void> load() async {
    final pref = await SharedPreferences.getInstance();
    completedLessonIds
      ..clear()
      ..addAll(pref.getStringList(_completedKey) ?? <String>[]);
    quizBest = pref.getInt(_quizBestKey) ?? 0;
    notifyListeners();
  }

  void markLesson(String lessonId) {
    completedLessonIds.add(lessonId);
    _save();
    notifyListeners();
  }

  void saveQuizScore(int score) {
    if (score > quizBest) {
      quizBest = score;
      _save();
      notifyListeners();
    }
  }

  void reset() {
    completedLessonIds.clear();
    quizBest = 0;
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setStringList(_completedKey, completedLessonIds.toList());
    await pref.setInt(_quizBestKey, quizBest);
  }
}

class AppI18n {
  static const texts = <String, Map<String, String>>{
    'en': {
      'appName': 'GramaSathi',
      'helloUser': 'Hello User 👋',
      'learnToday': 'What do you want to learn today?',
      'searchHint': 'Search lessons, services, quizzes...',
      'learningModules': 'Learning Modules',
      'quickActions': 'Quick Actions',
      'digitalLearning': 'Digital Learning',
      'govServices': 'Government Services',
      'survey': 'Survey',
      'quiz': 'Quiz',
      'profile': 'Profile',
      'changeLanguage': 'Change Language',
      'listen': 'Listen',
      'playAudio': 'Play Audio',
      'pause': 'Pause',
      'stop': 'Stop',
      'markComplete': 'Mark Complete',
      'completed': 'Completed',
      'overview': 'Overview',
      'documents': 'Documents',
      'steps': 'Steps',
      'submitSurvey': 'Submit Survey',
      'surveySubmitted': 'Survey submitted',
      'lessonCompleted': 'Lesson completed',
      'question': 'Question',
      'of': 'of',
      'next': 'Next',
      'submitQuiz': 'Submit Quiz',
      'yourScore': 'Your Score',
      'restartQuiz': 'Restart Quiz',
      'welcomeBack': 'Welcome Back',
      'loginToContinue': 'Login to continue',
      'email': 'Email',
      'password': 'Password',
      'login': 'Login',
      'continueGuest': 'Continue without login',
      'selectLanguage': 'Select Language',
      'smartphoneQ': 'Do you use smartphone?',
      'internetQ': 'Do you use internet?',
      'upiQ': 'Do you use UPI apps?',
      'schemeQ': 'Do you know government schemes?',
      'yes': 'Yes',
      'no': 'No',
      'completedLessons': 'Completed lessons',
      'userName': 'Rural Learner',
      'chooseLanguageTitle': 'Choose your language',
      'chooseLanguageSubtitle': 'Select your preferred language to continue',
      'requiredAnswers': 'Please answer all required questions.',
      'logout': 'Logout',
      'logoutSuccess': 'Logged out successfully',
      'actionCompleted': 'Action completed',
      'greetingProfile': 'Keep learning every day',
      'appInfo': 'App Info',
      'version': 'Version',
      'description': 'Description',
      'appDescription': 'Digital awareness and public services app for rural users',
      'settings': 'Settings',
      'audioToggle': 'Audio Guidance',
      'progress': 'Progress',
      'userInfo': 'User Info',
      'audioOff': 'Audio guidance is currently off',
      'lessonsCount': '{count} lessons',
      'servicesCount': '{count} services',
      'questionsCount': '{count} questions',
      'mcqsCount': '{count} MCQs',
      'surveyProgress': 'Survey progress',
      'latestSurveyCount': 'Saved responses: {count}',
      'languageUpdated': 'Language updated',
      'audioPlaying': 'Audio playing',
      'audioUnavailable': 'Audio is not available for this language on this device',
      'audioPaused': 'Audio paused',
      'audioStopped': 'Audio stopped',
      'langEnglish': 'English',
      'langTelugu': 'Telugu',
      'langHindi': 'Hindi',
      'welcomeHello': 'Hello 👋',
      'dashboard': 'Dashboard',
      'homeRefreshed': 'Home updated',
      'responses': 'Responses',
      'ttsSetup': 'TTS Setup',
      'ttsSetupSubtitle': 'Install Telugu and Hindi voice data',
      'checkTtsSupport': 'Check TTS support',
      'ttsSupportTitle': 'Language support',
      'ttsSupported': 'Supported',
      'ttsNotSupported': 'Not supported',
      'openDeviceSettings': 'Open device settings and install voice packs',
      'ttsStep1': 'Update Speech Services by Google from Play Store.',
      'ttsStep2': 'Set Text-to-speech engine to Speech Services by Google.',
      'ttsStep3': 'Download voice data for Telugu (India) and Hindi (India).',
      'ttsStep4': 'Restart app and try audio again.',
    },
    'te': {
      'appName': 'గ్రామసాథి',
      'helloUser': 'హలో యూజర్ 👋',
      'learnToday': 'ఈ రోజు ఏమి నేర్చుకోవాలనుకుంటున్నారు?',
      'searchHint': 'పాఠాలు, సేవలు, క్విజ్‌లను వెతకండి...',
      'learningModules': 'లెర్నింగ్ మాడ్యూల్స్',
      'quickActions': 'త్వరిత చర్యలు',
      'digitalLearning': 'డిజిటల్ లెర్నింగ్',
      'govServices': 'ప్రభుత్వ సేవలు',
      'survey': 'సర్వే',
      'quiz': 'క్విజ్',
      'profile': 'ప్రొఫైల్',
      'changeLanguage': 'భాష మార్చండి',
      'listen': 'వినండి',
      'playAudio': 'ఆడియో ప్లే',
      'pause': 'పాజ్',
      'stop': 'ఆపు',
      'markComplete': 'పూర్తయింది గా గుర్తించండి',
      'completed': 'పూర్తయింది',
      'overview': 'సారాంశం',
      'documents': 'పత్రాలు',
      'steps': 'దశలు',
      'submitSurvey': 'సర్వే సమర్పించండి',
      'surveySubmitted': 'సర్వే సమర్పించబడింది',
      'lessonCompleted': 'పాఠం పూర్తయింది',
      'question': 'ప్రశ్న',
      'of': 'లో',
      'next': 'తరువాత',
      'submitQuiz': 'క్విజ్ సమర్పించండి',
      'yourScore': 'మీ స్కోర్',
      'restartQuiz': 'క్విజ్ మళ్లీ ప్రారంభించండి',
      'welcomeBack': 'మళ్ళీ స్వాగతం',
      'loginToContinue': 'కొనసాగించడానికి లాగిన్ చేయండి',
      'email': 'ఈమెయిల్',
      'password': 'పాస్‌వర్డ్',
      'login': 'లాగిన్',
      'continueGuest': 'లాగిన్ లేకుండా కొనసాగించండి',
      'selectLanguage': 'భాషను ఎంచుకోండి',
      'smartphoneQ': 'మీరు స్మార్ట్‌ఫోన్ వాడుతారా?',
      'internetQ': 'మీరు ఇంటర్నెట్ వాడుతారా?',
      'upiQ': 'మీరు UPI యాప్స్ వాడుతారా?',
      'schemeQ': 'మీకు ప్రభుత్వ పథకాల గురించి తెలుసా?',
      'yes': 'అవును',
      'no': 'కాదు',
      'completedLessons': 'పూర్తయిన పాఠాలు',
      'userName': 'గ్రామీణ విద్యార్థి',
      'chooseLanguageTitle': 'మీ భాషను ఎంచుకోండి',
      'chooseLanguageSubtitle': 'కొనసాగించడానికి మీకు నచ్చిన భాషను ఎంచుకోండి',
      'requiredAnswers': 'అవసరమైన ప్రశ్నలకు సమాధానం ఇవ్వండి.',
      'logout': 'లాగౌట్',
      'logoutSuccess': 'విజయవంతంగా లాగౌట్ అయ్యారు',
      'actionCompleted': 'చర్య పూర్తైంది',
      'greetingProfile': 'ప్రతి రోజు నేర్చుకుంటూ ఉండండి',
      'appInfo': 'యాప్ సమాచారం',
      'version': 'వెర్షన్',
      'description': 'వివరణ',
      'appDescription': 'గ్రామీణ వినియోగదారుల కోసం డిజిటల్ అవగాహన మరియు ప్రభుత్వ సేవల యాప్',
      'settings': 'సెట్టింగ్స్',
      'audioToggle': 'ఆడియో మార్గదర్శకం',
      'progress': 'ప్రగతి',
      'userInfo': 'వాడుకరి సమాచారం',
      'audioOff': 'ఆడియో మార్గదర్శకం ప్రస్తుతం ఆఫ్‌లో ఉంది',
      'lessonsCount': '{count} పాఠాలు',
      'servicesCount': '{count} సేవలు',
      'questionsCount': '{count} ప్రశ్నలు',
      'mcqsCount': '{count} MCQs',
      'surveyProgress': 'సర్వే పురోగతి',
      'latestSurveyCount': 'సేవ్ చేసిన సమాధానాలు: {count}',
      'languageUpdated': 'భాష నవీకరించబడింది',
      'audioPlaying': 'ఆడియో ప్లే అవుతోంది',
      'audioUnavailable': 'ఈ పరికరంలో ఈ భాషకు ఆడియో అందుబాటులో లేదు',
      'audioPaused': 'ఆడియో పాజ్ అయింది',
      'audioStopped': 'ఆడియో ఆపబడింది',
      'langEnglish': 'ఇంగ్లీష్',
      'langTelugu': 'తెలుగు',
      'langHindi': 'హిందీ',
      'welcomeHello': 'హలో 👋',
      'dashboard': 'డాష్‌బోర్డ్',
      'homeRefreshed': 'హోమ్ నవీకరించబడింది',
      'responses': 'సమాధానాలు',
      'ttsSetup': 'TTS సెటప్',
      'ttsSetupSubtitle': 'తెలుగు మరియు హిందీ వాయిస్ డేటా ఇన్‌స్టాల్ చేయండి',
      'checkTtsSupport': 'TTS సపోర్ట్ తనిఖీ చేయండి',
      'ttsSupportTitle': 'భాష మద్దతు',
      'ttsSupported': 'మద్దతు ఉంది',
      'ttsNotSupported': 'మద్దతు లేదు',
      'openDeviceSettings': 'డివైస్ సెట్టింగ్స్‌లో వాయిస్ ప్యాక్స్ ఇన్‌స్టాల్ చేయండి',
      'ttsStep1': 'Play Storeలో Speech Services by Google ను అప్‌డేట్ చేయండి.',
      'ttsStep2': 'Text-to-speech ఇంజిన్‌ను Speech Services by Google గా సెట్ చేయండి.',
      'ttsStep3': 'తెలుగు (భారత్), హిందీ (భారత్) వాయిస్ డేటాను డౌన్‌లోడ్ చేయండి.',
      'ttsStep4': 'యాప్ మళ్లీ ఓపెన్ చేసి ఆడియో ప్రయత్నించండి.',
    },
    'hi': {
      'appName': 'ग्रामसाथी',
      'helloUser': 'हेलो यूज़र 👋',
      'learnToday': 'आज आप क्या सीखना चाहते हैं?',
      'searchHint': 'पाठ, सेवाएं, क्विज खोजें...',
      'learningModules': 'लर्निंग मॉड्यूल्स',
      'quickActions': 'क्विक एक्शन्स',
      'digitalLearning': 'डिजिटल लर्निंग',
      'govServices': 'सरकारी सेवाएं',
      'survey': 'सर्वे',
      'quiz': 'क्विज',
      'profile': 'प्रोफ़ाइल',
      'changeLanguage': 'भाषा बदलें',
      'listen': 'सुनें',
      'playAudio': 'ऑडियो चलाएं',
      'pause': 'रोकें',
      'stop': 'बंद करें',
      'markComplete': 'पूर्ण चिह्नित करें',
      'completed': 'पूर्ण',
      'overview': 'सारांश',
      'documents': 'दस्तावेज़',
      'steps': 'चरण',
      'submitSurvey': 'सर्वे जमा करें',
      'surveySubmitted': 'सर्वे जमा हुआ',
      'lessonCompleted': 'पाठ पूरा हुआ',
      'question': 'प्रश्न',
      'of': 'में से',
      'next': 'अगला',
      'submitQuiz': 'क्विज जमा करें',
      'yourScore': 'आपका स्कोर',
      'restartQuiz': 'क्विज दोबारा शुरू करें',
      'welcomeBack': 'वापसी पर स्वागत है',
      'loginToContinue': 'जारी रखने के लिए लॉगिन करें',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'login': 'लॉगिन',
      'continueGuest': 'लॉगिन के बिना जारी रखें',
      'selectLanguage': 'भाषा चुनें',
      'smartphoneQ': 'क्या आप स्मार्टफोन इस्तेमाल करते हैं?',
      'internetQ': 'क्या आप इंटरनेट इस्तेमाल करते हैं?',
      'upiQ': 'क्या आप UPI ऐप्स इस्तेमाल करते हैं?',
      'schemeQ': 'क्या आपको सरकारी योजनाओं की जानकारी है?',
      'yes': 'हाँ',
      'no': 'नहीं',
      'completedLessons': 'पूर्ण किए गए पाठ',
      'userName': 'ग्रामीण शिक्षार्थी',
      'chooseLanguageTitle': 'अपनी भाषा चुनें',
      'chooseLanguageSubtitle': 'जारी रखने के लिए अपनी पसंदीदा भाषा चुनें',
      'requiredAnswers': 'कृपया सभी आवश्यक प्रश्नों के उत्तर दें।',
      'logout': 'लॉगआउट',
      'logoutSuccess': 'सफलतापूर्वक लॉगआउट हुआ',
      'actionCompleted': 'कार्य पूरा हुआ',
      'greetingProfile': 'हर दिन सीखते रहें',
      'appInfo': 'ऐप जानकारी',
      'version': 'संस्करण',
      'description': 'विवरण',
      'appDescription': 'ग्रामीण उपयोगकर्ताओं के लिए डिजिटल जागरूकता और सरकारी सेवाओं का ऐप',
      'settings': 'सेटिंग्स',
      'audioToggle': 'ऑडियो मार्गदर्शन',
      'progress': 'प्रगति',
      'userInfo': 'उपयोगकर्ता जानकारी',
      'audioOff': 'ऑडियो मार्गदर्शन अभी बंद है',
      'lessonsCount': '{count} पाठ',
      'servicesCount': '{count} सेवाएं',
      'questionsCount': '{count} प्रश्न',
      'mcqsCount': '{count} MCQs',
      'surveyProgress': 'सर्वे प्रगति',
      'latestSurveyCount': 'सेव किए गए जवाब: {count}',
      'languageUpdated': 'भाषा अपडेट हो गई',
      'audioPlaying': 'ऑडियो चल रहा है',
      'audioUnavailable': 'इस डिवाइस पर इस भाषा के लिए ऑडियो उपलब्ध नहीं है',
      'audioPaused': 'ऑडियो पॉज़ हुआ',
      'audioStopped': 'ऑडियो बंद हुआ',
      'langEnglish': 'अंग्रेजी',
      'langTelugu': 'तेलुगु',
      'langHindi': 'हिंदी',
      'welcomeHello': 'हेलो 👋',
      'dashboard': 'डैशबोर्ड',
      'homeRefreshed': 'होम अपडेट हो गया',
      'responses': 'जवाब',
      'ttsSetup': 'TTS सेटअप',
      'ttsSetupSubtitle': 'तेलुगु और हिंदी वॉइस डेटा इंस्टॉल करें',
      'checkTtsSupport': 'TTS सपोर्ट जांचें',
      'ttsSupportTitle': 'भाषा सपोर्ट',
      'ttsSupported': 'सपोर्टेड',
      'ttsNotSupported': 'सपोर्ट नहीं',
      'openDeviceSettings': 'डिवाइस सेटिंग्स में वॉइस पैक इंस्टॉल करें',
      'ttsStep1': 'Play Store से Speech Services by Google अपडेट करें।',
      'ttsStep2': 'Text-to-speech इंजन को Speech Services by Google चुनें।',
      'ttsStep3': 'तेलुगु (भारत) और हिंदी (भारत) वॉइस डेटा डाउनलोड करें।',
      'ttsStep4': 'ऐप दोबारा खोलकर ऑडियो चलाएं।',
    },
  };

  static String t(BuildContext context, String key) {
    final code = context.watch<AppLanguageProvider>().code;
    return texts[code]?[key] ?? texts['en']![key] ?? key;
  }

  static String byCode(String code, String key) => texts[code]?[key] ?? texts['en']![key] ?? key;

  static String tArgs(BuildContext context, String key, Map<String, String> args) {
    var text = t(context, key);
    args.forEach((argKey, value) {
      text = text.replaceAll('{$argKey}', value);
    });
    return text;
  }
}

class AudioService {
  AudioService._();
  static final AudioService _instance = AudioService._();
  factory AudioService() => _instance;

  final FlutterTts _tts = FlutterTts();
  bool _configured = false;

  Future<bool> speak(String text, String langCode) async {
    final normalized = _normalizeTextForTts(text, langCode);
    if (normalized.trim().isEmpty) return false;
    try {
      if (!_configured) {
        try {
          await _tts.awaitSpeakCompletion(true);
        } catch (_) {
          // Some engines do not support this configuration.
        }
        _configured = true;
      }
      await _tts.stop();
      final applied = await _applyLanguageAndVoice(langCode);
      if (!applied) return false;
      await _tts.setSpeechRate(0.38);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      return await _speakInChunks(normalized);
    } catch (_) {
      return false;
    }
  }

  Future<void> pause() async {
    try {
      await _tts.pause();
    } catch (_) {
      try {
        await _tts.stop();
      } catch (_) {}
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }

  List<String> _langCandidates(String code) {
    switch (code) {
      case 'te':
        return ['te-IN', 'te', 'te_IN'];
      case 'hi':
        return ['hi-IN', 'hi', 'hi_IN'];
      default:
        return ['en-IN', 'en', 'en_US'];
    }
  }

  Future<bool> _applyLanguageAndVoice(String code) async {
    final candidates = _langCandidates(code);

    for (final lang in candidates) {
      try {
        final result = await _tts.setLanguage(lang);
        if (_isSetSuccess(result)) {
          await _trySetMatchingVoice(lang);
          return true;
        }
      } catch (_) {
        // Try next fallback.
      }
    }

    return false;
  }

  Future<void> _trySetMatchingVoice(String langCode) async {
    try {
      final voices = await _tts.getVoices;
      if (voices is! List) return;
      final target = langCode.toLowerCase().replaceAll('_', '-');

      // Prefer exact locale match first for better pronunciation.
      for (final voice in voices) {
        if (voice is! Map) continue;
        final localeRaw = '${voice['locale'] ?? ''}'.toLowerCase().replaceAll('_', '-');
        if (localeRaw == target) {
          final name = voice['name'];
          if (name != null) {
            await _tts.setVoice({'name': '$name', 'locale': voice['locale'] ?? langCode});
          }
          return;
        }
      }

      // Fallback to same base language (te, hi, en).
      for (final voice in voices) {
        if (voice is! Map) continue;
        final localeRaw = '${voice['locale'] ?? ''}'.toLowerCase().replaceAll('_', '-');
        if (localeRaw.startsWith(target.split('-').first)) {
          final name = voice['name'];
          if (name != null) {
            await _tts.setVoice({'name': '$name', 'locale': voice['locale'] ?? langCode});
          }
          return;
        }
      }
    } catch (_) {
      // Voice selection is optional across devices.
    }
  }

  bool _isSetSuccess(dynamic result) {
    if (result == null) return true;
    if (result is int) return result == 1;
    if (result is bool) return result;
    if (result is String) {
      final v = result.toLowerCase();
      return v.contains('success') || v == '1' || v == 'ok' || v == 'true';
    }
    return false;
  }

  String _normalizeTextForTts(String input, String langCode) {
    var text = input
        .replaceAll('👋', '')
        .replaceAll('🔊', '')
        .replaceAll('&', ' and ')
        .replaceAll(RegExp(r'\s+'), ' ');

    // Improve pronunciation for mixed-language terms.
    if (langCode == 'te') {
      text = _replaceAllWord(text, 'UPI', 'యూపీఐ');
      text = _replaceAllWord(text, 'QR', 'క్యూ ఆర్');
      text = _replaceAllWord(text, 'PIN', 'పిన్');
      text = _replaceAllWord(text, 'OTP', 'ఓటీపీ');
      text = _replaceAllWord(text, 'SMS', 'ఎస్ఎంఎస్');
      text = _replaceAllWord(text, 'PhonePe', 'ఫోన్ పే');
      text = _replaceAllWord(text, 'GPay', 'జీ పే');
      text = _replaceAllWord(text, 'WhatsApp', 'వాట్సాప్');
      text = _replaceAllWord(text, 'Google Maps', 'గూగుల్ మ్యాప్స్');
      text = _replaceAllWord(text, 'CSC', 'సి ఎస్ సి');
      text = _replaceAllWord(text, 'PMAY', 'పీ ఎం ఏ వై');
    } else if (langCode == 'hi') {
      text = _replaceAllWord(text, 'UPI', 'यूपीआई');
      text = _replaceAllWord(text, 'QR', 'क्यू आर');
      text = _replaceAllWord(text, 'PIN', 'पिन');
      text = _replaceAllWord(text, 'OTP', 'ओटीपी');
      text = _replaceAllWord(text, 'SMS', 'एसएमएस');
      text = _replaceAllWord(text, 'PhonePe', 'फोनपे');
      text = _replaceAllWord(text, 'GPay', 'जीपे');
      text = _replaceAllWord(text, 'WhatsApp', 'व्हाट्सएप');
      text = _replaceAllWord(text, 'Google Maps', 'गूगल मैप्स');
      text = _replaceAllWord(text, 'CSC', 'सी एस सी');
      text = _replaceAllWord(text, 'PMAY', 'पी एम ए वाय');
    }

    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  String _replaceAllWord(String input, String word, String replacement) {
    return input.replaceAll(RegExp('\\b${RegExp.escape(word)}\\b', caseSensitive: false), replacement);
  }

  Future<bool> _speakInChunks(String text) async {
    final parts = text
        .split(RegExp(r'[.!?\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) return false;

    for (final part in parts) {
      final result = await _tts.speak(part);
      if (!_isSetSuccess(result)) {
        return false;
      }
    }
    return true;
  }

  Future<Map<String, bool>> checkLanguageSupport() async {
    Future<bool> check(String code) async {
      final candidates = _langCandidates(code);
      for (final lang in candidates) {
        try {
          final available = await _tts.isLanguageAvailable(lang);
          if (available == true) return true;
        } catch (_) {
          // ignore and try next
        }
      }
      return false;
    }

    return <String, bool>{
      'en': await check('en'),
      'te': await check('te'),
      'hi': await check('hi'),
    };
  }
}

class AppColors {
  static const primary = Color(0xFF5D64FF);
  static const accent = Color(0xFF8F44FD);
  static const bg = Color(0xFFF2F5FC);
  static const white = Colors.white;
}

class AppGradients {
  static const page = LinearGradient(
    colors: [Color(0xFF337BFF), Color(0xFF8E49FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const learning = LinearGradient(colors: [Color(0xFF55A5FF), Color(0xFF2979FF)]);
  static const gov = LinearGradient(colors: [Color(0xFF5DCB7A), Color(0xFF2E8B57)]);
  static const survey = LinearGradient(colors: [Color(0xFFFFB865), Color(0xFFF77F00)]);
  static const quiz = LinearGradient(colors: [Color(0xFFAC79FF), Color(0xFF6F3CFF)]);
}

class Spacing {
  static const x8 = 8.0;
  static const x16 = 16.0;
  static const x24 = 24.0;
}

void pushAnimated(BuildContext context, Widget child) {
  Navigator.of(context).push(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (context, animation, secondaryAnimation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0.08, 0), end: Offset.zero).animate(animation),
            child: child,
          ),
        );
      },
    ),
  );
}

class MobileLayout extends StatelessWidget {
  const MobileLayout({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class GradientScaffold extends StatelessWidget {
  const GradientScaffold({
    super.key,
    required this.body,
    this.appBar,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppGradients.page),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: appBar,
        body: SafeArea(
          child: Container(
            margin: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: body,
          ),
        ),
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class GradientCard extends StatelessWidget {
  const GradientCard({
    super.key,
    required this.child,
    required this.gradient,
    this.padding = const EdgeInsets.all(16),
    this.radius = 20,
  });

  final Widget child;
  final Gradient gradient;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class CustomText extends StatelessWidget {
  const CustomText(
    this.text, {
    super.key,
    this.size = 14,
    this.weight = FontWeight.w600,
    this.color,
    this.maxLines,
    this.overflow,
    this.align,
  });

  final String text;
  final double size;
  final FontWeight weight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: TextStyle(fontSize: size, fontWeight: weight, color: color),
    );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.gradient,
    this.icon,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onTap;
  final Gradient gradient;
  final IconData? icon;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: loading ? null : onTap,
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 14, offset: const Offset(0, 7)),
            ],
          ),
          child: Center(
            child: loading
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[Icon(icon, size: 20, color: Colors.white), const SizedBox(width: 8)],
                      Text(
                        label,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class AudioButton extends StatelessWidget {
  const AudioButton({super.key, required this.textToRead});
  final String textToRead;

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguageProvider>().code;
    final audioEnabled = context.watch<AppSettingsProvider>().audioEnabled;
    if (!audioEnabled) {
      return const SizedBox.shrink();
    }
    return Row(
      children: [
        Expanded(
          child: GradientButton(
            label: AppI18n.t(context, 'playAudio'),
            gradient: AppGradients.quiz,
            icon: Icons.volume_up_rounded,
            onTap: () async {
              final ok = await AudioService().speak(textToRead, lang);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ok ? AppI18n.t(context, 'audioPlaying') : AppI18n.t(context, 'audioUnavailable'),
                    ),
                  ),
                );
              }
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GradientButton(
            label: AppI18n.t(context, 'pause'),
            gradient: AppGradients.gov,
            icon: Icons.pause_rounded,
            onTap: () async {
              await AudioService().pause();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppI18n.t(context, 'audioPaused'))),
                );
              }
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GradientButton(
            label: AppI18n.t(context, 'stop'),
            gradient: AppGradients.survey,
            icon: Icons.stop_rounded,
            onTap: () async {
              await AudioService().stop();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppI18n.t(context, 'audioStopped'))),
                );
              }
            },
          ),
        ),
      ],
    );
  }
}

PreferredSizeWidget appBarWithLanguage(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
    actions: [
      IconButton(
        onPressed: () => showLanguageSheet(context),
        icon: const Icon(Icons.language_rounded),
      ),
      IconButton(
        onPressed: () => performLogout(context),
        icon: const Icon(Icons.logout_rounded),
      ),
    ],
  );
}

Future<void> performLogout(BuildContext context) async {
  final session = context.read<AppSessionProvider>();
  final progress = context.read<UserProgressProvider>();
  AudioService().stop();
  await session.logout();
  progress.reset();
  await SurveyStore.clear();
  if (!context.mounted) return;
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => const LoginLanguageScreen(showLogoutSnack: true)),
    (route) => false,
  );
}

void showLanguageSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<AppLanguageProvider>(
            builder: (context, lang, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'changeLanguage'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  _LanguageTile(code: 'en', label: AppI18n.t(context, 'langEnglish'), selected: lang.code == 'en'),
                  _LanguageTile(code: 'te', label: AppI18n.t(context, 'langTelugu'), selected: lang.code == 'te'),
                  _LanguageTile(code: 'hi', label: AppI18n.t(context, 'langHindi'), selected: lang.code == 'hi'),
                ],
              );
            },
          ),
        ),
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.code,
    required this.label,
    required this.selected,
  });

  final String code;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(selected ? Icons.check_circle_rounded : Icons.language_rounded),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      onTap: () async {
        await context.read<AppLanguageProvider>().setLanguage(code);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppI18n.t(context, 'languageUpdated'))),
          );
          Navigator.pop(context);
        }
      },
    );
  }
}

class TText {
  const TText(this.map);
  final Map<String, String> map;
  String get(BuildContext context) {
    final code = context.watch<AppLanguageProvider>().code;
    return map[code] ?? map['en'] ?? '';
  }

  String getByCode(String code) => map[code] ?? map['en'] ?? '';
}

class LessonContent {
  const LessonContent({
    required this.id,
    required this.title,
    required this.shortDesc,
    required this.steps,
    required this.imageUrl,
    required this.icon,
  });

  final String id;
  final TText title;
  final TText shortDesc;
  final List<TText> steps;
  final String imageUrl;
  final IconData icon;
}

class GovServiceContent {
  const GovServiceContent({
    required this.id,
    required this.title,
    required this.overview,
    required this.documents,
    required this.steps,
    required this.icon,
  });

  final String id;
  final TText title;
  final TText overview;
  final List<TText> documents;
  final List<TText> steps;
  final IconData icon;
}

class QuizItem {
  const QuizItem({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final TText question;
  final List<TText> options;
  final int correctIndex;
}

final lessons = <LessonContent>[
  LessonContent(
    id: 'whatsapp',
    title: const TText({'en': 'WhatsApp Basics', 'te': 'వాట్సాప్ ప్రాథమికాలు', 'hi': 'व्हाट्सएप बेसिक्स'}),
    shortDesc: const TText({
      'en': 'Chat, calls and safety tips.',
      'te': 'చాట్, కాల్స్ మరియు భద్రతా సూచనలు.',
      'hi': 'चैट, कॉल और सुरक्षा टिप्स।'
    }),
    steps: const [
      TText({'en': 'Open WhatsApp and select a contact.', 'te': 'వాట్సాప్ ఓపెన్ చేసి ఒక కాంటాక్ట్ ఎంచుకోండి.', 'hi': 'व्हाट्सएप खोलकर संपर्क चुनें।'}),
      TText({'en': 'Type message and tap send.', 'te': 'మెసేజ్ టైప్ చేసి పంపండి.', 'hi': 'संदेश लिखकर भेजें।'}),
      TText({'en': 'Use mic icon for voice message.', 'te': 'వాయిస్ మెసేజ్‌కు మైక్ ఐకాన్ ఉపయోగించండి.', 'hi': 'वॉयस मैसेज के लिए माइक आइकन उपयोग करें।'}),
      TText({'en': 'Never share OTP or PIN.', 'te': 'OTP లేదా PIN ఎప్పుడూ పంచుకోకండి.', 'hi': 'OTP या PIN कभी साझा न करें।'}),
    ],
    imageUrl: 'https://picsum.photos/seed/ws/700/360',
    icon: Icons.chat_bubble_rounded,
  ),
  LessonContent(
    id: 'upi',
    title: const TText({'en': 'UPI Payments', 'te': 'UPI చెల్లింపులు', 'hi': 'UPI भुगतान'}),
    shortDesc: const TText({'en': 'Pay safely with UPI apps.', 'te': 'UPI యాప్స్‌తో సురక్షిత చెల్లింపులు.', 'hi': 'UPI ऐप से सुरक्षित भुगतान।'}),
    steps: const [
      TText({'en': 'Open UPI app and tap pay.', 'te': 'UPI యాప్ ఓపెన్ చేసి పే నొక్కండి.', 'hi': 'UPI ऐप खोलकर पे पर टैप करें।'}),
      TText({'en': 'Scan QR or enter UPI ID.', 'te': 'QR స్కాన్ చేయండి లేదా UPI ID ఇవ్వండి.', 'hi': 'QR स्कैन करें या UPI ID दर्ज करें।'}),
      TText({'en': 'Verify recipient name.', 'te': 'గ్రహీత పేరును నిర్ధారించండి.', 'hi': 'प्राप्तकर्ता का नाम जांचें।'}),
      TText({'en': 'Enter PIN and confirm.', 'te': 'PIN నమోదు చేసి ధృవీకరించండి.', 'hi': 'PIN डालकर पुष्टि करें।'}),
    ],
    imageUrl: 'https://picsum.photos/seed/upi/700/360',
    icon: Icons.qr_code_scanner_rounded,
  ),
  LessonContent(
    id: 'maps',
    title: const TText({'en': 'Google Maps', 'te': 'గూగుల్ మ్యాప్స్', 'hi': 'गूगल मैप्स'}),
    shortDesc: const TText({'en': 'Find places and routes quickly.', 'te': 'స్థలాలు, మార్గాలు సులభంగా కనుగొనండి.', 'hi': 'स्थान और रास्ते जल्दी खोजें।'}),
    steps: const [
      TText({'en': 'Open maps app.', 'te': 'మ్యాప్స్ యాప్ ఓపెన్ చేయండి.', 'hi': 'मैप्स ऐप खोलें।'}),
      TText({'en': 'Search destination.', 'te': 'గమ్యస్థానం వెతకండి.', 'hi': 'गंतव्य खोजें।'}),
      TText({'en': 'Tap directions.', 'te': 'డైరెక్షన్స్ నొక్కండి.', 'hi': 'डायरेक्शन्स टैप करें।'}),
      TText({'en': 'Start navigation.', 'te': 'నావిగేషన్ ప్రారంభించండి.', 'hi': 'नेविगेशन शुरू करें।'}),
    ],
    imageUrl: 'https://picsum.photos/seed/maps/700/360',
    icon: Icons.map_rounded,
  ),
  LessonContent(
    id: 'sms',
    title: const TText({'en': 'SMS & Calls', 'te': 'SMS & కాల్స్', 'hi': 'SMS और कॉल्स'}),
    shortDesc: const TText({'en': 'Use phone communication basics.', 'te': 'ఫోన్ కమ్యూనికేషన్ ప్రాథమికాలు.', 'hi': 'फोन संचार की मूल बातें।'}),
    steps: const [
      TText({'en': 'Open Phone app.', 'te': 'ఫోన్ యాప్ ఓపెన్ చేయండి.', 'hi': 'फोन ऐप खोलें।'}),
      TText({'en': 'Dial number and call.', 'te': 'నంబర్ డయల్ చేసి కాల్ చేయండి.', 'hi': 'नंबर डायल कर कॉल करें।'}),
      TText({'en': 'Open Messages app.', 'te': 'మెసేజ్ యాప్ ఓపెన్ చేయండి.', 'hi': 'मैसेज ऐप खोलें।'}),
      TText({'en': 'Type and send SMS.', 'te': 'SMS టైప్ చేసి పంపండి.', 'hi': 'SMS लिखकर भेजें।'}),
    ],
    imageUrl: 'https://picsum.photos/seed/sms/700/360',
    icon: Icons.sms_rounded,
  ),
  LessonContent(
    id: 'apps',
    title: const TText({'en': 'App Installation', 'te': 'యాప్ ఇన్‌స్టాలేషన్', 'hi': 'ऐप इंस्टॉलेशन'}),
    shortDesc: const TText({'en': 'Install trusted apps from store.', 'te': 'స్టోర్ నుండి విశ్వసనీయ యాప్స్ ఇన్‌స్టాల్ చేయండి.', 'hi': 'स्टोर से भरोसेमंद ऐप इंस्टॉल करें।'}),
    steps: const [
      TText({'en': 'Open Play Store.', 'te': 'ప్లే స్టోర్ ఓపెన్ చేయండి.', 'hi': 'प्ले स्टोर खोलें।'}),
      TText({'en': 'Search app name.', 'te': 'యాప్ పేరు వెతకండి.', 'hi': 'ऐप का नाम खोजें।'}),
      TText({'en': 'Check rating and reviews.', 'te': 'రేటింగ్, రివ్యూలు చూడండి.', 'hi': 'रेटिंग और रिव्यू देखें।'}),
      TText({'en': 'Tap Install.', 'te': 'ఇన్‌స్టాల్ నొక్కండి.', 'hi': 'इंस्टॉल दबाएं।'}),
    ],
    imageUrl: 'https://picsum.photos/seed/apps/700/360',
    icon: Icons.download_rounded,
  ),
];

final govServices = <GovServiceContent>[
  GovServiceContent(
    id: 'ration',
    title: const TText({'en': 'Ration Card', 'te': 'రేషన్ కార్డ్', 'hi': 'राशन कार्ड'}),
    overview: const TText({
      'en': 'Provides subsidized food grains for eligible families.',
      'te': 'అర్హులైన కుటుంబాలకు సబ్సిడీ ఆహార ధాన్యాలు అందిస్తుంది.',
      'hi': 'योग्य परिवारों को सब्सिडी वाला राशन उपलब्ध कराता है।'
    }),
    documents: const [
      TText({'en': 'Aadhaar card', 'te': 'ఆధార్ కార్డ్', 'hi': 'आधार कार्ड'}),
      TText({'en': 'Address proof', 'te': 'చిరునామా రుజువు', 'hi': 'पते का प्रमाण'}),
      TText({'en': 'Income certificate', 'te': 'ఆదాయ ధృవీకరణ', 'hi': 'आय प्रमाण पत्र'}),
    ],
    steps: const [
      TText({'en': 'Visit MeeSeva/CSC center.', 'te': 'మీసేవా/CSC కేంద్రానికి వెళ్లండి.', 'hi': 'मीसेवा/CSC केंद्र जाएं।'}),
      TText({'en': 'Fill the form.', 'te': 'ఫారం నింపండి.', 'hi': 'फॉर्म भरें।'}),
      TText({'en': 'Submit documents.', 'te': 'పత్రాలు సమర్పించండి.', 'hi': 'दस्तावेज़ जमा करें।'}),
    ],
    icon: Icons.shopping_basket_rounded,
  ),
  GovServiceContent(
    id: 'aadhaar',
    title: const TText({'en': 'Aadhaar', 'te': 'ఆధార్', 'hi': 'आधार'}),
    overview: const TText({
      'en': 'Unique identity service by UIDAI.',
      'te': 'UIDAI అందించే ప్రత్యేక గుర్తింపు సేవ.',
      'hi': 'UIDAI द्वारा जारी विशिष्ट पहचान सेवा।'
    }),
    documents: const [
      TText({'en': 'Identity proof', 'te': 'గుర్తింపు రుజువు', 'hi': 'पहचान प्रमाण'}),
      TText({'en': 'Address proof', 'te': 'చిరునామా రుజువు', 'hi': 'पते का प्रमाण'}),
    ],
    steps: const [
      TText({'en': 'Book Aadhaar slot.', 'te': 'ఆధార్ స్లాట్ బుక్ చేయండి.', 'hi': 'आधार स्लॉट बुक करें।'}),
      TText({'en': 'Provide biometrics.', 'te': 'బయోమెట్రిక్స్ ఇవ్వండి.', 'hi': 'बायोमेट्रिक्स दें।'}),
      TText({'en': 'Collect acknowledgement.', 'te': 'అక్నాలెడ్జ్‌మెంట్ తీసుకోండి.', 'hi': 'रसीद प्राप्त करें।'}),
    ],
    icon: Icons.badge_rounded,
  ),
  GovServiceContent(
    id: 'pension',
    title: const TText({'en': 'Pension', 'te': 'పెన్షన్', 'hi': 'पेंशन'}),
    overview: const TText({
      'en': 'Financial support scheme for eligible citizens.',
      'te': 'అర్హులైన పౌరులకు ఆర్థిక సహాయక పథకం.',
      'hi': 'योग्य नागरिकों के लिए वित्तीय सहायता योजना।'
    }),
    documents: const [
      TText({'en': 'Aadhaar', 'te': 'ఆధార్', 'hi': 'आधार'}),
      TText({'en': 'Age proof', 'te': 'వయస్సు రుజువు', 'hi': 'आयु प्रमाण'}),
      TText({'en': 'Bank passbook', 'te': 'బ్యాంక్ పాస్‌బుక్', 'hi': 'बैंक पासबुक'}),
    ],
    steps: const [
      TText({'en': 'Check eligibility.', 'te': 'అర్హతను చూసుకోండి.', 'hi': 'पात्रता जांचें।'}),
      TText({'en': 'Submit application.', 'te': 'దరఖాస్తు సమర్పించండి.', 'hi': 'आवेदन जमा करें।'}),
      TText({'en': 'Receive pension in bank.', 'te': 'బ్యాంక్‌లో పెన్షన్ పొందండి.', 'hi': 'बैंक खाते में पेंशन प्राप्त करें।'}),
    ],
    icon: Icons.volunteer_activism_rounded,
  ),
  GovServiceContent(
    id: 'pmay',
    title: const TText({'en': 'PMAY', 'te': 'PMAY', 'hi': 'PMAY'}),
    overview: const TText({
      'en': 'Affordable housing scheme for families.',
      'te': 'కుటుంబాల కోసం చవక గృహ పథకం.',
      'hi': 'परिवारों के लिए किफायती आवास योजना।'
    }),
    documents: const [
      TText({'en': 'Aadhaar', 'te': 'ఆధార్', 'hi': 'आधार'}),
      TText({'en': 'Income proof', 'te': 'ఆదాయ రుజువు', 'hi': 'आय प्रमाण'}),
      TText({'en': 'Bank details', 'te': 'బ్యాంక్ వివరాలు', 'hi': 'बैंक विवरण'}),
    ],
    steps: const [
      TText({'en': 'Verify PMAY eligibility.', 'te': 'PMAY అర్హతను నిర్ధారించండి.', 'hi': 'PMAY पात्रता जांचें।'}),
      TText({'en': 'Apply online/CSC.', 'te': 'ఆన్‌లైన్/CSCలో దరఖాస్తు చేయండి.', 'hi': 'ऑनलाइन/CSC से आवेदन करें।'}),
      TText({'en': 'Wait for sanction.', 'te': 'మంజూరు కోసం వేచి ఉండండి.', 'hi': 'स्वीकृति का इंतजार करें।'}),
    ],
    icon: Icons.home_rounded,
  ),
];

final quizQuestions = <QuizItem>[
  QuizItem(
    question: const TText({
      'en': 'Which app is used for digital payments?',
      'te': 'డిజిటల్ చెల్లింపులకు ఏ యాప్ ఉపయోగిస్తారు?',
      'hi': 'डिजिटल भुगतान के लिए कौन-सा ऐप उपयोग होता है?'
    }),
    options: const [
      TText({'en': 'Calculator', 'te': 'క్యాలిక్యులేటర్', 'hi': 'कैलकुलेटर'}),
      TText({'en': 'UPI App', 'te': 'UPI యాప్', 'hi': 'UPI ऐप'}),
      TText({'en': 'Gallery', 'te': 'గ్యాలరీ', 'hi': 'गैलरी'}),
      TText({'en': 'Clock', 'te': 'గడియారం', 'hi': 'घड़ी'}),
    ],
    correctIndex: 1,
  ),
  QuizItem(
    question: const TText({
      'en': 'What should never be shared?',
      'te': 'ఏది ఎప్పుడూ పంచుకోకూడదు?',
      'hi': 'क्या कभी साझा नहीं करना चाहिए?'
    }),
    options: const [
      TText({'en': 'Village name', 'te': 'గ్రామం పేరు', 'hi': 'गांव का नाम'}),
      TText({'en': 'UPI PIN', 'te': 'UPI PIN', 'hi': 'UPI PIN'}),
      TText({'en': 'Phone color', 'te': 'ఫోన్ రంగు', 'hi': 'फोन का रंग'}),
      TText({'en': 'Wallpaper', 'te': 'వాల్‌పేపర్', 'hi': 'वॉलपेपर'}),
    ],
    correctIndex: 1,
  ),
  QuizItem(
    question: const TText({
      'en': 'Where should you install apps from?',
      'te': 'యాప్స్ ఎక్కడి నుండి ఇన్‌స్టాల్ చేయాలి?',
      'hi': 'ऐप्स कहाँ से इंस्टॉल करने चाहिए?'
    }),
    options: const [
      TText({'en': 'Unknown links', 'te': 'తెలియని లింకులు', 'hi': 'अज्ञात लिंक'}),
      TText({'en': 'Play Store', 'te': 'ప్లే స్టోర్', 'hi': 'प्ले स्टोर'}),
      TText({'en': 'Spam message', 'te': 'స్పామ్ సందేశం', 'hi': 'स्पैम संदेश'}),
      TText({'en': 'Random site', 'te': 'యాదృచ్ఛిక సైట్', 'hi': 'रैंडम साइट'}),
    ],
    correctIndex: 1,
  ),
  QuizItem(
    question: const TText({
      'en': 'Google Maps is useful for?',
      'te': 'గూగుల్ మ్యాప్స్ ఏ పనికి ఉపయోగం?',
      'hi': 'गूगल मैप्स किस काम आता है?'
    }),
    options: const [
      TText({'en': 'Route navigation', 'te': 'మార్గ నావిగేషన్', 'hi': 'रूट नेविगेशन'}),
      TText({'en': 'Editing photos', 'te': 'ఫోటో ఎడిటింగ్', 'hi': 'फोटो एडिटिंग'}),
      TText({'en': 'Music play', 'te': 'సంగీతం ప్లే', 'hi': 'संगीत चलाना'}),
      TText({'en': 'Games only', 'te': 'గేమ్స్ మాత్రమే', 'hi': 'सिर्फ गेम्स'}),
    ],
    correctIndex: 0,
  ),
  QuizItem(
    question: const TText({
      'en': 'Best place for service applications?',
      'te': 'సేవల దరఖాస్తులకు మంచి స్థలం ఏది?',
      'hi': 'सेवा आवेदन के लिए सबसे सही स्थान कौन-सा है?'
    }),
    options: const [
      TText({'en': 'Official portal / CSC', 'te': 'అధికారిక పోర్టల్ / CSC', 'hi': 'आधिकारिक पोर्टल / CSC'}),
      TText({'en': 'Unknown agent', 'te': 'తెలియని ఏజెంట్', 'hi': 'अज्ञात एजेंट'}),
      TText({'en': 'Spam link', 'te': 'స్పామ్ లింక్', 'hi': 'स्पैम लिंक'}),
      TText({'en': 'Forwarded message', 'te': 'ఫార్వర్డ్ మెసేజ్', 'hi': 'फॉरवर्ड मैसेज'}),
    ],
    correctIndex: 0,
  ),
];

class LoginLanguageScreen extends StatefulWidget {
  const LoginLanguageScreen({super.key, this.showLogoutSnack = false});
  final bool showLogoutSnack;

  @override
  State<LoginLanguageScreen> createState() => _LoginLanguageScreenState();
}

class _LoginLanguageScreenState extends State<LoginLanguageScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.showLogoutSnack) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppI18n.t(context, 'logoutSuccess'))),
        );
      });
    }
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguageProvider>();
    return Container(
      decoration: const BoxDecoration(gradient: AppGradients.page),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: MobileLayout(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(44),
                ),
                child: const Icon(Icons.school_rounded, size: 46, color: AppColors.primary),
              ),
              const SizedBox(height: 12),
              Text(
                AppI18n.t(context, 'appName'),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 28),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(AppI18n.t(context, 'welcomeBack'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 22)),
                    const SizedBox(height: 4),
                    Text(AppI18n.t(context, 'loginToContinue'), style: TextStyle(color: Colors.white.withValues(alpha: 0.9))),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: lang.code,
                          icon: const Icon(Icons.language_rounded),
                          isExpanded: true,
                          onChanged: (v) {
                            if (v != null) {
                              context.read<AppLanguageProvider>().setLanguage(v);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(AppI18n.t(context, 'languageUpdated'))),
                              );
                            }
                          },
                          items: [
                            DropdownMenuItem(value: 'en', child: Text(AppI18n.t(context, 'langEnglish'))),
                            DropdownMenuItem(value: 'te', child: Text(AppI18n.t(context, 'langTelugu'))),
                            DropdownMenuItem(value: 'hi', child: Text(AppI18n.t(context, 'langHindi'))),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: emailCtrl,
                      decoration: InputDecoration(
                        hintText: AppI18n.t(context, 'email'),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.95),
                        prefixIcon: const Icon(Icons.mail_outline_rounded),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: AppI18n.t(context, 'password'),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.95),
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: 14),
                    GradientButton(
                      label: AppI18n.t(context, 'login'),
                      gradient: AppGradients.learning,
                      loading: loading,
                      onTap: () async {
                        final session = context.read<AppSessionProvider>();
                        setState(() => loading = true);
                        await Future.delayed(const Duration(milliseconds: 600));
                        if (!context.mounted) return;
                        await session.login();
                        if (!context.mounted) return;
                        setState(() => loading = false);
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                      },
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () async {
                        await context.read<AppSessionProvider>().login();
                        if (!context.mounted) return;
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                      },
                      child: Text(
                        AppI18n.t(context, 'continueGuest'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum AppModule { learning, services, survey, quiz, profile }

Route<void> moduleRoute(AppModule module) {
  Widget page;
  switch (module) {
    case AppModule.learning:
      page = const DigitalLearningScreen();
      break;
    case AppModule.services:
      page = const GovernmentServicesScreen();
      break;
    case AppModule.survey:
      page = const SurveyScreen();
      break;
    case AppModule.quiz:
      page = const QuizScreen();
      break;
    case AppModule.profile:
      page = const ProfileScreen();
      break;
  }
  return PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0.08, 0), end: Offset.zero).animate(animation),
        child: page,
      ),
    ),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final tiles = [
      (
        module: AppModule.learning,
        title: AppI18n.t(context, 'digitalLearning'),
        subtitle: AppI18n.tArgs(context, 'lessonsCount', {'count': '${lessons.length}'}),
        icon: Icons.menu_book_rounded,
        gradient: AppGradients.learning,
      ),
      (
        module: AppModule.services,
        title: AppI18n.t(context, 'govServices'),
        subtitle: AppI18n.tArgs(context, 'servicesCount', {'count': '${govServices.length}'}),
        icon: Icons.account_balance_rounded,
        gradient: AppGradients.gov,
      ),
      (
        module: AppModule.survey,
        title: AppI18n.t(context, 'survey'),
        subtitle: AppI18n.tArgs(context, 'questionsCount', {'count': '4'}),
        icon: Icons.assignment_rounded,
        gradient: AppGradients.survey,
      ),
      (
        module: AppModule.quiz,
        title: AppI18n.t(context, 'quiz'),
        subtitle: AppI18n.tArgs(context, 'mcqsCount', {'count': '${quizQuestions.length}'}),
        icon: Icons.quiz_rounded,
        gradient: AppGradients.quiz,
      ),
    ].where((e) => query.isEmpty || e.title.toLowerCase().contains(query.toLowerCase())).toList();

    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'appName')),
      body: MobileLayout(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.delayed(const Duration(milliseconds: 500));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(AppI18n.t(context, 'homeRefreshed'))),
              );
            }
          },
          child: ListView(
            children: [
            Text(
              AppI18n.t(context, 'welcomeHello'),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              AppI18n.t(context, 'learnToday'),
              style: TextStyle(fontSize: 14, color: Colors.black.withValues(alpha: 0.65), fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: AppI18n.t(context, 'searchHint'),
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            Text(AppI18n.t(context, 'learningModules'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: tiles.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final t = tiles[i];
                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.push(context, moduleRoute(t.module)),
                    child: SizedBox(
                      width: 180,
                      child: GradientCard(
                        gradient: t.gradient,
                        padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(t.icon, color: Colors.white, size: 32),
                          CustomText(
                            t.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            size: 16,
                            weight: FontWeight.w800,
                            color: Colors.white,
                          ),
                          CustomText(
                            t.subtitle,
                            color: Colors.white.withValues(alpha: 0.92),
                          ),
                        ],
                      ),
                    ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(AppI18n.t(context, 'quickActions'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            CustomCard(
              child: Column(
                children: [
                  _QuickActionTile(
                    icon: Icons.menu_book_rounded,
                    title: AppI18n.t(context, 'digitalLearning'),
                    onTap: () => Navigator.push(context, moduleRoute(AppModule.learning)),
                  ),
                  _QuickActionTile(
                    icon: Icons.account_balance_rounded,
                    title: AppI18n.t(context, 'govServices'),
                    onTap: () => Navigator.push(context, moduleRoute(AppModule.services)),
                  ),
                  _QuickActionTile(
                    icon: Icons.assignment_rounded,
                    title: AppI18n.t(context, 'survey'),
                    onTap: () => Navigator.push(context, moduleRoute(AppModule.survey)),
                  ),
                  _QuickActionTile(
                    icon: Icons.quiz_rounded,
                    title: AppI18n.t(context, 'quiz'),
                    onTap: () => Navigator.push(context, moduleRoute(AppModule.quiz)),
                  ),
                  _QuickActionTile(
                    icon: Icons.person_rounded,
                    title: AppI18n.t(context, 'profile'),
                    onTap: () => Navigator.push(context, moduleRoute(AppModule.profile)),
                  ),
                ],
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}

class DigitalLearningScreen extends StatelessWidget {
  const DigitalLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'digitalLearning')),
      body: MobileLayout(
        child: ListView.separated(
          itemCount: lessons.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final l = lessons[index];
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => pushAnimated(context, LessonDetailScreen(lesson: l)),
              child: CustomCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        l.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey.shade200,
                          child: Icon(l.icon),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.title.get(context), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(
                            l.shortDesc.get(context),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.black.withValues(alpha: 0.65), fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({super.key, required this.lesson});
  final LessonContent lesson;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final readText = [
      lesson.title.get(context),
      lesson.shortDesc.get(context),
      ...lesson.steps.map((e) => e.get(context)),
    ].join('. ');
    final completed = context.watch<UserProgressProvider>().completedLessonIds.contains(lesson.id);

    return GradientScaffold(
      appBar: appBarWithLanguage(context, lesson.title.get(context)),
      body: MobileLayout(
        child: ListView(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                lesson.imageUrl,
                height: 210,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 210,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image_rounded, size: 52),
                ),
              ),
            ),
            const SizedBox(height: 14),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lesson.shortDesc.get(context), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  ...lesson.steps.map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 3),
                            child: Icon(Icons.brightness_1_rounded, size: 9, color: AppColors.primary),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(s.get(context), style: const TextStyle(fontWeight: FontWeight.w600))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AudioButton(textToRead: readText),
            const SizedBox(height: 12),
            GradientButton(
              label: completed ? AppI18n.t(context, 'completed') : AppI18n.t(context, 'markComplete'),
              icon: completed ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
              loading: loading,
              gradient: AppGradients.learning,
              onTap: () async {
                setState(() => loading = true);
                await Future.delayed(const Duration(milliseconds: 500));
                if (!context.mounted) return;
                context.read<UserProgressProvider>().markLesson(lesson.id);
                setState(() => loading = false);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppI18n.t(context, 'lessonCompleted'))));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class GovernmentServicesScreen extends StatelessWidget {
  const GovernmentServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'govServices')),
      body: MobileLayout(
        child: ListView.separated(
          itemCount: govServices.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final s = govServices[index];
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => pushAnimated(context, GovernmentServiceDetailScreen(service: s)),
              child: CustomCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                    child: Icon(s.icon, color: AppColors.primary),
                  ),
                  title: Text(s.title.get(context), style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(s.overview.get(context), maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class GovernmentServiceDetailScreen extends StatelessWidget {
  const GovernmentServiceDetailScreen({super.key, required this.service});
  final GovServiceContent service;

  @override
  Widget build(BuildContext context) {
    final readText = [
      service.title.get(context),
      service.overview.get(context),
      ...service.documents.map((e) => e.get(context)),
      ...service.steps.map((e) => e.get(context)),
    ].join('. ');
    return GradientScaffold(
      appBar: appBarWithLanguage(context, service.title.get(context)),
      body: MobileLayout(
        child: ListView(
          children: [
            _SectionCard(
              title: AppI18n.t(context, 'overview'),
              child: Text(service.overview.get(context), style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              title: AppI18n.t(context, 'documents'),
              child: Column(
                children: service.documents
                    .map((d) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.description_rounded),
                          title: Text(d.get(context)),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              title: AppI18n.t(context, 'steps'),
              child: Column(
                children: service.steps
                    .asMap()
                    .entries
                    .map((e) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(radius: 12, child: Text('${e.key + 1}', style: const TextStyle(fontSize: 11))),
                              const SizedBox(width: 10),
                              Expanded(child: Text(e.value.get(context))),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            AudioButton(textToRead: readText),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class SurveyStore {
  static const _surveyKey = 'survey_responses_v1';
  static final List<Map<String, dynamic>> data = [];

  static Future<void> load() async {
    final pref = await SharedPreferences.getInstance();
    final raw = pref.getStringList(_surveyKey) ?? <String>[];
    data
      ..clear()
      ..addAll(
        raw.map<Map<String, dynamic>>((e) {
          final parts = e.split('|');
          return <String, dynamic>{
            'smartphone': parts.isNotEmpty ? parts[0] : '',
            'internet': parts.length > 1 ? parts[1] : '',
            'upi': parts.length > 2 ? parts[2] : '',
            'knowsSchemes': parts.length > 3 ? parts[3] == '1' : false,
            'createdAt': parts.length > 4 ? parts[4] : '',
          };
        }),
      );
  }

  static Future<void> add(Map<String, dynamic> response) async {
    data.add(response);
    await _save();
  }

  static Future<void> clear() async {
    data.clear();
    await _save();
  }

  static Future<void> _save() async {
    final pref = await SharedPreferences.getInstance();
    final encoded = data
        .map(
          (e) => '${e['smartphone']}|${e['internet']}|${e['upi']}|'
              '${(e['knowsSchemes'] as bool) ? '1' : '0'}|${e['createdAt']}',
        )
        .toList();
    await pref.setStringList(_surveyKey, encoded);
  }
}

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  String? smartphone;
  String? internet;
  String? upi;
  bool knowsSchemes = false;
  bool loading = false;

  double get progress {
    int done = 0;
    if (smartphone != null) done++;
    if (internet != null) done++;
    if (upi != null) done++;
    if (knowsSchemes) done++;
    return done / 4;
  }

  Future<void> submit() async {
    if (smartphone == null || internet == null || upi == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppI18n.t(context, 'requiredAnswers'))));
      return;
    }
    setState(() => loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    await SurveyStore.add({
      'smartphone': smartphone,
      'internet': internet,
      'upi': upi,
      'knowsSchemes': knowsSchemes,
      'createdAt': DateTime.now().toIso8601String(),
    });
    if (!mounted) return;
    setState(() {
      loading = false;
      smartphone = null;
      internet = null;
      upi = null;
      knowsSchemes = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppI18n.t(context, 'surveySubmitted'))));
  }

  @override
  Widget build(BuildContext context) {
    final readText = [
      AppI18n.t(context, 'smartphoneQ'),
      AppI18n.t(context, 'internetQ'),
      AppI18n.t(context, 'upiQ'),
      AppI18n.t(context, 'schemeQ'),
    ].join('. ');

    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'survey')),
      body: MobileLayout(
        child: ListView(
          children: [
            LinearProgressIndicator(value: progress, minHeight: 10, borderRadius: BorderRadius.circular(999)),
            const SizedBox(height: 12),
            Text(
              AppI18n.t(context, 'surveyProgress'),
              style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black.withValues(alpha: 0.65)),
            ),
            const SizedBox(height: 6),
            Text(
              AppI18n.tArgs(context, 'latestSurveyCount', {'count': '${SurveyStore.data.length}'}),
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black.withValues(alpha: 0.6)),
            ),
            const SizedBox(height: 12),
            AudioButton(textToRead: readText),
            const SizedBox(height: 12),
            _questionCard(
              context,
              AppI18n.t(context, 'smartphoneQ'),
              Icons.phone_android_rounded,
              smartphone,
              (v) => setState(() => smartphone = v),
            ),
            const SizedBox(height: 10),
            _questionCard(
              context,
              AppI18n.t(context, 'internetQ'),
              Icons.wifi_rounded,
              internet,
              (v) => setState(() => internet = v),
            ),
            const SizedBox(height: 10),
            _questionCard(
              context,
              AppI18n.t(context, 'upiQ'),
              Icons.account_balance_wallet_rounded,
              upi,
              (v) => setState(() => upi = v),
            ),
            const SizedBox(height: 10),
            CustomCard(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(AppI18n.t(context, 'schemeQ'), style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(AppI18n.t(context, 'yes')),
                value: knowsSchemes,
                onChanged: (v) => setState(() => knowsSchemes = v ?? false),
              ),
            ),
            const SizedBox(height: 12),
            GradientButton(
              label: AppI18n.t(context, 'submitSurvey'),
              onTap: submit,
              loading: loading,
              gradient: AppGradients.survey,
              icon: Icons.send_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _questionCard(
    BuildContext context,
    String question,
    IconData icon,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(child: Text(question, style: const TextStyle(fontWeight: FontWeight.w800))),
            ],
          ),
          const SizedBox(height: 8),
          RadioGroup<String>(
            groupValue: value,
            onChanged: onChanged,
            child: Column(
              children: [
                RadioListTile<String>(value: 'yes', title: Text(AppI18n.t(context, 'yes'))),
                RadioListTile<String>(value: 'no', title: Text(AppI18n.t(context, 'no'))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;
  int? selected;

  bool get isLast => index == quizQuestions.length - 1;

  void next() {
    if (selected == null) return;
    if (selected == quizQuestions[index].correctIndex) score++;
    if (isLast) {
      context.read<UserProgressProvider>().saveQuizScore(score);
      pushAnimated(context, QuizResultScreen(score: score, total: quizQuestions.length));
      return;
    }
    setState(() {
      index++;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = quizQuestions[index];
    final readText = [q.question.get(context), ...q.options.map((o) => o.get(context))].join('. ');
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'quiz')),
      body: MobileLayout(
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (index + 1) / quizQuestions.length,
              minHeight: 10,
              borderRadius: BorderRadius.circular(999),
            ),
            const SizedBox(height: 12),
            AudioButton(textToRead: readText),
            const SizedBox(height: 12),
            Expanded(
              child: CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppI18n.t(context, 'question')} ${index + 1} ${AppI18n.t(context, 'of')} ${quizQuestions.length}',
                      style: TextStyle(color: Colors.black.withValues(alpha: 0.65), fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    Text(q.question.get(context), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 10),
                    RadioGroup<int>(
                      groupValue: selected,
                      onChanged: (v) => setState(() => selected = v),
                      child: Column(
                        children: q.options
                            .asMap()
                            .entries
                            .map((e) => RadioListTile<int>(value: e.key, title: Text(e.value.get(context))))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            GradientButton(
              label: isLast ? AppI18n.t(context, 'submitQuiz') : AppI18n.t(context, 'next'),
              gradient: AppGradients.quiz,
              onTap: selected == null ? null : next,
              icon: isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, required this.score, required this.total});
  final int score;
  final int total;

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'quiz')),
      body: MobileLayout(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomCard(
              child: Column(
                children: [
                  const Icon(Icons.emoji_events_rounded, color: Color(0xFFFF9800), size: 62),
                  const SizedBox(height: 10),
                  Text(
                    '${AppI18n.t(context, 'yourScore')}: $score / $total',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            GradientButton(
              label: AppI18n.t(context, 'restartQuiz'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
                pushAnimated(context, const QuizScreen());
              },
              gradient: AppGradients.quiz,
              icon: Icons.refresh_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<UserProgressProvider>();
    final completed = progress.completedLessonIds.length;
    final settings = context.watch<AppSettingsProvider>();
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'profile')),
      body: MobileLayout(
        child: ListView(
          children: [
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'userInfo'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const CircleAvatar(radius: 30, child: Icon(Icons.person_rounded, size: 32)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AppI18n.t(context, 'userName'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                            const SizedBox(height: 2),
                            Text(AppI18n.t(context, 'greetingProfile'),
                                style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black.withValues(alpha: 0.65))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'appInfo'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.apps_rounded),
                    title: Text(AppI18n.t(context, 'appName')),
                    subtitle: Text('${AppI18n.t(context, 'version')}: 1.0.0'),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.info_outline_rounded),
                    title: Text(AppI18n.t(context, 'description')),
                    subtitle: Text(AppI18n.t(context, 'appDescription')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'settings'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.language_rounded),
                    title: Text(AppI18n.t(context, 'changeLanguage')),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => showLanguageSheet(context),
                  ),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    secondary: const Icon(Icons.volume_up_rounded),
                    title: Text(AppI18n.t(context, 'audioToggle')),
                    value: settings.audioEnabled,
                    onChanged: (v) => context.read<AppSettingsProvider>().setAudioEnabled(v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'progress'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.check_circle_rounded, color: Colors.green),
                    title: Text(AppI18n.t(context, 'completedLessons')),
                    trailing: Text('$completed/${lessons.length}', style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.emoji_events_rounded, color: Colors.orange),
                    title: Text(AppI18n.t(context, 'yourScore')),
                    trailing: Text('${progress.quizBest}/${quizQuestions.length}', style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            GradientButton(
              label: '🌐 ${AppI18n.t(context, 'changeLanguage')}',
              onTap: () => showLanguageSheet(context),
              gradient: AppGradients.page,
              icon: Icons.language_rounded,
            ),
            const SizedBox(height: 10),
            GradientButton(
              label: AppI18n.t(context, 'logout'),
              onTap: () => performLogout(context),
              gradient: AppGradients.quiz,
              icon: Icons.logout_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class TtsSetupScreen extends StatefulWidget {
  const TtsSetupScreen({super.key});

  @override
  State<TtsSetupScreen> createState() => _TtsSetupScreenState();
}

class _TtsSetupScreenState extends State<TtsSetupScreen> {
  bool loading = false;
  Map<String, bool>? support;

  Future<void> _checkSupport() async {
    setState(() => loading = true);
    final result = await AudioService().checkLanguageSupport();
    if (!mounted) return;
    setState(() {
      support = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: appBarWithLanguage(context, AppI18n.t(context, 'ttsSetup')),
      body: MobileLayout(
        child: ListView(
          children: [
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppI18n.t(context, 'ttsSetupSubtitle'), style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  _StepItem(text: AppI18n.t(context, 'ttsStep1')),
                  _StepItem(text: AppI18n.t(context, 'ttsStep2')),
                  _StepItem(text: AppI18n.t(context, 'ttsStep3')),
                  _StepItem(text: AppI18n.t(context, 'ttsStep4')),
                  const SizedBox(height: 6),
                  Text(
                    AppI18n.t(context, 'openDeviceSettings'),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GradientButton(
              label: AppI18n.t(context, 'checkTtsSupport'),
              onTap: _checkSupport,
              loading: loading,
              gradient: AppGradients.quiz,
              icon: Icons.check_circle_outline_rounded,
            ),
            if (support != null) ...[
              const SizedBox(height: 12),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppI18n.t(context, 'ttsSupportTitle'), style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                    const SizedBox(height: 8),
                    _SupportRow(label: AppI18n.t(context, 'langEnglish'), ok: support!['en'] ?? false),
                    _SupportRow(label: AppI18n.t(context, 'langTelugu'), ok: support!['te'] ?? false),
                    _SupportRow(label: AppI18n.t(context, 'langHindi'), ok: support!['hi'] ?? false),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  const _StepItem({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(Icons.brightness_1_rounded, size: 8, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

class _SupportRow extends StatelessWidget {
  const _SupportRow({required this.label, required this.ok});
  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
        color: ok ? Colors.green : Colors.redAccent,
      ),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(ok ? AppI18n.t(context, 'ttsSupported') : AppI18n.t(context, 'ttsNotSupported')),
    );
  }
}