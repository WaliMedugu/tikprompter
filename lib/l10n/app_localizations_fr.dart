// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'TikPrompter';

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navCamera => 'Caméra';

  @override
  String get navOverlay => 'Superposition';

  @override
  String get navSettings => 'Réglages';

  @override
  String get libraryTitle => 'Scripts';

  @override
  String get libraryEmpty =>
      'Aucun script pour l\'instant.\nAppuyez sur + pour créer le premier.';

  @override
  String get librarySearch => 'Rechercher des scripts...';

  @override
  String get libraryNewScript => 'Nouveau script';

  @override
  String get libraryImportTxt => 'Importer .txt';

  @override
  String get libraryNewFolder => 'Nouveau dossier';

  @override
  String get libraryUncategorized => 'Non classé';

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
  String get editorNewScript => 'Nouveau script';

  @override
  String get editorEditScript => 'Modifier le script';

  @override
  String get editorTitleHint => 'Titre du script...';

  @override
  String get editorBodyHint => 'Commencez à écrire votre script ici...';

  @override
  String get editorSave => 'Enregistrer';

  @override
  String get editorSaved => 'Enregistré';

  @override
  String get editorSaving => 'Enregistrement...';

  @override
  String get editorDeleteConfirm => 'Supprimer ce script ?';

  @override
  String get editorDeleteBody => 'Cette action est irréversible.';

  @override
  String get editorDelete => 'Supprimer';

  @override
  String get editorCancel => 'Annuler';

  @override
  String get editorMoveToFolder => 'Déplacer vers un dossier';

  @override
  String get editorRemoveFromFolder => 'Retirer du dossier';

  @override
  String get cameraTitle => 'Caméra';

  @override
  String get cameraNoScript => 'Aucun script sélectionné';

  @override
  String get cameraPickScript => 'Choisir un script';

  @override
  String get cameraStart => 'Démarrer';

  @override
  String get cameraPause => 'Pause';

  @override
  String get cameraResume => 'Reprendre';

  @override
  String get cameraStop => 'Arrêter';

  @override
  String get cameraFront => 'Avant';

  @override
  String get cameraRear => 'Arrière';

  @override
  String cameraFps(int fps) {
    return '$fps IPS';
  }

  @override
  String get cameraScrollControls => 'Contrôles de défilement';

  @override
  String get cameraDisplaySettings => 'Paramètres d\'affichage';

  @override
  String get cameraVideoSaved => 'Vidéo enregistrée dans la galerie';

  @override
  String get overlayTitle => 'Mode superposition';

  @override
  String get overlayDescription =>
      'Affichez votre script par-dessus n\'importe quelle app — y compris TikTok.';

  @override
  String get overlayPickScript => 'Sélectionnez un script';

  @override
  String get overlayLaunch => 'Lancer la superposition';

  @override
  String get overlayStop => 'Arrêter la superposition';

  @override
  String get overlayActive => 'Superposition active';

  @override
  String get overlayPermissionRequired => 'Permission requise';

  @override
  String get overlayPermissionBody =>
      'TikPrompter a besoin de la permission pour s\'afficher par-dessus d\'autres apps.';

  @override
  String get overlayOpenSettings => 'Ouvrir les paramètres';

  @override
  String get overlayNoScript => 'Veuillez d\'abord sélectionner un script.';

  @override
  String get overlayAutoScrollUnavailable =>
      'Défilement automatique indisponible en mode superposition.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsAppearance => 'Apparence par défaut';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String get settingsTextColor => 'Couleur du texte';

  @override
  String get settingsBgOpacity => 'Opacité du fond';

  @override
  String get settingsScrollSpeed => 'Vitesse de défilement par défaut';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsFps => 'Fréquence d\'images par défaut';

  @override
  String get settingsHelp => 'Aide et FAQ';

  @override
  String get settingsVersion => 'Version';

  @override
  String get scrollManual => 'Manuel';

  @override
  String get scrollAuto => 'Automatique (par la voix)';

  @override
  String get textSizeSmall => 'Petit';

  @override
  String get textSizeMedium => 'Moyen';

  @override
  String get textSizeLarge => 'Grand';

  @override
  String get mirrorHorizontal => 'Miroir horizontal';

  @override
  String get mirrorVertical => 'Miroir vertical';

  @override
  String get opacityLabel => 'Opacité';

  @override
  String get speedLabel => 'Vitesse';

  @override
  String get permissionCamera => 'Permission de caméra requise.';

  @override
  String get permissionMic =>
      'Permission de microphone requise pour le défilement automatique.';

  @override
  String get permissionStorage => 'Permission de stockage requise.';

  @override
  String get faqQ1 => 'Comment fonctionne le défilement automatique ?';

  @override
  String get faqA1 =>
      'TikPrompter écoute le microphone. Quand vous marquez une pause, le défilement ralentit. Disponible uniquement en mode caméra.';

  @override
  String get faqQ2 => 'Mon script apparaîtra-t-il dans la vidéo ?';

  @override
  String get faqA2 =>
      'Non. Le script est affiché uniquement sur votre écran et n\'est jamais enregistré dans la vidéo.';

  @override
  String get faqQ3 => 'Comment utiliser la superposition avec TikTok ?';

  @override
  String get faqA3 =>
      'Allez dans Superposition, sélectionnez votre script et appuyez sur Lancer. Ouvrez ensuite TikTok.';

  @override
  String get faqQ4 => 'Comment importer un script ?';

  @override
  String get faqA4 =>
      'Appuyez sur + et choisissez Importer .txt. Sélectionnez un fichier texte brut.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingGrantPermission => 'Accorder la permission';

  @override
  String get onboarding1Title => 'Lisez. Enregistrez. Créez.';

  @override
  String get onboarding1Body =>
      'TikPrompter affiche votre script pendant l\'enregistrement. Vos spectateurs ne le verront jamais.';

  @override
  String get onboarding2Title => 'Superposez n\'importe quelle app';

  @override
  String get onboarding2Body =>
      'Flottez votre script sur TikTok, Instagram ou l\'appareil photo natif.';

  @override
  String get onboarding3Title => 'Une permission pour tout contrôler';

  @override
  String get onboarding3Body =>
      'Pour s\'afficher par-dessus d\'autres apps, TikPrompter a besoin de la permission \"Dessiner par-dessus les autres apps\".';

  @override
  String get folderNewTitle => 'Nouveau dossier';

  @override
  String get folderNameHint => 'Nom du dossier...';

  @override
  String get folderCreate => 'Créer';

  @override
  String get folderDelete => 'Supprimer le dossier';

  @override
  String get folderDeleteConfirm =>
      'Supprimer ce dossier ? Les scripts seront non classés.';

  @override
  String get confirm => 'Confirmer';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get close => 'Fermer';

  @override
  String get done => 'Terminé';
}
