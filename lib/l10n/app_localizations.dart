import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = {
    'en': {
      'home': 'Home',
      'scan_leaf': 'Scan Leaf',
      'chatbot': 'ChatBot',
      'settings': 'Settings',
      'select_language': 'Select Language',
      'app_settings': 'App Settings',
      'scan_instructions': 'Take or select a photo of a leaf to analyze',
      'chat_placeholder': 'Ask about the detected disease...',
      'analyzing': 'Analyzing leaf...',
      'no_disease': 'No disease detected',
      'confidence': 'Confidence',
      'take_photo': 'Take Photo',
      'select_photo': 'Select Photo',
      'error_analyzing': 'Error analyzing image: ',
      'error_chatbot': 'Error getting response: ',
      'healthy': 'Healthy',
      'powdery_mildew': 'Powdery Mildew',
      'leaf_spot': 'Leaf Spot',
      'leaf_blight': 'Leaf Blight',
      'leaf_rust': 'Leaf Rust',
    },
    'hi': {
      'home': 'होम',
      'scan_leaf': 'पत्ती स्कैन करें',
      'chatbot': 'चैटबॉट',
      'settings': 'सेटिंग्स',
      'select_language': 'भाषा चुनें',
      'app_settings': 'ऐप सेटिंग्स',
      'scan_instructions': 'विश्लेषण के लिए पत्ती की फोटो लें या चुनें',
      'chat_placeholder': 'पता लगी बीमारी के बारे में पूछें...',
      'analyzing': 'पत्ती का विश्लेषण हो रहा है...',
      'no_disease': 'कोई बीमारी नहीं मिली',
      'confidence': 'विश्वास स्तर',
      'take_photo': 'फोटो लें',
      'select_photo': 'फोटो चुनें',
      'error_analyzing': 'छवि विश्लेषण में त्रुटि: ',
      'error_chatbot': 'प्रतिक्रिया प्राप्त करने में त्रुटि: ',
      'healthy': 'स्वस्थ',
      'powdery_mildew': 'पाउडरी मिल्ड्यू',
      'leaf_spot': 'पत्ती धब्बा',
      'leaf_blight': 'पत्ती झुलसा',
      'leaf_rust': 'पत्ती जंग',
    },
    'mr': {
      'home': 'मुख्यपृष्ठ',
      'scan_leaf': 'पान स्कॅन करा',
      'chatbot': 'चॅटबॉट',
      'settings': 'सेटिंग्ज',
      'select_language': 'भाषा निवडा',
      'app_settings': 'अॅप सेटिंग्ज',
      'scan_instructions': 'विश्लेषणासाठी पानाचा फोटो काढा किंवा निवडा',
      'chat_placeholder': 'शोधलेल्या रोगाबद्दल विचारा...',
      'analyzing': 'पान तपासले जात आहे...',
      'no_disease': 'कोणताही रोग आढळला नाही',
      'confidence': 'विश्वास स्तर',
      'take_photo': 'फोटो काढा',
      'select_photo': 'फोटो निवडा',
      'error_analyzing': 'प्रतिमा विश्लेषणात त्रुटी: ',
      'error_chatbot': 'प्रतिसाद मिळवण्यात त्रुटी: ',
      'healthy': 'निरोगी',
      'powdery_mildew': 'पावडरी मिल्ड्यू',
      'leaf_spot': 'पानांवरील ठिपके',
      'leaf_blight': 'पानांची करपा',
      'leaf_rust': 'पानांवरील गंज',
    },
  };

  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get scanLeaf => _localizedValues[locale.languageCode]!['scan_leaf']!;
  String get chatbot => _localizedValues[locale.languageCode]!['chatbot']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get selectLanguage => _localizedValues[locale.languageCode]!['select_language']!;
  String get appSettings => _localizedValues[locale.languageCode]!['app_settings']!;
  String get scanInstructions => _localizedValues[locale.languageCode]!['scan_instructions']!;
  String get chatPlaceholder => _localizedValues[locale.languageCode]!['chat_placeholder']!;
  String get analyzing => _localizedValues[locale.languageCode]!['analyzing']!;
  String get noDisease => _localizedValues[locale.languageCode]!['no_disease']!;
  String get confidence => _localizedValues[locale.languageCode]!['confidence']!;
  String get takePhoto => _localizedValues[locale.languageCode]!['take_photo']!;
  String get selectPhoto => _localizedValues[locale.languageCode]!['select_photo']!;
  String get errorAnalyzing => _localizedValues[locale.languageCode]!['error_analyzing']!;
  String get errorChatbot => _localizedValues[locale.languageCode]!['error_chatbot']!;
  String get healthy => _localizedValues[locale.languageCode]!['healthy']!;
  String get powderyMildew => _localizedValues[locale.languageCode]!['powdery_mildew']!;
  String get leafSpot => _localizedValues[locale.languageCode]!['leaf_spot']!;
  String get leafBlight => _localizedValues[locale.languageCode]!['leaf_blight']!;
  String get leafRust => _localizedValues[locale.languageCode]!['leaf_rust']!;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi', 'mr'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
} 