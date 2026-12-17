/// App name and version shown in the UI. See docs/VERSIONING.md.
///
/// The visible version name counts 1.0, 1.01, 1.02, … per build; 2.0 only
/// on Kim's command. Keep in sync (a test checks it):
/// - pubspec.yaml `version:` semver twin + build number,
/// - android/app/build.gradle.kts `versionName`,
/// - ios/Runner/Info.plist `CFBundleShortVersionString`.
library;

const kAppName = 'Medieval Fencing Masters';

/// Visible version name, e.g. "1.0", "1.01".
const kAppVersionName = '1.03';

/// Build number (Android versionCode base, iOS CFBundleVersion). Always up.
const kAppBuildNumber = 5;

/// pubspec needs semver: "1.0" -> "1.0.0", "1.01" -> "1.1.0", "1.12" -> "1.12.0".
String semverForVersionName(String name) {
  final parts = name.split('.');
  final major = int.parse(parts[0]);
  final minor = parts.length > 1 ? int.parse(parts[1]) : 0;
  return '$major.$minor.0';
}

/// Valid as Android versionName and iOS CFBundleShortVersionString
/// (iOS: up to three period-separated integers; "1.01" is fine).
bool isValidVersionName(String name) =>
    RegExp(r'^\d+\.\d{1,2}$').hasMatch(name);
