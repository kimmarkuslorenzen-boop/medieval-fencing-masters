import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/routing/app_router.dart';
import 'package:hema_app/theme/app_theme.dart';

class HemaApp extends ConsumerStatefulWidget {
  const HemaApp({
    super.key,
    this.showDebugBanner = true,
    this.fontFamily,
  });

  final bool showDebugBanner;
  final String? fontFamily;

  @override
  ConsumerState<HemaApp> createState() => _HemaAppState();
}

class _HemaAppState extends ConsumerState<HemaApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final service = ref.read(contentSyncServiceProvider);
      if (service != null) {
        ref.read(syncControllerProvider.notifier).sync();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    var light = AppTheme.light();
    var dark = AppTheme.dark();
    final family = widget.fontFamily;
    if (family != null) {
      light = light.copyWith(
        textTheme: light.textTheme.apply(fontFamily: family),
        primaryTextTheme: light.primaryTextTheme.apply(fontFamily: family),
      );
      dark = dark.copyWith(
        textTheme: dark.textTheme.apply(fontFamily: family),
        primaryTextTheme: dark.primaryTextTheme.apply(fontFamily: family),
      );
    }
    return MaterialApp.router(
      title: 'HEMA',
      theme: light,
      darkTheme: dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: widget.showDebugBanner,
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
