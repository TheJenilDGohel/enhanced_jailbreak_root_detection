import Flutter
import UIKit

public class JailbreakRootDetectionPlugin: NSObject, FlutterPlugin, JailbreakRootDetectionApi {

    private var jailbreakRootDetection: JailbreakRootDetection? = nil

    init(jailbreakRootDetection: JailbreakRootDetection) {
        self.jailbreakRootDetection = jailbreakRootDetection
    }

    public static func register(with registrar: FlutterPluginRegistrar) {
        let jailbreakRootDetection = JailbreakRootDetection()
        let instance = JailbreakRootDetectionPlugin(jailbreakRootDetection: jailbreakRootDetection)
        JailbreakRootDetectionApiSetup.setUp(binaryMessenger: registrar.messenger(), api: instance)
    }

    func checkForIssues(completion: @escaping (Result<[String], Error>) -> Void) {
        var issues = [String]()
        if self.jailbreakRootDetection?.checkJail() == true {
            issues.append("jailbreak")
        }

        if self.jailbreakRootDetection?.checkDebugged() == true {
            issues.append("debugged")
        }

        if self.jailbreakRootDetection?.checkReverseEngineered() == true {
            issues.append("reverseEngineered")
        }

        if self.jailbreakRootDetection?.checkProxied() == true {
            issues.append("proxied")
        }

        if self.jailbreakRootDetection?.checkFrida() == true {
            issues.append("fridaFound")
        }

        if self.jailbreakRootDetection?.checkCydia() == true {
            issues.append("cydiaFound")
        }

        if self.jailbreakRootDetection?.checkRealDevice() == false {
            issues.append("notRealDevice")
        }

        completion(.success(issues))
    }

    func isJailBroken(completion: @escaping (Result<Bool, Error>) -> Void) {
        completion(.success(self.jailbreakRootDetection?.checkJailBroken() ?? false))
    }

    func isRealDevice() throws -> Bool {
        return self.jailbreakRootDetection?.checkRealDevice() ?? false
    }

    func isDevMode() throws -> Bool {
        return false
    }

    func isDebugged() throws -> Bool {
        return self.jailbreakRootDetection?.checkDebugged() ?? false
    }

    func isTampered(bundleId: String) throws -> Bool {
        return self.jailbreakRootDetection?.checkTampered(bundleId: bundleId) ?? false
    }

    func isOnExternalStorage() throws -> Bool {
        return false
    }

    func isProxied() throws -> Bool {
        return self.jailbreakRootDetection?.checkProxied() ?? false
    }
}
