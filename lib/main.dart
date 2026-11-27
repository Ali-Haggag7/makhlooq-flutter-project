import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'models/wildlife_models.dart';
import 'screens/home_shell.dart';
import 'screens/splash_screen.dart';
import 'state/app_controller.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = AppController();
  await controller.init();
  runApp(AnimalsWorldApp(controller: controller));
}

class AnimalsWorldApp extends StatelessWidget {
  final AppController controller;
  final bool skipSplash;

  const AnimalsWorldApp({
    super.key,
    required this.controller,
    this.skipSplash = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: controller,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'مَخلوق — Makhlooq',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.buildTheme(controller.themeMode),
            locale: controller.lang.locale,
            supportedLocales: const [
              Locale('ar'),
              Locale('en'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: skipSplash
                ? const HomeShell()
                : const MakhlooqSplashScreen(),
          );
        },
      ),
    );
  }
}
