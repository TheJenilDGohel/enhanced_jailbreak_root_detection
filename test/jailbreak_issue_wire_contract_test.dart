import 'package:enhanced_jailbreak_root_detection/enhanced_jailbreak_root_detection.dart';
import 'package:enhanced_jailbreak_root_detection/src/messages.g.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Pigeon reply preserves native issue identity and order', () async {
    const channel = BasicMessageChannel<Object?>(
      'dev.flutter.pigeon.enhanced_jailbreak_root_detection.JailbreakRootDetectionApi.checkForIssues',
      JailbreakRootDetectionApi.pigeonChannelCodec,
    );
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

    const nativeIssues = [
      'jailbreak',
      'fridaFound',
      'debugged',
      'devMode',
      'magiskFound',
      'notRealDevice',
      'onExternalStorage',
      'proxied',
      'reverseEngineered',
      'cydiaFound',
      'tampered',
      'futureIssue',
      '',
      'magiskFound',
    ];
    var calls = 0;
    messenger.setMockDecodedMessageHandler<Object?>(channel, (message) async {
      expect(message, isNull);
      calls++;
      return [nativeIssues];
    });
    addTearDown(() {
      messenger.setMockDecodedMessageHandler<Object?>(channel, null);
    });

    final detection = EnhancedJailbreakRootDetection(
      api: JailbreakRootDetectionApi(binaryMessenger: messenger),
    );
    final issues = await detection.checkForIssues;

    expect(calls, 1);
    expect(
      issues.map((issue) => issue.name),
      [
        'jailbreak',
        'fridaFound',
        'debugged',
        'devMode',
        'magiskFound',
        'notRealDevice',
        'onExternalStorage',
        'proxied',
        'reverseEngineered',
        'cydiaFound',
        'tampered',
        'unknown',
        'unknown',
        'magiskFound',
      ],
    );
  });

  test('existing enum indices stay stable when adding Magisk', () {
    expect(
      JailbreakIssue.values.map((issue) => issue.name),
      [
        'jailbreak',
        'notRealDevice',
        'proxied',
        'debugged',
        'devMode',
        'reverseEngineered',
        'fridaFound',
        'cydiaFound',
        'tampered',
        'onExternalStorage',
        'unknown',
        'magiskFound',
      ],
    );
  });
}
