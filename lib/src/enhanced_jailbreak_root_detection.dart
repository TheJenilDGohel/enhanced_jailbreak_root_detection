import 'dart:io';

import 'package:flutter/foundation.dart';

import 'messages.g.dart';
import 'models/jailbreak_issue.dart';

/// Enhanced jailbreak and root detection plugin for Flutter.
///
/// This plugin provides comprehensive security checks for detecting jailbroken
/// iOS devices and rooted Android devices, including Frida detection, debugger
/// detection, and other security concerns.
///
/// Use the singleton [instance] to access all detection methods.
///
/// Example:
/// ```dart
/// final detection = EnhancedJailbreakRootDetection.instance;
/// final isJailBroken = await detection.isJailBroken;
/// if (isJailBroken) {
///   print('Device security is compromised!');
/// }
/// ```
class EnhancedJailbreakRootDetection {
  /// Creates an instance of [EnhancedJailbreakRootDetection].
  ///
  /// An optional [api] can be provided for testing.
  EnhancedJailbreakRootDetection({JailbreakRootDetectionApi? api})
      : _api = api ?? JailbreakRootDetectionApi();

  final JailbreakRootDetectionApi _api;

  static final EnhancedJailbreakRootDetection _instance =
      EnhancedJailbreakRootDetection();

  /// Returns the singleton instance of [EnhancedJailbreakRootDetection].
  static EnhancedJailbreakRootDetection get instance => _instance;

  /// Performs comprehensive security checks and returns all detected issues.
  ///
  /// This method runs all available security checks and returns a list of
  /// [JailbreakIssue] enums representing detected security concerns.
  ///
  /// Supported on both Android and iOS platforms.
  ///
  /// Returns an empty list if no issues are detected.
  ///
  /// Example:
  /// ```dart
  /// final issues = await EnhancedJailbreakRootDetection.instance.checkForIssues;
  /// for (var issue in issues) {
  ///   print('Detected issue: $issue');
  /// }
  /// ```
  Future<List<JailbreakIssue>> get checkForIssues async {
    final issues = await _api.checkForIssues();

    return issues.map(JailbreakIssue.fromString).toList();
  }

  /// Checks if the device is jailbroken (iOS) or rooted (Android).
  ///
  /// Returns `true` if jailbreak or root access is detected, `false` otherwise.
  ///
  /// **Platform Support:** iOS and Android
  ///
  /// On Android, this uses RootBeer library to detect:
  /// - Root management apps (SuperSU, Magisk, etc.)
  /// - Root cloaking apps
  /// - Dangerous system properties
  /// - Root native binaries (su, busybox)
  ///
  /// On iOS, this uses IOSSecuritySuite to detect:
  /// - Cydia installation
  /// - Jailbreak file paths
  /// - Suspicious dylibs
  ///
  /// Example:
  /// ```dart
  /// final isJailBroken = await EnhancedJailbreakRootDetection.instance.isJailBroken;
  /// if (isJailBroken) {
  ///   // Handle compromised device
  /// }
  /// ```
  Future<bool> get isJailBroken async => await _api.isJailBroken();

  /// Checks if the device is a real physical device or an emulator/simulator.
  ///
  /// Returns `true` if running on a real device, `false` if running on emulator/simulator.
  ///
  /// **Platform Support:** iOS and Android
  ///
  /// This check is important because emulators are often used for:
  /// - App analysis and reverse engineering
  /// - Automated attacks
  /// - Testing fraud scenarios
  ///
  /// Example:
  /// ```dart
  /// final isRealDevice = await EnhancedJailbreakRootDetection.instance.isRealDevice;
  /// if (!isRealDevice) {
  ///   print('Running on emulator/simulator');
  /// }
  /// ```
  Future<bool> get isRealDevice async => await _api.isRealDevice();

  /// Checks if developer mode is enabled on the device.
  ///
  /// Returns `true` if developer mode is enabled, `false` otherwise.
  ///
  /// **Platform Support:** Android only (returns `false` on iOS)
  ///
  /// Developer mode on Android enables:
  /// - USB debugging
  /// - Mock locations
  /// - Install from unknown sources
  ///
  /// Example:
  /// ```dart
  /// final isDevMode = await EnhancedJailbreakRootDetection.instance.isDevMode;
  /// if (isDevMode) {
  ///   print('Developer mode is enabled');
  /// }
  /// ```
  Future<bool> get isDevMode async => await _api.isDevMode();

  /// Checks if a debugger is attached to the application.
  ///
  /// Returns `true` if a debugger is detected, `false` otherwise.
  ///
  /// **Platform Support:** iOS and Android
  ///
  /// On Android, uses ptrace to detect debugging.
  /// On iOS, uses IOSSecuritySuite debugger detection.
  ///
  /// Example:
  /// ```dart
  /// final isDebugged = await EnhancedJailbreakRootDetection.instance.isDebugged;
  /// if (isDebugged) {
  ///   print('Debugger detected!');
  /// }
  /// ```
  Future<bool> get isDebugged async => await _api.isDebugged();

  /// Checks if the application binary or package has been tampered with.
  ///
  /// Returns `true` if tampering is detected, `false` otherwise.
  ///
  /// **Platform Support:** iOS and Android
  ///
  /// - On iOS, verifies the app's code signature and bundle ID.
  /// - On Android, pass either the expected package name or a 64-character
  ///   hex APK signing certificate SHA-256 digest.
  ///
  /// **Parameters:**
  /// - [bundleId]: Your app's bundle identifier (iOS) or package name /
  ///   signing certificate SHA-256 digest (Android)
  ///
  /// Example:
  /// ```dart
  /// const bundleId = 'com.example.myapp';
  /// final isTampered = await EnhancedJailbreakRootDetection.instance.isTampered(bundleId);
  /// if (isTampered) {
  ///   print('App binary has been tampered with!');
  /// }
  /// ```
  Future<bool> isTampered(String bundleId) async =>
      await _api.isTampered(bundleId);

  /// Checks if the application is installed on external storage.
  ///
  /// Returns `true` if installed on external storage, `false` otherwise.
  ///
  /// **Platform Support:** Android only (returns `false` on iOS)
  ///
  /// Apps on external storage are more vulnerable because:
  /// - External storage can be removed/replaced
  /// - Files are accessible without root
  /// - Lower security guarantees
  ///
  /// Example:
  /// ```dart
  /// final isOnExternalStorage = await EnhancedJailbreakRootDetection.instance.isOnExternalStorage;
  /// if (isOnExternalStorage) {
  ///   print('App is on external storage - security risk!');
  /// }
  /// ```
  Future<bool> get isOnExternalStorage async =>
      await _api.isOnExternalStorage();

  /// Checks if the device is using an HTTP/HTTPS proxy.
  ///
  /// Returns `true` if a proxy is detected, `false` otherwise.
  ///
  /// **Platform Support:** iOS and Android
  Future<bool> get isProxied async => await _api.isProxied();

  /// Override for testing purposes.
  @visibleForTesting
  bool? debugIsAndroidOverride;

  bool get _isAndroid => debugIsAndroidOverride ?? Platform.isAndroid;

  /// Performs a comprehensive trust check combining multiple security indicators.
  ///
  /// Returns `true` if the device/app is **NOT** trustworthy, `false` if trustworthy.
  ///
  /// **Platform Support:** iOS and Android
  ///
  /// This combines checks for:
  /// - Jailbreak/root detection
  /// - Real device verification
  /// - External storage (Android only)
  ///
  /// On Android: Returns `true` if jailbroken OR emulator OR external storage
  /// On iOS: Returns `true` if jailbroken OR simulator
  Future<bool> get isNotTrust async {
    try {
      final bool jailBroken = await isJailBroken;
      final bool realDevice = await isRealDevice;
      if (_isAndroid) {
        final bool onExternalStorage = await isOnExternalStorage;
        return jailBroken || !realDevice || onExternalStorage;
      }
      return jailBroken || !realDevice;
    } catch (e) {
      return true;
    }
  }
}
