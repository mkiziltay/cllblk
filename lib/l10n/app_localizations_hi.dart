// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'होम';

  @override
  String get rules => 'ब्लॉक करने के नियम';

  @override
  String get history => 'ब्लॉक की गई कॉल';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get allowedNumbers => 'अनुमत नंबर';

  @override
  String get quickActions => 'त्वरित कार्रवाइयाँ';

  @override
  String get addRule => 'नया ब्लॉकिंग नियम जोड़ें';

  @override
  String get addRuleSubtitle => 'नंबर का नया पैटर्न बनाएँ';

  @override
  String get addAllowedNumber => 'नंबर जोड़ें';

  @override
  String get blockingRules => 'ब्लॉक करने के नियम';

  @override
  String get blockedCalls => 'ब्लॉक की गई कॉल';

  @override
  String get allowedNumbersCount => 'अनुमत नंबर';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get edit => 'संपादित करें';

  @override
  String get search => 'खोजें';

  @override
  String get all => 'सभी';

  @override
  String get active => 'सक्रिय';

  @override
  String get inactive => 'निष्क्रिय';

  @override
  String get description => 'विवरण';

  @override
  String get countryRegion => 'देश / क्षेत्र';

  @override
  String get numberPattern => 'नंबर पैटर्न';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get saving => 'सहेजा जा रहा है...';

  @override
  String get dataManagement => 'डेटा प्रबंधन';

  @override
  String get application => 'एप्लिकेशन';

  @override
  String get createBackup => 'बैकअप बनाएँ';

  @override
  String get restoreBackup => 'बैकअप पुनर्स्थापित करें';

  @override
  String get about => 'एप्लिकेशन के बारे में';

  @override
  String get navigationHome => 'होम';

  @override
  String get navigationRules => 'नियम';

  @override
  String get navigationHistory => 'इतिहास';

  @override
  String get navigationSettings => 'सेटिंग्स';

  @override
  String get permissionChecking => 'अनुमतियाँ जाँची जा रही हैं...';

  @override
  String get contactsPermissionRequired => 'संपर्कों की अनुमति आवश्यक है';

  @override
  String get contactsPermissionDescription =>
      'डुअल-सिम डिवाइस पर कॉल फ़िल्टरिंग को सही ढंग से काम करने के लिए संपर्कों की अनुमति आवश्यक है।';

  @override
  String get grantContactsPermission => 'संपर्कों की अनुमति दें';

  @override
  String get phonePermissionRequired => 'फ़ोन स्थिति की अनुमति आवश्यक है';

  @override
  String get phonePermissionDescription =>
      'डुअल-सिम डिवाइस पर SIM सदस्यता की जानकारी जाँचने के लिए फ़ोन स्थिति की अनुमति आवश्यक है।';

  @override
  String get grantPhonePermission => 'फ़ोन स्थिति की अनुमति दें';

  @override
  String get processing => 'प्रक्रिया जारी है...';

  @override
  String get blockingEnabled => 'कॉल ब्लॉकिंग चालू है';

  @override
  String get blockingEnabledDescription =>
      'संपर्कों की अनुमति और Android की कॉल स्क्रीनिंग भूमिका सक्षम हैं।';

  @override
  String get blockingNotEnabled => 'कॉल ब्लॉकिंग अभी चालू नहीं है';

  @override
  String get blockingNotEnabledDescription =>
      'संपर्कों की अनुमति मिल गई है। कॉल ब्लॉकिंग का उपयोग करने के लिए Android की कॉल स्क्रीनिंग भूमिका सक्षम करें।';

  @override
  String get enableBlocking => 'कॉल ब्लॉकिंग सक्षम करें';

  @override
  String get addAllowedNumberSubtitle =>
      'विश्वसनीय नंबर प्रबंधित करें और उन्हें ब्लॉकिंग से बाहर रखें।';

  @override
  String get contactsExplanationTitle => 'संपर्कों की अनुमति आवश्यक है';

  @override
  String get contactsExplanation =>
      'डुअल-सिम डिवाइस पर Android की कॉल स्क्रीनिंग सुविधा के साथ सही ढंग से काम करने के लिए CallBlocker को संपर्कों की अनुमति चाहिए।';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get roleExplanationTitle => 'कॉल ब्लॉकिंग सक्षम करें';

  @override
  String get roleExplanation =>
      'आने वाली कॉल को आपके ब्लॉकिंग नियमों के अनुसार जाँचने के लिए CallBlocker को Android की कॉल स्क्रीनिंग भूमिका चाहिए।';

  @override
  String get contactsPermissionGranted =>
      'संपर्कों की अनुमति सफलतापूर्वक सक्षम कर दी गई है।';

  @override
  String get contactsPermissionDenied => 'संपर्कों की अनुमति सक्षम नहीं की गई।';

  @override
  String get phonePermissionGranted =>
      'फ़ोन स्थिति की अनुमति सफलतापूर्वक सक्षम कर दी गई है।';

  @override
  String get phonePermissionDenied => 'फ़ोन स्थिति की अनुमति सक्षम नहीं की गई।';

  @override
  String get roleGranted =>
      'कॉल स्क्रीनिंग भूमिका सफलतापूर्वक सक्षम कर दी गई है।';

  @override
  String get roleDenied => 'कॉल स्क्रीनिंग भूमिका सक्षम नहीं की गई।';

  @override
  String get dataLoadError => 'डेटा लोड करने में विफल';

  @override
  String get permissionCheckError => 'अनुमतियाँ जाँचने में विफल';

  @override
  String get roleCheckError => 'कॉल स्क्रीनिंग भूमिका जाँचने में विफल';

  @override
  String get permissionRequestError => 'अनुमति का अनुरोध विफल रहा';

  @override
  String get contactsPermissionError =>
      'संपर्कों की अनुमति प्राप्त करने में विफल';

  @override
  String get phonePermissionError =>
      'फ़ोन स्थिति की अनुमति प्राप्त करने में विफल';

  @override
  String get rulesSearchHint => 'नियम, नंबर या विवरण खोजें...';

  @override
  String get noRulesYet => 'अभी तक कोई ब्लॉकिंग नियम नहीं जोड़ा गया है।';

  @override
  String get noMatchingRules => 'आपकी खोज से मेल खाने वाला कोई नियम नहीं मिला।';

  @override
  String get noDescription => 'कोई विवरण नहीं';

  @override
  String selectedRules(int count) {
    return '$count नियम चुने गए';
  }

  @override
  String get clearSelection => 'चयन हटाएँ';

  @override
  String get selectVisible => 'दिखाई देने वाले चुनें';

  @override
  String get deselectVisible => 'दिखाई देने वालों का चयन हटाएँ';

  @override
  String get enable => 'सक्षम करें';

  @override
  String get disable => 'अक्षम करें';

  @override
  String get bulkDelete => 'चयनित नियम हटाएँ';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count नियम हटाए जाएँगे। यह कार्रवाई पूर्ववत नहीं की जा सकती। क्या आप जारी रखना चाहते हैं?';
  }

  @override
  String get ruleDeleted => 'नियम हटा दिया गया।';

  @override
  String rulesDeleted(int count) {
    return '$count नियम हटा दिए गए।';
  }

  @override
  String ruleStatusUpdated(int count) {
    return '$count नियमों की स्थिति अपडेट की गई।';
  }

  @override
  String rulesLoadError(Object error) {
    return 'नियम लोड करने में विफल: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'स्थिति अपडेट करने में विफल: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'नियम हटाने में विफल: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'एक साथ अपडेट करने में विफल: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'एक साथ हटाने में विफल: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'कॉल इतिहास लोड करने में विफल: $error';
  }

  @override
  String get unknownDate => 'अज्ञात तारीख';

  @override
  String get deleteCallTitle => 'कॉल रिकॉर्ड हटाएँ';

  @override
  String get deleteCallConfirmation =>
      'क्या आप इस ब्लॉक की गई कॉल का रिकॉर्ड हटाना चाहते हैं?';

  @override
  String get deleteAllHistoryTitle => 'पूरा इतिहास हटाएँ';

  @override
  String get deleteAllHistoryConfirmation =>
      'ब्लॉक की गई सभी कॉल के रिकॉर्ड स्थायी रूप से हटा दिए जाएँगे। क्या आप सुनिश्चित हैं?';

  @override
  String get callDeleted => 'कॉल रिकॉर्ड हटा दिया गया।';

  @override
  String callDeleteError(Object error) {
    return 'रिकॉर्ड हटाने में विफल: $error';
  }

  @override
  String get allHistoryDeleted => 'कॉल का पूरा इतिहास हटा दिया गया है।';

  @override
  String historyDeleteError(Object error) {
    return 'इतिहास हटाने में विफल: $error';
  }

  @override
  String get deleteAllHistory => 'पूरा इतिहास हटाएँ';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get noBlockedCalls => 'अभी तक कोई कॉल ब्लॉक नहीं की गई है।';

  @override
  String get unknownNumber => 'अज्ञात नंबर';

  @override
  String matchedRule(Object description) {
    return 'नियम: $description';
  }

  @override
  String get deleteRecord => 'रिकॉर्ड हटाएँ';

  @override
  String get patternEmpty => 'नंबर पैटर्न खाली नहीं हो सकता।';

  @override
  String get selectCountry => 'कृपया एक देश चुनें।';

  @override
  String get invalidPattern => 'केवल अंक और * का उपयोग किया जा सकता है।';

  @override
  String get patternTooShort => 'पैटर्न में कम से कम 3 अक्षर होने चाहिए।';

  @override
  String get ruleUpdated => 'नियम सफलतापूर्वक अपडेट किया गया।';

  @override
  String get ruleSaved => 'नियम सफलतापूर्वक सहेजा गया।';

  @override
  String get operationFailed => 'कार्रवाई पूरी नहीं की जा सकी।';

  @override
  String get unexpectedError => 'अप्रत्याशित त्रुटि';

  @override
  String get editBlockingRule => 'ब्लॉकिंग नियम संपादित करें';

  @override
  String get newBlockingRule => 'नया ब्लॉकिंग नियम';

  @override
  String get editRuleDescription =>
      'मौजूदा ब्लॉकिंग नियम की जानकारी संपादित करें।';

  @override
  String get createRuleDescription =>
      'उन फ़ोन नंबरों के लिए एक पैटर्न बनाएँ जिन्हें आप ब्लॉक करना चाहते हैं।';

  @override
  String get wildcardDescription => '* चिह्न किसी भी अंक को दर्शाता है।';

  @override
  String get example => 'उदाहरण';

  @override
  String get ruleDescription => 'नियम का विवरण';

  @override
  String get ruleDescriptionHint => 'उदाहरण: अनचाही कॉल';

  @override
  String get saveRule => 'नियम सहेजें';

  @override
  String get numbersLoadError => 'नंबर लोड करने में विफल';

  @override
  String get allowedNumberDeleted => 'अनुमत नंबर हटा दिया गया।';

  @override
  String get numberDeleteError => 'नंबर हटाने में विफल';

  @override
  String get deleteAllNumbers => 'सभी नंबर हटाएँ';

  @override
  String get deleteAllNumbersConfirmation =>
      'सभी अनुमत नंबर हटा दिए जाएँगे। यह कार्रवाई पूर्ववत नहीं की जा सकती।';

  @override
  String get deleteAll => 'सभी हटाएँ';

  @override
  String get allAllowedNumbersDeleted => 'सभी अनुमत नंबर हटा दिए गए हैं।';

  @override
  String get deleteNumber => 'नंबर हटाएँ';

  @override
  String deleteNumberConfirmation(String description) {
    return 'क्या आप अनुमत नंबरों की सूची से $description हटाना चाहते हैं?';
  }

  @override
  String get noAllowedNumbers => 'अभी तक कोई अनुमत नंबर नहीं है।';

  @override
  String get addTrustedNumbersDescription =>
      'आप अपने विश्वसनीय नंबर जोड़ सकते हैं।';

  @override
  String get allowedNumber => 'अनुमत नंबर';

  @override
  String get numberPatternEmpty => 'नंबर पैटर्न खाली नहीं हो सकता।';

  @override
  String get countrySelectionRequired => 'कृपया एक देश चुनें।';

  @override
  String get invalidNumberPattern => 'केवल अंक और * का उपयोग किया जा सकता है।';

  @override
  String get numberPatternTooShort => 'पैटर्न में कम से कम 3 अक्षर होने चाहिए।';

  @override
  String get allowedNumberSaved => 'अनुमत नंबर सफलतापूर्वक सहेजा गया।';

  @override
  String get saveFailed => 'सहेजने में विफल।';

  @override
  String get addAllowedNumberDescription =>
      'वह फ़ोन नंबर दर्ज करें जिसे आप कॉल ब्लॉकिंग नियमों से बाहर रखना चाहते हैं।';

  @override
  String get wildcardUsage => 'वाइल्डकार्ड का उपयोग';

  @override
  String get numberDescription => 'नंबर का विवरण';

  @override
  String get numberDescriptionHint => 'उदाहरण: परिवार, काम, महत्वपूर्ण व्यक्ति';

  @override
  String get saveNumber => 'नंबर सहेजें';

  @override
  String get backupOptions => 'बैकअप विकल्प';

  @override
  String get includeCallHistory => 'कॉल इतिहास शामिल करें';

  @override
  String get includeCallHistoryDescription =>
      'ब्लॉक की गई कॉल के रिकॉर्ड भी बैकअप में शामिल किए जाएँगे।';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get backupCompleted => 'बैकअप सफलतापूर्वक बनाया गया।';

  @override
  String get backupCancelled => 'बैकअप रद्द कर दिया गया।';

  @override
  String get backupFailed => 'बैकअप बनाने में विफल';

  @override
  String get restoreBackupConfirmation => 'बैकअप पुनर्स्थापित करें?';

  @override
  String get restoreBackupWarning =>
      'मौजूदा ब्लॉकिंग नियम और अनुमत नंबर बैकअप के डेटा से बदल दिए जाएँगे। यदि बैकअप में कॉल इतिहास शामिल है, तो वह भी बदल दिया जाएगा। यह कार्रवाई पूर्ववत नहीं की जा सकती। क्या आप जारी रखना चाहते हैं?';

  @override
  String get backupRestored => 'बैकअप सफलतापूर्वक पुनर्स्थापित किया गया।';

  @override
  String get restoreCancelled => 'पुनर्स्थापना रद्द कर दी गई।';

  @override
  String get restoreFailed => 'बैकअप पुनर्स्थापित करने में विफल';

  @override
  String get createBackupDescription => 'अपने नियमों और नंबरों का बैकअप बनाएँ।';

  @override
  String get restoreBackupDescription =>
      'पहले से बनाए गए बैकअप को पुनर्स्थापित करें।';
}
