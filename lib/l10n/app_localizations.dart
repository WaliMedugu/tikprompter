import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'TikPrompter'**
  String get appName;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get navCamera;

  /// No description provided for @navOverlay.
  ///
  /// In en, this message translates to:
  /// **'Overlay'**
  String get navOverlay;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Scripts'**
  String get libraryTitle;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No scripts yet.\nTap + to create your first one.'**
  String get libraryEmpty;

  /// No description provided for @librarySearch.
  ///
  /// In en, this message translates to:
  /// **'Search scripts...'**
  String get librarySearch;

  /// No description provided for @libraryNewScript.
  ///
  /// In en, this message translates to:
  /// **'New Script'**
  String get libraryNewScript;

  /// No description provided for @libraryImportTxt.
  ///
  /// In en, this message translates to:
  /// **'Import .txt'**
  String get libraryImportTxt;

  /// No description provided for @libraryNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get libraryNewFolder;

  /// No description provided for @libraryUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get libraryUncategorized;

  /// No description provided for @libraryScriptCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 script} other{{count} scripts}}'**
  String libraryScriptCount(num count);

  /// No description provided for @editorNewScript.
  ///
  /// In en, this message translates to:
  /// **'New Script'**
  String get editorNewScript;

  /// No description provided for @editorEditScript.
  ///
  /// In en, this message translates to:
  /// **'Edit Script'**
  String get editorEditScript;

  /// No description provided for @editorTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Script title...'**
  String get editorTitleHint;

  /// No description provided for @editorBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Start typing your script here...'**
  String get editorBodyHint;

  /// No description provided for @editorSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get editorSave;

  /// No description provided for @editorSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get editorSaved;

  /// No description provided for @editorSaving.
  ///
  /// In en, this message translates to:
  /// **'Auto-saving...'**
  String get editorSaving;

  /// No description provided for @editorDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this script?'**
  String get editorDeleteConfirm;

  /// No description provided for @editorDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get editorDeleteBody;

  /// No description provided for @editorDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get editorDelete;

  /// No description provided for @editorCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get editorCancel;

  /// No description provided for @editorMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get editorMoveToFolder;

  /// No description provided for @editorRemoveFromFolder.
  ///
  /// In en, this message translates to:
  /// **'Remove from folder'**
  String get editorRemoveFromFolder;

  /// No description provided for @cameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraTitle;

  /// No description provided for @cameraNoScript.
  ///
  /// In en, this message translates to:
  /// **'No script selected'**
  String get cameraNoScript;

  /// No description provided for @cameraPickScript.
  ///
  /// In en, this message translates to:
  /// **'Pick a script'**
  String get cameraPickScript;

  /// No description provided for @cameraStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get cameraStart;

  /// No description provided for @cameraPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get cameraPause;

  /// No description provided for @cameraResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get cameraResume;

  /// No description provided for @cameraStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get cameraStop;

  /// No description provided for @cameraFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get cameraFront;

  /// No description provided for @cameraRear.
  ///
  /// In en, this message translates to:
  /// **'Rear'**
  String get cameraRear;

  /// No description provided for @cameraFps.
  ///
  /// In en, this message translates to:
  /// **'{fps} FPS'**
  String cameraFps(int fps);

  /// No description provided for @cameraScrollControls.
  ///
  /// In en, this message translates to:
  /// **'Scroll Controls'**
  String get cameraScrollControls;

  /// No description provided for @cameraDisplaySettings.
  ///
  /// In en, this message translates to:
  /// **'Display Settings'**
  String get cameraDisplaySettings;

  /// No description provided for @cameraVideoSaved.
  ///
  /// In en, this message translates to:
  /// **'Video saved to gallery'**
  String get cameraVideoSaved;

  /// No description provided for @overlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Overlay Mode'**
  String get overlayTitle;

  /// No description provided for @overlayDescription.
  ///
  /// In en, this message translates to:
  /// **'Display your script over any app — including TikTok.'**
  String get overlayDescription;

  /// No description provided for @overlayPickScript.
  ///
  /// In en, this message translates to:
  /// **'Select a script to overlay'**
  String get overlayPickScript;

  /// No description provided for @overlayLaunch.
  ///
  /// In en, this message translates to:
  /// **'Launch Overlay'**
  String get overlayLaunch;

  /// No description provided for @overlayStop.
  ///
  /// In en, this message translates to:
  /// **'Stop Overlay'**
  String get overlayStop;

  /// No description provided for @overlayActive.
  ///
  /// In en, this message translates to:
  /// **'Overlay is active'**
  String get overlayActive;

  /// No description provided for @overlayPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Overlay Permission Required'**
  String get overlayPermissionRequired;

  /// No description provided for @overlayPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'TikPrompter needs permission to draw over other apps. Tap below to open system settings and enable it.'**
  String get overlayPermissionBody;

  /// No description provided for @overlayOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get overlayOpenSettings;

  /// No description provided for @overlayNoScript.
  ///
  /// In en, this message translates to:
  /// **'Please select a script first.'**
  String get overlayNoScript;

  /// No description provided for @overlayAutoScrollUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll unavailable in overlay mode (microphone in use by another app).'**
  String get overlayAutoScrollUnavailable;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Default Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text Size'**
  String get settingsTextSize;

  /// No description provided for @settingsTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text Color'**
  String get settingsTextColor;

  /// No description provided for @settingsBgOpacity.
  ///
  /// In en, this message translates to:
  /// **'Background Opacity'**
  String get settingsBgOpacity;

  /// No description provided for @settingsScrollSpeed.
  ///
  /// In en, this message translates to:
  /// **'Default Scroll Speed'**
  String get settingsScrollSpeed;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsFps.
  ///
  /// In en, this message translates to:
  /// **'Default Frame Rate'**
  String get settingsFps;

  /// No description provided for @settingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get settingsHelp;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @scrollManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get scrollManual;

  /// No description provided for @scrollAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (Voice-Paced)'**
  String get scrollAuto;

  /// No description provided for @textSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get textSizeSmall;

  /// No description provided for @textSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get textSizeMedium;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @mirrorHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Mirror Horizontal'**
  String get mirrorHorizontal;

  /// No description provided for @mirrorVertical.
  ///
  /// In en, this message translates to:
  /// **'Mirror Vertical'**
  String get mirrorVertical;

  /// No description provided for @opacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get opacityLabel;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedLabel;

  /// No description provided for @permissionCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera permission required.'**
  String get permissionCamera;

  /// No description provided for @permissionMic.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission required for auto-scroll.'**
  String get permissionMic;

  /// No description provided for @permissionStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage permission required.'**
  String get permissionStorage;

  /// No description provided for @faqQ1.
  ///
  /// In en, this message translates to:
  /// **'How does auto-scroll work?'**
  String get faqQ1;

  /// No description provided for @faqA1.
  ///
  /// In en, this message translates to:
  /// **'TikPrompter listens to the microphone. When you pause speaking, scrolling slows or stops. When you speak, it resumes. This only works in in-app camera mode.'**
  String get faqA1;

  /// No description provided for @faqQ2.
  ///
  /// In en, this message translates to:
  /// **'Will my script appear in the recorded video?'**
  String get faqQ2;

  /// No description provided for @faqA2.
  ///
  /// In en, this message translates to:
  /// **'No. The script overlay is displayed on your screen only — it is never burned into the video file.'**
  String get faqA2;

  /// No description provided for @faqQ3.
  ///
  /// In en, this message translates to:
  /// **'How do I use the overlay with TikTok?'**
  String get faqQ3;

  /// No description provided for @faqA3.
  ///
  /// In en, this message translates to:
  /// **'Go to Overlay, select your script, and tap Launch Overlay. Then open TikTok. Position and resize the overlay window. Record within TikTok normally.'**
  String get faqA3;

  /// No description provided for @faqQ4.
  ///
  /// In en, this message translates to:
  /// **'How do I import a script?'**
  String get faqQ4;

  /// No description provided for @faqA4.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button and choose Import .txt. Select a plain text file from your device.'**
  String get faqA4;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingGrantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Overlay Permission'**
  String get onboardingGrantPermission;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Read. Record. Create.'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'TikPrompter displays your script as a smooth scrolling overlay while you record — your viewers will never know.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Overlay Any App'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Float your script over TikTok, Instagram, or your camera app. Move and resize it exactly where you need it.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'One Permission to Rule Them All'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'To display over other apps, TikPrompter needs the \"Draw Over Other Apps\" permission. We\'ll guide you through it now.'**
  String get onboarding3Body;

  /// No description provided for @folderNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get folderNewTitle;

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name...'**
  String get folderNameHint;

  /// No description provided for @folderCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get folderCreate;

  /// No description provided for @folderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder'**
  String get folderDelete;

  /// No description provided for @folderDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this folder? Scripts inside will become unfiled.'**
  String get folderDeleteConfirm;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'fr', 'hi', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
