import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import 'home_shell.dart';
import 'settings.dart';
import 'theme.dart';

class NomadApp extends ConsumerWidget {
  const NomadApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ref.watch(settingsProvider.select((s) => s.themeMode)),
      locale: locale,
      supportedLocales: appLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Français si le système est en français, anglais sinon.
      localeResolutionCallback: (system, supported) => resolveAppLocale(null, system ?? const Locale('en')),
      // Interrupteur de diagnostic, absent des versions publiées : `--dart-define=NOMAD_NO_SEMANTICS=true` retire
      // l'arbre d'accessibilité. Sous Windows, le moteur Flutter 3.41 plante (0xC0000005, dans
      // AccessibilityBridge::CreateRemoveReparentedNodesUpdate) quand un lecteur d'accessibilité interroge la
      // fenêtre pendant un changement d'écran.
      builder: _noSemantics ? (context, child) => ExcludeSemantics(child: child) : null,
      home: const HomeShell(),
    );
  }

  static const _noSemantics = bool.fromEnvironment('NOMAD_NO_SEMANTICS');
}
