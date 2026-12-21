import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/routing/app_router.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HemaApp extends ConsumerStatefulWidget {
  const HemaApp({super.key, this.showDebugBanner = true, this.fontFamily});

  final bool showDebugBanner;
  final String? fontFamily;

  @override
  ConsumerState<HemaApp> createState() => _HemaAppState();
}

bool _inWidgetTest() {
  return WidgetsBinding.instance.runtimeType.toString().contains(
    'TestWidgetsFlutterBinding',
  );
}

class _HemaAppState extends ConsumerState<HemaApp> with WidgetsBindingObserver {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  ProviderSubscription<AsyncValue<AuthState?>>? _authSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!kShowAccount) {
        // C1/S2: with the account UI hidden nobody can see or leave a
        // session, so one kept from an earlier build is ended on this
        // device. Local training data stays untouched.
        unawaited(_signOutHiddenSession());
      }
      final service = ref.read(contentSyncServiceProvider);
      if (service != null) {
        ref.read(syncControllerProvider.notifier).sync();
      }
      ref.read(trainingSyncControllerProvider.notifier).sync();
      _authSub = ref.listenManual<AsyncValue<AuthState?>>(authStateProvider, (
        previous,
        next,
      ) {
        final event = next.asData?.value?.event;
        if (!kShowAccount) {
          if (event == AuthChangeEvent.signedIn) {
            unawaited(_signOutHiddenSession());
          }
          return;
        }
        if (event == AuthChangeEvent.signedIn ||
            event == AuthChangeEvent.tokenRefreshed ||
            event == AuthChangeEvent.userUpdated) {
          ref.read(trainingSyncControllerProvider.notifier).sync();
        }
      });
      if (_inWidgetTest()) return;
      _connectivitySub = Connectivity().onConnectivityChanged.listen(
        (results) {
          final online = results.any((r) => r != ConnectivityResult.none);
          if (online) {
            ref.read(trainingSyncControllerProvider.notifier).sync();
          }
        },
        onError: (_) {
          // Missing plugin implementation in widget tests / unsupported targets.
        },
      );
    });
  }

  Future<void> _signOutHiddenSession() async {
    try {
      await ref.read(authServiceProvider).signOutLocal();
    } catch (_) {
      // Best effort; training sync is disabled anyway while kShowAccount
      // is false.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(trainingSyncControllerProvider.notifier).sync();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connectivitySub?.cancel();
    _authSub?.close();
    super.dispose();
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
    final overrideLang = ref.watch(localeOverrideProvider);
    return MaterialApp.router(
      title: kAppName,
      theme: light,
      darkTheme: dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: widget.showDebugBanner,
      routerConfig: router,
      locale: overrideLang == null ? null : Locale(overrideLang),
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
