import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'locale_utils.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    final value = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(value != null, 'AppLocalizations not found in context');
    return value!;
  }

  static const _strings = <String, Map<String, String>>{
    'en': {
      'app_name': 'GramaSathi',
      'select_language': 'Select Language',
      'continue': 'Continue',
      'login': 'Login',
      'signup': 'Sign up',
      'email': 'Email',
      'password': 'Password',
      'or': 'OR',
      'google_sign_in': 'Continue with Google',
      'logout': 'Logout',
      'search': 'Search',
      'digital_learning': 'Digital Learning',
      'government_services': 'Government Services',
      'survey': 'Survey',
      'quiz': 'Quiz',
      'profile': 'Profile',
      'lessons': 'Lessons',
      'services': 'Services',
      'start': 'Start',
      'submit': 'Submit',
      'next': 'Next',
      'finish': 'Finish',
      'score': 'Score',
      'your_progress': 'Your progress',
      'change_language': 'Change language',
      'audio_guidance': 'Audio guidance',
      'sync': 'Sync',
      'sync_now': 'Sync now',
      'synced': 'Synced',
      'pending': 'Pending',
      'offline_mode': 'Offline mode',
      'firebase_not_configured': 'Firebase not configured. Running in offline mode.',
      'error_generic': 'Something went wrong. Please try again.',
      'required': 'Required',
      'invalid_email': 'Enter a valid email',
      'weak_password': 'Password must be at least 6 characters',
      'already_have_account': 'Already have an account?',
      'dont_have_account': 'Don’t have an account?',
      'create_account': 'Create account',
      'sign_in': 'Sign in',
      'welcome': 'Welcome',
      'learn_and_access': 'Learn digital skills and access services easily.',
      'lesson_audio': 'Listen',
      'documents_required': 'Required documents',
      'steps_to_apply': 'Steps to apply',
      'quiz_complete': 'Quiz complete',
      'view_results': 'View results',
      'survey_thanks': 'Thanks! Your response is saved.',
    },
    'te': {
      'app_name': 'గ్రామసాథి',
      'select_language': 'భాషను ఎంచుకోండి',
      'continue': 'కొనసాగించండి',
      'login': 'లాగిన్',
      'signup': 'సైన్ అప్',
      'email': 'ఈమెయిల్',
      'password': 'పాస్‌వర్డ్',
      'or': 'లేదా',
      'google_sign_in': 'గూగుల్‌తో కొనసాగించండి',
      'logout': 'లాగౌట్',
      'search': 'వెతకండి',
      'digital_learning': 'డిజిటల్ లెర్నింగ్',
      'government_services': 'ప్రభుత్వ సేవలు',
      'survey': 'సర్వే',
      'quiz': 'క్విజ్',
      'profile': 'ప్రొఫైల్',
      'lessons': 'పాఠాలు',
      'services': 'సేవలు',
      'start': 'ప్రారంభించండి',
      'submit': 'సబ్మిట్',
      'next': 'తరువాత',
      'finish': 'ముగించండి',
      'score': 'స్కోర్',
      'your_progress': 'మీ ప్రోగ్రెస్',
      'change_language': 'భాష మార్చండి',
      'audio_guidance': 'ఆడియో మార్గదర్శకం',
      'sync': 'సింక్',
      'sync_now': 'ఇప్పుడే సింక్',
      'synced': 'సింక్ అయింది',
      'pending': 'పెండింగ్',
      'offline_mode': 'ఆఫ్‌లైన్ మోడ్',
      'firebase_not_configured': 'Firebase సెటప్ కాలేదు. ఆఫ్‌లైన్ మోడ్‌లో నడుస్తోంది.',
      'error_generic': 'ఏదో సమస్య. మళ్లీ ప్రయత్నించండి.',
      'required': 'అవసరం',
      'invalid_email': 'సరైన ఈమెయిల్ ఇవ్వండి',
      'weak_password': 'పాస్‌వర్డ్ కనీసం 6 అక్షరాలు ఉండాలి',
      'already_have_account': 'ఖాతా ఉందా?',
      'dont_have_account': 'ఖాతా లేదా?',
      'create_account': 'ఖాతా సృష్టించండి',
      'sign_in': 'సైన్ ఇన్',
      'welcome': 'స్వాగతం',
      'learn_and_access': 'డిజిటల్ నైపుణ్యాలు నేర్చుకుని సేవలను సులభంగా పొందండి.',
      'lesson_audio': 'వినండి',
      'documents_required': 'అవసరమైన పత్రాలు',
      'steps_to_apply': 'దరఖాస్తు విధానం',
      'quiz_complete': 'క్విజ్ పూర్తయ్యింది',
      'view_results': 'ఫలితాలు చూడండి',
      'survey_thanks': 'ధన్యవాదాలు! మీ సమాధానం సేవ్ అయింది.',
    },
    'hi': {
      'app_name': 'ग्रामसाथी',
      'select_language': 'भाषा चुनें',
      'continue': 'जारी रखें',
      'login': 'लॉगिन',
      'signup': 'साइन अप',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'or': 'या',
      'google_sign_in': 'Google के साथ जारी रखें',
      'logout': 'लॉगआउट',
      'search': 'खोजें',
      'digital_learning': 'डिजिटल सीख',
      'government_services': 'सरकारी सेवाएँ',
      'survey': 'सर्वे',
      'quiz': 'क्विज़',
      'profile': 'प्रोफ़ाइल',
      'lessons': 'पाठ',
      'services': 'सेवाएँ',
      'start': 'शुरू करें',
      'submit': 'सबमिट',
      'next': 'अगला',
      'finish': 'समाप्त',
      'score': 'स्कोर',
      'your_progress': 'आपकी प्रगति',
      'change_language': 'भाषा बदलें',
      'audio_guidance': 'ऑडियो गाइड',
      'sync': 'सिंक',
      'sync_now': 'अभी सिंक करें',
      'synced': 'सिंक हो गया',
      'pending': 'लंबित',
      'offline_mode': 'ऑफ़लाइन मोड',
      'firebase_not_configured': 'Firebase सेटअप नहीं है। ऑफ़लाइन मोड में चल रहा है।',
      'error_generic': 'कुछ गलत हुआ। फिर से प्रयास करें।',
      'required': 'आवश्यक',
      'invalid_email': 'मान्य ईमेल डालें',
      'weak_password': 'पासवर्ड कम से कम 6 अक्षर का होना चाहिए',
      'already_have_account': 'पहले से अकाउंट है?',
      'dont_have_account': 'अकाउंट नहीं है?',
      'create_account': 'अकाउंट बनाएं',
      'sign_in': 'साइन इन',
      'welcome': 'स्वागत है',
      'learn_and_access': 'डिजिटल कौशल सीखें और सेवाओं तक आसानी से पहुँचें।',
      'lesson_audio': 'सुनें',
      'documents_required': 'आवश्यक दस्तावेज़',
      'steps_to_apply': 'आवेदन के चरण',
      'quiz_complete': 'क्विज़ पूरा हुआ',
      'view_results': 'परिणाम देखें',
      'survey_thanks': 'धन्यवाद! आपका उत्तर सेव हो गया।',
    },
  };

  String tr(String key) {
    final lang = locale.languageCode;
    final value = _strings[lang]?[key] ?? _strings['en']![key];
    return value ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      LocaleUtils.supportedLocales.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture(AppLocalizations(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}

