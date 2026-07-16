// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'TikPrompter';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navCamera => 'Cámara';

  @override
  String get navOverlay => 'Superposición';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get libraryTitle => 'Guiones';

  @override
  String get libraryEmpty => 'Sin guiones aún.\nToca + para crear el primero.';

  @override
  String get librarySearch => 'Buscar guiones...';

  @override
  String get libraryNewScript => 'Nuevo guión';

  @override
  String get libraryImportTxt => 'Importar .txt';

  @override
  String get libraryNewFolder => 'Nueva carpeta';

  @override
  String get libraryUncategorized => 'Sin categoría';

  @override
  String libraryScriptCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guiones',
      one: '1 guión',
    );
    return '$_temp0';
  }

  @override
  String get editorNewScript => 'Nuevo guión';

  @override
  String get editorEditScript => 'Editar guión';

  @override
  String get editorTitleHint => 'Título del guión...';

  @override
  String get editorBodyHint => 'Empieza a escribir tu guión aquí...';

  @override
  String get editorSave => 'Guardar';

  @override
  String get editorSaved => 'Guardado';

  @override
  String get editorSaving => 'Guardando...';

  @override
  String get editorDeleteConfirm => '¿Eliminar este guión?';

  @override
  String get editorDeleteBody => 'Esta acción no se puede deshacer.';

  @override
  String get editorDelete => 'Eliminar';

  @override
  String get editorCancel => 'Cancelar';

  @override
  String get editorMoveToFolder => 'Mover a carpeta';

  @override
  String get editorRemoveFromFolder => 'Quitar de carpeta';

  @override
  String get cameraTitle => 'Cámara';

  @override
  String get cameraNoScript => 'Sin guión seleccionado';

  @override
  String get cameraPickScript => 'Elegir guión';

  @override
  String get cameraStart => 'Iniciar';

  @override
  String get cameraPause => 'Pausar';

  @override
  String get cameraResume => 'Reanudar';

  @override
  String get cameraStop => 'Detener';

  @override
  String get cameraFront => 'Frontal';

  @override
  String get cameraRear => 'Trasera';

  @override
  String cameraFps(int fps) {
    return '$fps FPS';
  }

  @override
  String get cameraScrollControls => 'Control de desplazamiento';

  @override
  String get cameraDisplaySettings => 'Ajustes de pantalla';

  @override
  String get cameraVideoSaved => 'Video guardado en la galería';

  @override
  String get overlayTitle => 'Modo superposición';

  @override
  String get overlayDescription =>
      'Muestra tu guión sobre cualquier app, incluyendo TikTok.';

  @override
  String get overlayPickScript => 'Selecciona un guión';

  @override
  String get overlayLaunch => 'Lanzar superposición';

  @override
  String get overlayStop => 'Detener superposición';

  @override
  String get overlayActive => 'Superposición activa';

  @override
  String get overlayPermissionRequired => 'Permiso requerido';

  @override
  String get overlayPermissionBody =>
      'TikPrompter necesita permiso para dibujar sobre otras apps.';

  @override
  String get overlayOpenSettings => 'Abrir ajustes';

  @override
  String get overlayNoScript => 'Selecciona un guión primero.';

  @override
  String get overlayAutoScrollUnavailable =>
      'Desplazamiento automático no disponible en modo superposición.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia predeterminada';

  @override
  String get settingsTextSize => 'Tamaño de texto';

  @override
  String get settingsTextColor => 'Color de texto';

  @override
  String get settingsBgOpacity => 'Opacidad del fondo';

  @override
  String get settingsScrollSpeed => 'Velocidad de desplazamiento';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsFps => 'Fotogramas por segundo';

  @override
  String get settingsHelp => 'Ayuda y FAQ';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get scrollManual => 'Manual';

  @override
  String get scrollAuto => 'Automático (por voz)';

  @override
  String get textSizeSmall => 'Pequeño';

  @override
  String get textSizeMedium => 'Mediano';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get mirrorHorizontal => 'Espejo horizontal';

  @override
  String get mirrorVertical => 'Espejo vertical';

  @override
  String get opacityLabel => 'Opacidad';

  @override
  String get speedLabel => 'Velocidad';

  @override
  String get permissionCamera => 'Se requiere permiso de cámara.';

  @override
  String get permissionMic => 'Se requiere permiso de micrófono.';

  @override
  String get permissionStorage => 'Se requiere permiso de almacenamiento.';

  @override
  String get faqQ1 => '¿Cómo funciona el desplazamiento automático?';

  @override
  String get faqA1 =>
      'TikPrompter escucha el micrófono. Cuando haces pausa, el texto se detiene. Solo disponible en modo cámara.';

  @override
  String get faqQ2 => '¿Mi guión aparecerá en el video?';

  @override
  String get faqA2 =>
      'No. El guión solo se muestra en tu pantalla y nunca se graba en el video.';

  @override
  String get faqQ3 => '¿Cómo uso la superposición con TikTok?';

  @override
  String get faqA3 =>
      'Ve a Superposición, selecciona tu guión y toca Lanzar. Luego abre TikTok.';

  @override
  String get faqQ4 => '¿Cómo importo un guión?';

  @override
  String get faqA4 =>
      'Toca + e Importar .txt. Selecciona un archivo de texto plano.';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingGetStarted => 'Comenzar';

  @override
  String get onboardingGrantPermission => 'Conceder permiso';

  @override
  String get onboarding1Title => 'Lee. Graba. Crea.';

  @override
  String get onboarding1Body =>
      'TikPrompter muestra tu guión mientras grabas. Tus espectadores nunca lo sabrán.';

  @override
  String get onboarding2Title => 'Superpón cualquier app';

  @override
  String get onboarding2Body =>
      'Flota tu guión sobre TikTok, Instagram o la cámara nativa.';

  @override
  String get onboarding3Title => 'Un permiso para gobernarlos a todos';

  @override
  String get onboarding3Body =>
      'Para mostrar sobre otras apps, TikPrompter necesita el permiso \"Dibujar sobre otras apps\".';

  @override
  String get folderNewTitle => 'Nueva carpeta';

  @override
  String get folderNameHint => 'Nombre de carpeta...';

  @override
  String get folderCreate => 'Crear';

  @override
  String get folderDelete => 'Eliminar carpeta';

  @override
  String get folderDeleteConfirm =>
      '¿Eliminar esta carpeta? Los guiones quedarán sin categoría.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get close => 'Cerrar';

  @override
  String get done => 'Listo';
}
