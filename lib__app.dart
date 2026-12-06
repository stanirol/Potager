import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'state/app_state.dart';
import 'core/theme.dart';
import 'ui/onboarding_screen.dart';
import 'ui/home_shell.dart';

class PotagerApp extends StatelessWidget {
  const PotagerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Potager',
    debugShowCheckedModeBanner: false,
    theme: PotagerTheme.light,
    locale: const Locale('fr', 'FR'),
    supportedLocales: const [Locale('fr', 'FR')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: Consumer<AppState>(
      builder: (c, s, _) =>
          s.onboarded ? const HomeShell() : const OnboardingScreen(),
    ),
  );
}
