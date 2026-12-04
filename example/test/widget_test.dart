import 'package:enhanced_jailbreak_root_detection/src/messages.g.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:enhanced_jailbreak_root_detection_example/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channelPrefix =
      'dev.flutter.pigeon.enhanced_jailbreak_root_detection.JailbreakRootDetectionApi';

  void setMockChannel(String method, Object? result) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler('$channelPrefix.$method',
            (ByteData? message) async {
      return JailbreakRootDetectionApi.pigeonChannelCodec
          .encodeMessage(<Object?>[result]);
    });
  }

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    setMockChannel('isJailBroken', false);
    setMockChannel('isRealDevice', true);
    setMockChannel('isDevMode', false);
    setMockChannel('checkForIssues', <String>[]);
    setMockChannel('isTampered', false);
    setMockChannel('isOnExternalStorage', false);
    setMockChannel('isProxied', false);
  });

  tearDown(() {
    for (final method in const [
      'isJailBroken',
      'isRealDevice',
      'isDevMode',
      'checkForIssues',
      'isTampered',
      'isOnExternalStorage',
      'isProxied',
    ]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler('$channelPrefix.$method', null);
    }
  });

  testWidgets('Verify App Launches', (WidgetTester tester) async {
    await tester.pumpWidget(const SecurityDashboardApp());
    expect(find.byType(SecurityDashboardApp), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('System Secure'), findsOneWidget);
  });
}
