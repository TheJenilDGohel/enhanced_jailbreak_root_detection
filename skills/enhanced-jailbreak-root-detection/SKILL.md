---
name: enhanced-jailbreak-root-detection
description: Integrate and use enhanced_jailbreak_root_detection in Flutter apps for Android/iOS root, jailbreak, Frida, proxy, debugger, emulator, and tampering detection.
---

# enhanced_jailbreak_root_detection Skill

Use this skill when integrating or troubleshooting `enhanced_jailbreak_root_detection` in a Flutter project.

## API Overview

Import the package:
```dart
import 'package:enhanced_jailbreak_root_detection/enhanced_jailbreak_root_detection.dart';
```

Access via singleton:
```dart
final detection = EnhancedJailbreakRootDetection.instance;
```

### Available Methods
- `detection.isNotTrust` (`Future<bool>`): Returns `true` if jailbroken/rooted, emulator/simulator, or (on Android) installed on external storage.
- `detection.checkForIssues` (`Future<List<JailbreakIssue>>`): Returns all detected `JailbreakIssue` values.
- `detection.isJailBroken` (`Future<bool>`): Root/jailbreak + Frida + Magisk/KernelSU/APatch/Zygisk/LSPosed + iOS rootless `/var/jb` checks.
- `detection.isRealDevice` (`Future<bool>`): `false` on emulators/simulators.
- `detection.isDebugged` (`Future<bool>`): `true` if a debugger is attached.
- `detection.isProxied` (`Future<bool>`): `true` if an HTTP/HTTPS proxy is configured.
- `detection.isTampered(String bundleIdOrSha256)` (`Future<bool>`):
  - **iOS**: Pass the app's bundle ID (e.g., `com.example.app`).
  - **Android**: Pass the expected package name OR a 64-character hex SHA-256 signing certificate digest.
- `detection.isDevMode` (`Future<bool>`): Android only (`false` on iOS).
- `detection.isOnExternalStorage` (`Future<bool>`): Android only (`false` on iOS).

## Testing

`EnhancedJailbreakRootDetection` accepts an optional `JailbreakRootDetectionApi` in its constructor for unit testing without platform channels:
```dart
final detection = EnhancedJailbreakRootDetection(api: mockApi);
```
