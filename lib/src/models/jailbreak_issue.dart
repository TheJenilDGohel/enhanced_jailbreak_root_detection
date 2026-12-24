/// Represents various security issues that can be detected on a device.
///
/// This enum covers jailbreak/root detection, debugging tools, and other
/// security concerns on both Android and iOS platforms.
enum JailbreakIssue {
  /// Device is jailbroken (iOS) or rooted (Android).
  jailbreak,

  /// Device is not a real physical device (emulator/simulator detected).
  notRealDevice,

  /// Network traffic is being proxied or intercepted.
  proxied,

  /// A debugger is attached to the application.
  debugged,

  /// Developer mode is enabled on the device (Android).
  devMode,

  /// Application is being reverse engineered.
  reverseEngineered,

  /// Frida instrumentation framework detected (Android/iOS).
  fridaFound,

  /// Cydia package manager detected (iOS jailbreak indicator).
  cydiaFound,

  /// Application binary has been tampered with (iOS).
  tampered,

  /// Application is installed on external storage (Android).
  onExternalStorage,

  /// Unknown or unclassified security issue.
  unknown,

  /// Magisk root management installation detected (Android).
  /// Appended to preserve the indices of all existing values.
  magiskFound;

  /// Converts a string value to its corresponding [JailbreakIssue] enum.
  ///
  /// Returns [JailbreakIssue.unknown] if the value doesn't match any known issue.
  static JailbreakIssue fromString(String value) {
    switch (value) {
      case 'jailbreak':
        return JailbreakIssue.jailbreak;
      case 'notRealDevice':
        return JailbreakIssue.notRealDevice;
      case 'proxied':
        return JailbreakIssue.proxied;
      case 'debugged':
        return JailbreakIssue.debugged;
      case 'devMode':
        return JailbreakIssue.devMode;
      case 'reverseEngineered':
        return JailbreakIssue.reverseEngineered;
      case 'fridaFound':
        return JailbreakIssue.fridaFound;
      case 'cydiaFound':
        return JailbreakIssue.cydiaFound;
      case 'tampered':
        return JailbreakIssue.tampered;
      case 'onExternalStorage':
        return JailbreakIssue.onExternalStorage;
      case 'magiskFound':
        return JailbreakIssue.magiskFound;
      default:
        return JailbreakIssue.unknown;
    }
  }
}
