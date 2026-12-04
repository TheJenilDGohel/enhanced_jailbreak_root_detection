import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/messages.g.dart',
    dartOptions: DartOptions(),
    kotlinOut:
        'android/src/main/kotlin/com/w3conext/enhanced_jailbreak_root_detection/Messages.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.w3conext.enhanced_jailbreak_root_detection',
    ),
    swiftOut:
        'ios/enhanced_jailbreak_root_detection/Sources/enhanced_jailbreak_root_detection/Messages.g.swift',
    swiftOptions: SwiftOptions(),
    dartPackageName: 'enhanced_jailbreak_root_detection',
  ),
)
@HostApi()
abstract class JailbreakRootDetectionApi {
  @async
  List<String> checkForIssues();

  @async
  bool isJailBroken();

  bool isRealDevice();

  bool isDevMode();

  bool isDebugged();

  bool isTampered(String bundleId);

  bool isOnExternalStorage();

  bool isProxied();
}
