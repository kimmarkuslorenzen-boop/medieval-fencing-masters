import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/about/about_screen.dart';

void main() {
  test('version name is valid for Android and iOS', () {
    expect(kAppVersionName, '1.03');
    expect(isValidVersionName(kAppVersionName), isTrue);
    for (final ok in ['1.0', '1.01', '1.10', '2.0']) {
      expect(isValidVersionName(ok), isTrue, reason: ok);
    }
    for (final bad in ['1', '1.0.0.1', '1.0-beta', 'v1.0', '1.001']) {
      expect(isValidVersionName(bad), isFalse, reason: bad);
    }
    expect(semverForVersionName('1.0'), '1.0.0');
    expect(semverForVersionName('1.01'), '1.1.0');
    expect(semverForVersionName('1.12'), '1.12.0');
  });

  test('pubspec, Android and iOS carry the same version', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final m = RegExp(
      r'^version:\s*(\S+)\+(\d+)\s*$',
      multiLine: true,
    ).firstMatch(pubspec)!;
    expect(m.group(1), semverForVersionName(kAppVersionName));
    expect(int.parse(m.group(2)!), kAppBuildNumber);
    expect(kAppBuildNumber, greaterThan(1), reason: 'build 1 was 0.1.0');

    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradle, contains('versionName = "$kAppVersionName"'));

    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    final short = RegExp(
      r'<key>CFBundleShortVersionString</key>\s*<string>([^<]*)</string>',
    ).firstMatch(plist)!;
    expect(short.group(1), kAppVersionName);
    expect(RegExp(r'^\d+(\.\d+){0,2}$').hasMatch(short.group(1)!), isTrue);
  });

  test('app name everywhere, ids unchanged', () {
    expect(kAppName, 'Medieval Fencing Masters');
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(manifest, contains('android:label="Medieval Fencing Masters"'));
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradle, contains('applicationId = "de.hema.app.hema_app"'));
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    expect(plist, contains('<string>Medieval Fencing Masters</string>'));
    expect(
      File('web/index.html').readAsStringSync(),
      contains('<title>Medieval Fencing Masters</title>'),
    );
    expect(
      File('web/manifest.json').readAsStringSync(),
      contains('"name": "Medieval Fencing Masters"'),
    );
  });

  test('account UI is switched off since 1.0', () {
    expect(kShowAccount, isFalse);
  });

  testWidgets('About shows "Version 1.03 (Build 5)"', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('de'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: AboutScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Version 1.03 (Build 5)'), findsOneWidget);
    expect(find.text('Medieval Fencing Masters'), findsOneWidget);
    expect(find.text('Über die App'), findsOneWidget);
  });
}
