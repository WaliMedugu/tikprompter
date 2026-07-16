// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'TikPrompter';

  @override
  String get navLibrary => 'लाइब्रेरी';

  @override
  String get navCamera => 'कैमरा';

  @override
  String get navOverlay => 'ओवरले';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get libraryTitle => 'स्क्रिप्ट्स';

  @override
  String get libraryEmpty =>
      'अभी कोई स्क्रिप्ट नहीं।\nपहली बनाने के लिए + दबाएं।';

  @override
  String get librarySearch => 'स्क्रिप्ट खोजें...';

  @override
  String get libraryNewScript => 'नई स्क्रिप्ट';

  @override
  String get libraryImportTxt => '.txt आयात करें';

  @override
  String get libraryNewFolder => 'नया फ़ोल्डर';

  @override
  String get libraryUncategorized => 'बिना श्रेणी';

  @override
  String libraryScriptCount(num count) {
    return '$count स्क्रिप्ट';
  }

  @override
  String get editorNewScript => 'नई स्क्रिप्ट';

  @override
  String get editorEditScript => 'स्क्रिप्ट संपादित करें';

  @override
  String get editorTitleHint => 'स्क्रिप्ट का शीर्षक...';

  @override
  String get editorBodyHint => 'यहाँ अपनी स्क्रिप्ट लिखें...';

  @override
  String get editorSave => 'सहेजें';

  @override
  String get editorSaved => 'सहेजा गया';

  @override
  String get editorSaving => 'सहेजा जा रहा है...';

  @override
  String get editorDeleteConfirm => 'यह स्क्रिप्ट हटाएं?';

  @override
  String get editorDeleteBody => 'यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String get editorDelete => 'हटाएं';

  @override
  String get editorCancel => 'रद्द करें';

  @override
  String get editorMoveToFolder => 'फ़ोल्डर में ले जाएं';

  @override
  String get editorRemoveFromFolder => 'फ़ोल्डर से हटाएं';

  @override
  String get cameraTitle => 'कैमरा';

  @override
  String get cameraNoScript => 'कोई स्क्रिप्ट नहीं चुनी';

  @override
  String get cameraPickScript => 'स्क्रिप्ट चुनें';

  @override
  String get cameraStart => 'शुरू करें';

  @override
  String get cameraPause => 'रोकें';

  @override
  String get cameraResume => 'फिर शुरू करें';

  @override
  String get cameraStop => 'बंद करें';

  @override
  String get cameraFront => 'फ्रंट';

  @override
  String get cameraRear => 'रियर';

  @override
  String cameraFps(int fps) {
    return '$fps FPS';
  }

  @override
  String get cameraScrollControls => 'स्क्रॉल नियंत्रण';

  @override
  String get cameraDisplaySettings => 'डिस्प्ले सेटिंग्स';

  @override
  String get cameraVideoSaved => 'वीडियो गैलरी में सहेजा गया';

  @override
  String get overlayTitle => 'ओवरले मोड';

  @override
  String get overlayDescription =>
      'किसी भी ऐप के ऊपर अपनी स्क्रिप्ट दिखाएं — TikTok सहित।';

  @override
  String get overlayPickScript => 'स्क्रिप्ट चुनें';

  @override
  String get overlayLaunch => 'ओवरले शुरू करें';

  @override
  String get overlayStop => 'ओवरले बंद करें';

  @override
  String get overlayActive => 'ओवरले सक्रिय है';

  @override
  String get overlayPermissionRequired => 'अनुमति आवश्यक है';

  @override
  String get overlayPermissionBody =>
      'TikPrompter को अन्य ऐप्स के ऊपर दिखाने की अनुमति चाहिए।';

  @override
  String get overlayOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get overlayNoScript => 'पहले एक स्क्रिप्ट चुनें।';

  @override
  String get overlayAutoScrollUnavailable =>
      'ओवरले मोड में ऑटो-स्क्रॉल उपलब्ध नहीं है।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsAppearance => 'डिफ़ॉल्ट स्वरूप';

  @override
  String get settingsTextSize => 'टेक्स्ट आकार';

  @override
  String get settingsTextColor => 'टेक्स्ट रंग';

  @override
  String get settingsBgOpacity => 'पृष्ठभूमि अपारदर्शिता';

  @override
  String get settingsScrollSpeed => 'डिफ़ॉल्ट स्क्रॉल गति';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsFps => 'डिफ़ॉल्ट फ्रेम दर';

  @override
  String get settingsHelp => 'सहायता और FAQ';

  @override
  String get settingsVersion => 'संस्करण';

  @override
  String get scrollManual => 'मैन्युअल';

  @override
  String get scrollAuto => 'स्वचालित (आवाज़ से)';

  @override
  String get textSizeSmall => 'छोटा';

  @override
  String get textSizeMedium => 'मध्यम';

  @override
  String get textSizeLarge => 'बड़ा';

  @override
  String get mirrorHorizontal => 'क्षैतिज दर्पण';

  @override
  String get mirrorVertical => 'ऊर्ध्वाधर दर्पण';

  @override
  String get opacityLabel => 'अपारदर्शिता';

  @override
  String get speedLabel => 'गति';

  @override
  String get permissionCamera => 'कैमरा अनुमति आवश्यक है।';

  @override
  String get permissionMic =>
      'ऑटो-स्क्रॉल के लिए माइक्रोफ़ोन अनुमति आवश्यक है।';

  @override
  String get permissionStorage => 'स्टोरेज अनुमति आवश्यक है।';

  @override
  String get faqQ1 => 'ऑटो-स्क्रॉल कैसे काम करता है?';

  @override
  String get faqA1 =>
      'TikPrompter माइक्रोफ़ोन सुनता है। जब आप बोलना बंद करते हैं, स्क्रॉलिंग रुक जाती है। यह केवल कैमरा मोड में उपलब्ध है।';

  @override
  String get faqQ2 => 'क्या मेरी स्क्रिप्ट वीडियो में दिखेगी?';

  @override
  String get faqA2 =>
      'नहीं। स्क्रिप्ट केवल आपकी स्क्रीन पर दिखती है, वीडियो में नहीं।';

  @override
  String get faqQ3 => 'TikTok के साथ ओवरले कैसे उपयोग करें?';

  @override
  String get faqA3 =>
      'ओवरले पर जाएं, स्क्रिप्ट चुनें और लॉन्च करें। फिर TikTok खोलें।';

  @override
  String get faqQ4 => 'स्क्रिप्ट कैसे आयात करें?';

  @override
  String get faqA4 => '+ दबाएं और .txt आयात करें चुनें।';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingNext => 'अगला';

  @override
  String get onboardingGetStarted => 'शुरू करें';

  @override
  String get onboardingGrantPermission => 'अनुमति दें';

  @override
  String get onboarding1Title => 'पढ़ें। रिकॉर्ड करें। बनाएं।';

  @override
  String get onboarding1Body =>
      'TikPrompter रिकॉर्डिंग के दौरान आपकी स्क्रिप्ट दिखाता है। दर्शकों को पता नहीं चलेगा।';

  @override
  String get onboarding2Title => 'किसी भी ऐप पर ओवरले करें';

  @override
  String get onboarding2Body =>
      'TikTok, Instagram या नेटिव कैमरे पर अपनी स्क्रिप्ट फ्लोट करें।';

  @override
  String get onboarding3Title => 'एक अनुमति, सब कुछ के लिए';

  @override
  String get onboarding3Body =>
      'दूसरे ऐप्स के ऊपर दिखाने के लिए, TikPrompter को \"अन्य ऐप्स के ऊपर बनाएं\" अनुमति चाहिए।';

  @override
  String get folderNewTitle => 'नया फ़ोल्डर';

  @override
  String get folderNameHint => 'फ़ोल्डर का नाम...';

  @override
  String get folderCreate => 'बनाएं';

  @override
  String get folderDelete => 'फ़ोल्डर हटाएं';

  @override
  String get folderDeleteConfirm =>
      'यह फ़ोल्डर हटाएं? स्क्रिप्ट बिना श्रेणी हो जाएंगी।';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएं';

  @override
  String get save => 'सहेजें';

  @override
  String get close => 'बंद करें';

  @override
  String get done => 'हो गया';
}
