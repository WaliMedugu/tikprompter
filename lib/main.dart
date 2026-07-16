import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/home/home_screen.dart';
import 'services/database_service.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseService.instance.database;
  await SettingsService.instance.init();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF0D0F1A),
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  runApp(const TikPrompterApp());
}

class TikPrompterApp extends StatefulWidget {
  const TikPrompterApp({super.key});

  static void setLocale(BuildContext context, Locale locale) {
    _TikPrompterAppState? state =
        context.findAncestorStateOfType<_TikPrompterAppState>();
    state?.setLocale(locale);
  }

  @override
  State<TikPrompterApp> createState() => _TikPrompterAppState();
}

class _TikPrompterAppState extends State<TikPrompterApp> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    final lang = SettingsService.instance.language;
    _locale = Locale(lang);
  }

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsService.instance;

    return MaterialApp(
      title: 'TikPrompter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
        Locale('pt'),
        Locale('hi'),
        Locale('fr'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: settings.onboardingComplete
          ? const HomeScreen()
          : const OnboardingScreen(),
    );
  }
}
