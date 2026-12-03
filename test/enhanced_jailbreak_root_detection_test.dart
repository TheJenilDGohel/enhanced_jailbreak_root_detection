import 'package:enhanced_jailbreak_root_detection/enhanced_jailbreak_root_detection.dart';
import 'package:enhanced_jailbreak_root_detection/src/messages.g.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeJailbreakRootDetectionApi implements JailbreakRootDetectionApi {
  final List<String> calls = [];
  String? lastBundleId;
  bool throwException = false;

  List<String> issuesResult = [];
  bool isJailBrokenResult = false;
  bool isRealDeviceResult = false;
  bool isDevModeResult = false;
  bool isDebuggedResult = false;
  bool isTamperedResult = false;
  bool isOnExternalStorageResult = false;
  bool isProxiedResult = false;

  void _checkError() {
    if (throwException) {
      throw PlatformException(code: 'ERROR', message: 'Test exception');
    }
  }

  @override
  Future<List<String>> checkForIssues() async {
    calls.add('checkForIssues');
    _checkError();
    return issuesResult;
  }

  @override
  Future<bool> isJailBroken() async {
    calls.add('isJailBroken');
    _checkError();
    return isJailBrokenResult;
  }

  @override
  Future<bool> isRealDevice() async {
    calls.add('isRealDevice');
    _checkError();
    return isRealDeviceResult;
  }

  @override
  Future<bool> isDevMode() async {
    calls.add('isDevMode');
    _checkError();
    return isDevModeResult;
  }

  @override
  Future<bool> isDebugged() async {
    calls.add('isDebugged');
    _checkError();
    return isDebuggedResult;
  }

  @override
  Future<bool> isTampered(String bundleId) async {
    calls.add('isTampered');
    lastBundleId = bundleId;
    _checkError();
    return isTamperedResult;
  }

  @override
  Future<bool> isOnExternalStorage() async {
    calls.add('isOnExternalStorage');
    _checkError();
    return isOnExternalStorageResult;
  }

  @override
  Future<bool> isProxied() async {
    calls.add('isProxied');
    _checkError();
    return isProxiedResult;
  }

  @override
  // ignore: non_constant_identifier_names
  BinaryMessenger? get pigeonVar_binaryMessenger => null;

  @override
  // ignore: non_constant_identifier_names
  String get pigeonVar_messageChannelSuffix => '';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('JailbreakIssue', () {
    test('fromString returns correct enum values', () {
      expect(JailbreakIssue.fromString("jailbreak"), JailbreakIssue.jailbreak);
      expect(JailbreakIssue.fromString("notRealDevice"),
          JailbreakIssue.notRealDevice);
      expect(JailbreakIssue.fromString("proxied"), JailbreakIssue.proxied);
      expect(JailbreakIssue.fromString("debugged"), JailbreakIssue.debugged);
      expect(JailbreakIssue.fromString("devMode"), JailbreakIssue.devMode);
      expect(JailbreakIssue.fromString("reverseEngineered"),
          JailbreakIssue.reverseEngineered);
      expect(
          JailbreakIssue.fromString("fridaFound"), JailbreakIssue.fridaFound);
      expect(
          JailbreakIssue.fromString("cydiaFound"), JailbreakIssue.cydiaFound);
      expect(JailbreakIssue.fromString("tampered"), JailbreakIssue.tampered);
      expect(JailbreakIssue.fromString("onExternalStorage"),
          JailbreakIssue.onExternalStorage);

      // Unknown values should return unknown
      expect(
          JailbreakIssue.fromString("unknown_value"), JailbreakIssue.unknown);
      expect(JailbreakIssue.fromString(""), JailbreakIssue.unknown);
    });
  });

  group('EnhancedJailbreakRootDetection', () {
    late _FakeJailbreakRootDetectionApi fakeApi;
    late EnhancedJailbreakRootDetection detection;

    setUp(() {
      fakeApi = _FakeJailbreakRootDetectionApi();
      detection = EnhancedJailbreakRootDetection(api: fakeApi);
    });

    tearDown(() {
      detection.debugIsAndroidOverride = null;
    });

    group('checkForIssues', () {
      test('returns mapped issues when api returns a valid list', () async {
        fakeApi.issuesResult = [
          "jailbreak",
          "proxied",
          "unknown_issue",
        ];

        final issues = await detection.checkForIssues;

        expect(fakeApi.calls, ['checkForIssues']);
        expect(issues, [
          JailbreakIssue.jailbreak,
          JailbreakIssue.proxied,
          JailbreakIssue.unknown,
        ]);
      });

      test('handles empty list from api', () async {
        fakeApi.issuesResult = [];

        final issues = await detection.checkForIssues;

        expect(issues, isEmpty);
      });
    });

    test('isJailBroken returns correct value', () async {
      fakeApi.isJailBrokenResult = true;
      expect(await detection.isJailBroken, isTrue);
      expect(fakeApi.calls, ['isJailBroken']);

      fakeApi.calls.clear();
      fakeApi.isJailBrokenResult = false;
      expect(await detection.isJailBroken, isFalse);
    });

    test('isRealDevice returns correct value', () async {
      fakeApi.isRealDeviceResult = true;
      expect(await detection.isRealDevice, isTrue);
      expect(fakeApi.calls, ['isRealDevice']);

      fakeApi.calls.clear();
      fakeApi.isRealDeviceResult = false;
      expect(await detection.isRealDevice, isFalse);
    });

    test('isDevMode returns correct value', () async {
      fakeApi.isDevModeResult = true;
      expect(await detection.isDevMode, isTrue);
      expect(fakeApi.calls, ['isDevMode']);

      fakeApi.calls.clear();
      fakeApi.isDevModeResult = false;
      expect(await detection.isDevMode, isFalse);
    });

    test('isDebugged returns correct value', () async {
      fakeApi.isDebuggedResult = true;
      expect(await detection.isDebugged, isTrue);
      expect(fakeApi.calls, ['isDebugged']);

      fakeApi.calls.clear();
      fakeApi.isDebuggedResult = false;
      expect(await detection.isDebugged, isFalse);
    });

    test('isTampered returns correct value', () async {
      fakeApi.isTamperedResult = true;
      const bundleId = 'com.example.app';
      expect(await detection.isTampered(bundleId), isTrue);
      expect(fakeApi.calls, ['isTampered']);
      expect(fakeApi.lastBundleId, bundleId);

      fakeApi.calls.clear();
      fakeApi.isTamperedResult = false;
      expect(await detection.isTampered(bundleId), isFalse);
    });

    test('isOnExternalStorage returns correct value', () async {
      fakeApi.isOnExternalStorageResult = true;
      expect(await detection.isOnExternalStorage, isTrue);
      expect(fakeApi.calls, ['isOnExternalStorage']);

      fakeApi.calls.clear();
      fakeApi.isOnExternalStorageResult = false;
      expect(await detection.isOnExternalStorage, isFalse);
    });

    test('isProxied returns correct value', () async {
      fakeApi.isProxiedResult = true;
      expect(await detection.isProxied, isTrue);
      expect(fakeApi.calls, ['isProxied']);

      fakeApi.calls.clear();
      fakeApi.isProxiedResult = false;
      expect(await detection.isProxied, isFalse);
    });

    group('isNotTrust', () {
      test('returns true when an error occurs during checks', () async {
        fakeApi.throwException = true;
        expect(await detection.isNotTrust, isTrue);
      });

      test('calculates correct value based on individual checks (Generic)',
          () async {
        // Case 1: Jailbroken
        fakeApi.isJailBrokenResult = true;
        fakeApi.isRealDeviceResult = true;
        fakeApi.isOnExternalStorageResult = false;
        expect(await detection.isNotTrust, isTrue);

        // Case 2: Not Real Device (Emulator)
        fakeApi.isJailBrokenResult = false;
        fakeApi.isRealDeviceResult = false;
        fakeApi.isOnExternalStorageResult = false;
        expect(await detection.isNotTrust, isTrue);
      });

      test(
          'returns false when device is trusted (not jailbroken, real device, not android)',
          () async {
        detection.debugIsAndroidOverride = false;
        fakeApi.isJailBrokenResult = false;
        fakeApi.isRealDeviceResult = true;
        fakeApi.isOnExternalStorageResult = true;

        expect(await detection.isNotTrust, isFalse);
      });

      group('Platform.isAndroid branching', () {
        test(
            'returns false when device is trusted (not jailbroken, real device, not on external storage)',
            () async {
          detection.debugIsAndroidOverride = true;
          fakeApi.isJailBrokenResult = false;
          fakeApi.isRealDeviceResult = true;
          fakeApi.isOnExternalStorageResult = false;

          expect(await detection.isNotTrust, isFalse);
        });

        test(
            'returns true when device is on external storage (Android specific)',
            () async {
          detection.debugIsAndroidOverride = true;
          fakeApi.isJailBrokenResult = false;
          fakeApi.isRealDeviceResult = true;
          fakeApi.isOnExternalStorageResult = true;

          expect(await detection.isNotTrust, isTrue);
        });
      });
    });
  });
}
