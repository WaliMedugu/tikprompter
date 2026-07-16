// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'TikPrompter';

  @override
  String get navLibrary => 'Library';

  @override
  String get navCamera => 'Camera';

  @override
  String get navOverlay => 'Overlay';

  @override
  String get navSettings => 'Settings';

  @override
  String get libraryTitle => 'Scripts';

  @override
  String get libraryEmpty => 'No scripts yet.\nTap + to create your first one.';

  @override
  String get librarySearch => 'Search scripts...';

  @override
  String get libraryNewScript => 'New Script';

  @override
  String get libraryImportTxt => 'Import .txt';

  @override
  String get libraryNewFolder => 'New Folder';

  @override
  String get libraryUncategorized => 'Uncategorized';

  @override
  String libraryScriptCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scripts',
      one: '1 script',
    );
    return '$_temp0';
  }

  @override
  String get editorNewScript => 'New Script';

  @override
  String get editorEditScript => 'Edit Script';

  @override
  String get editorTitleHint => 'Script title...';

  @override
  String get editorBodyHint => 'Start typing your script here...';

  @override
  String get editorSave => 'Save';

  @override
  String get editorSaved => 'Saved';

  @override
  String get editorSaving => 'Auto-saving...';

  @override
  String get editorDeleteConfirm => 'Delete this script?';

  @override
  String get editorDeleteBody => 'This action cannot be undone.';

  @override
  String get editorDelete => 'Delete';

  @override
  String get editorCancel => 'Cancel';

  @override
  String get editorMoveToFolder => 'Move to folder';

  @override
  String get editorRemoveFromFolder => 'Remove from folder';

  @override
  String get cameraTitle => 'Camera';

  @override
  String get cameraNoScript => 'No script selected';

  @override
  String get cameraPickScript => 'Pick a script';

  @override
  String get cameraStart => 'Start';

  @override
  String get cameraPause => 'Pause';

  @override
  String get cameraResume => 'Resume';

  @override
  String get cameraStop => 'Stop';

  @override
  String get cameraFront => 'Front';

  @override
  String get cameraRear => 'Rear';

  @override
  String cameraFps(int fps) {
    return '$fps FPS';
  }

  @override
  String get cameraScrollControls => 'Scroll Controls';

  @override
  String get cameraDisplaySettings => 'Display Settings';

  @override
  String get cameraVideoSaved => 'Video saved to gallery';

  @override
  String get overlayTitle => 'Overlay Mode';

  @override
  String get overlayDescription =>
      'Display your script over any app — including TikTok.';

  @override
  String get overlayPickScript => 'Select a script to overlay';

  @override
  String get overlayLaunch => 'Launch Overlay';

  @override
  String get overlayStop => 'Stop Overlay';

  @override
  String get overlayActive => 'Overlay is active';

  @override
  String get overlayPermissionRequired => 'Overlay Permission Required';

  @override
  String get overlayPermissionBody =>
      'TikPrompter needs permission to draw over other apps. Tap below to open system settings and enable it.';

  @override
  String get overlayOpenSettings => 'Open Settings';

  @override
  String get overlayNoScript => 'Please select a script first.';

  @override
  String get overlayAutoScrollUnavailable =>
      'Auto-scroll unavailable in overlay mode (microphone in use by another app).';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Default Appearance';

  @override
  String get settingsTextSize => 'Text Size';

  @override
  String get settingsTextColor => 'Text Color';

  @override
  String get settingsBgOpacity => 'Background Opacity';

  @override
  String get settingsScrollSpeed => 'Default Scroll Speed';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsFps => 'Default Frame Rate';

  @override
  String get settingsHelp => 'Help & FAQ';

  @override
  String get settingsVersion => 'Version';

  @override
  String get scrollManual => 'Manual';

  @override
  String get scrollAuto => 'Auto (Voice-Paced)';

  @override
  String get textSizeSmall => 'Small';

  @override
  String get textSizeMedium => 'Medium';

  @override
  String get textSizeLarge => 'Large';

  @override
  String get mirrorHorizontal => 'Mirror Horizontal';

  @override
  String get mirrorVertical => 'Mirror Vertical';

  @override
  String get opacityLabel => 'Opacity';

  @override
  String get speedLabel => 'Speed';

  @override
  String get permissionCamera => 'Camera permission required.';

  @override
  String get permissionMic => 'Microphone permission required for auto-scroll.';

  @override
  String get permissionStorage => 'Storage permission required.';

  @override
  String get faqQ1 => 'How does auto-scroll work?';

  @override
  String get faqA1 =>
      'TikPrompter listens to the microphone. When you pause speaking, scrolling slows or stops. When you speak, it resumes. This only works in in-app camera mode.';

  @override
  String get faqQ2 => 'Will my script appear in the recorded video?';

  @override
  String get faqA2 =>
      'No. The script overlay is displayed on your screen only — it is never burned into the video file.';

  @override
  String get faqQ3 => 'How do I use the overlay with TikTok?';

  @override
  String get faqA3 =>
      'Go to Overlay, select your script, and tap Launch Overlay. Then open TikTok. Position and resize the overlay window. Record within TikTok normally.';

  @override
  String get faqQ4 => 'How do I import a script?';

  @override
  String get faqA4 =>
      'Tap the + button and choose Import .txt. Select a plain text file from your device.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingGrantPermission => 'Grant Overlay Permission';

  @override
  String get onboarding1Title => 'Read. Record. Create.';

  @override
  String get onboarding1Body =>
      'TikPrompter displays your script as a smooth scrolling overlay while you record — your viewers will never know.';

  @override
  String get onboarding2Title => 'Overlay Any App';

  @override
  String get onboarding2Body =>
      'Float your script over TikTok, Instagram, or your camera app. Move and resize it exactly where you need it.';

  @override
  String get onboarding3Title => 'One Permission to Rule Them All';

  @override
  String get onboarding3Body =>
      'To display over other apps, TikPrompter needs the \"Draw Over Other Apps\" permission. We\'ll guide you through it now.';

  @override
  String get folderNewTitle => 'New Folder';

  @override
  String get folderNameHint => 'Folder name...';

  @override
  String get folderCreate => 'Create';

  @override
  String get folderDelete => 'Delete Folder';

  @override
  String get folderDeleteConfirm =>
      'Delete this folder? Scripts inside will become unfiled.';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';
}
