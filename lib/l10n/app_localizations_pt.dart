// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'TikPrompter';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navCamera => 'Câmera';

  @override
  String get navOverlay => 'Sobreposição';

  @override
  String get navSettings => 'Configurações';

  @override
  String get libraryTitle => 'Roteiros';

  @override
  String get libraryEmpty =>
      'Sem roteiros ainda.\nToque em + para criar o primeiro.';

  @override
  String get librarySearch => 'Pesquisar roteiros...';

  @override
  String get libraryNewScript => 'Novo roteiro';

  @override
  String get libraryImportTxt => 'Importar .txt';

  @override
  String get libraryNewFolder => 'Nova pasta';

  @override
  String get libraryUncategorized => 'Sem categoria';

  @override
  String libraryScriptCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roteiros',
      one: '1 roteiro',
    );
    return '$_temp0';
  }

  @override
  String get editorNewScript => 'Novo roteiro';

  @override
  String get editorEditScript => 'Editar roteiro';

  @override
  String get editorTitleHint => 'Título do roteiro...';

  @override
  String get editorBodyHint => 'Comece a escrever seu roteiro aqui...';

  @override
  String get editorSave => 'Salvar';

  @override
  String get editorSaved => 'Salvo';

  @override
  String get editorSaving => 'Salvando...';

  @override
  String get editorDeleteConfirm => 'Excluir este roteiro?';

  @override
  String get editorDeleteBody => 'Esta ação não pode ser desfeita.';

  @override
  String get editorDelete => 'Excluir';

  @override
  String get editorCancel => 'Cancelar';

  @override
  String get editorMoveToFolder => 'Mover para pasta';

  @override
  String get editorRemoveFromFolder => 'Remover da pasta';

  @override
  String get cameraTitle => 'Câmera';

  @override
  String get cameraNoScript => 'Nenhum roteiro selecionado';

  @override
  String get cameraPickScript => 'Escolher roteiro';

  @override
  String get cameraStart => 'Iniciar';

  @override
  String get cameraPause => 'Pausar';

  @override
  String get cameraResume => 'Retomar';

  @override
  String get cameraStop => 'Parar';

  @override
  String get cameraFront => 'Frontal';

  @override
  String get cameraRear => 'Traseira';

  @override
  String cameraFps(int fps) {
    return '$fps FPS';
  }

  @override
  String get cameraScrollControls => 'Controles de rolagem';

  @override
  String get cameraDisplaySettings => 'Configurações de exibição';

  @override
  String get cameraVideoSaved => 'Vídeo salvo na galeria';

  @override
  String get overlayTitle => 'Modo sobreposição';

  @override
  String get overlayDescription =>
      'Exiba seu roteiro sobre qualquer app, incluindo TikTok.';

  @override
  String get overlayPickScript => 'Selecione um roteiro';

  @override
  String get overlayLaunch => 'Iniciar sobreposição';

  @override
  String get overlayStop => 'Parar sobreposição';

  @override
  String get overlayActive => 'Sobreposição ativa';

  @override
  String get overlayPermissionRequired => 'Permissão necessária';

  @override
  String get overlayPermissionBody =>
      'TikPrompter precisa de permissão para exibir sobre outros apps.';

  @override
  String get overlayOpenSettings => 'Abrir configurações';

  @override
  String get overlayNoScript => 'Selecione um roteiro primeiro.';

  @override
  String get overlayAutoScrollUnavailable =>
      'Rolagem automática indisponível no modo sobreposição.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsAppearance => 'Aparência padrão';

  @override
  String get settingsTextSize => 'Tamanho do texto';

  @override
  String get settingsTextColor => 'Cor do texto';

  @override
  String get settingsBgOpacity => 'Opacidade do fundo';

  @override
  String get settingsScrollSpeed => 'Velocidade de rolagem padrão';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsFps => 'Taxa de quadros padrão';

  @override
  String get settingsHelp => 'Ajuda e FAQ';

  @override
  String get settingsVersion => 'Versão';

  @override
  String get scrollManual => 'Manual';

  @override
  String get scrollAuto => 'Automático (por voz)';

  @override
  String get textSizeSmall => 'Pequeno';

  @override
  String get textSizeMedium => 'Médio';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get mirrorHorizontal => 'Espelho horizontal';

  @override
  String get mirrorVertical => 'Espelho vertical';

  @override
  String get opacityLabel => 'Opacidade';

  @override
  String get speedLabel => 'Velocidade';

  @override
  String get permissionCamera => 'Permissão de câmera necessária.';

  @override
  String get permissionMic =>
      'Permissão de microfone necessária para rolagem automática.';

  @override
  String get permissionStorage => 'Permissão de armazenamento necessária.';

  @override
  String get faqQ1 => 'Como funciona a rolagem automática?';

  @override
  String get faqA1 =>
      'O TikPrompter escuta o microfone. Quando você para de falar, a rolagem desacelera. Disponível apenas no modo câmera.';

  @override
  String get faqQ2 => 'Meu roteiro aparecerá no vídeo?';

  @override
  String get faqA2 =>
      'Não. O roteiro é exibido apenas na sua tela e nunca é gravado no vídeo.';

  @override
  String get faqQ3 => 'Como usar a sobreposição com o TikTok?';

  @override
  String get faqA3 =>
      'Vá para Sobreposição, selecione seu roteiro e toque em Iniciar. Depois abra o TikTok.';

  @override
  String get faqQ4 => 'Como importar um roteiro?';

  @override
  String get faqA4 =>
      'Toque em + e em Importar .txt. Selecione um arquivo de texto simples.';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingGetStarted => 'Começar';

  @override
  String get onboardingGrantPermission => 'Conceder permissão';

  @override
  String get onboarding1Title => 'Leia. Grave. Crie.';

  @override
  String get onboarding1Body =>
      'TikPrompter exibe seu roteiro enquanto você grava. Seu público nunca saberá.';

  @override
  String get onboarding2Title => 'Sobreponha qualquer app';

  @override
  String get onboarding2Body =>
      'Flutue seu roteiro sobre TikTok, Instagram ou a câmera nativa.';

  @override
  String get onboarding3Title => 'Uma permissão para tudo';

  @override
  String get onboarding3Body =>
      'Para exibir sobre outros apps, o TikPrompter precisa da permissão \"Desenhar sobre outros apps\".';

  @override
  String get folderNewTitle => 'Nova pasta';

  @override
  String get folderNameHint => 'Nome da pasta...';

  @override
  String get folderCreate => 'Criar';

  @override
  String get folderDelete => 'Excluir pasta';

  @override
  String get folderDeleteConfirm =>
      'Excluir esta pasta? Os roteiros ficarão sem categoria.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String get save => 'Salvar';

  @override
  String get close => 'Fechar';

  @override
  String get done => 'Concluído';
}
