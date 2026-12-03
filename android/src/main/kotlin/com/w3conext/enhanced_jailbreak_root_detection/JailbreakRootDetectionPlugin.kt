package com.w3conext.enhanced_jailbreak_root_detection

import android.content.Context
import com.anish.trust_fall.emulator.EmulatorCheck
import com.anish.trust_fall.externalstorage.ExternalStorageCheck
import com.anish.trust_fall.rooted.RootedCheck
import com.scottyab.rootbeer.util.QLog
import com.w3conext.enhanced_jailbreak_root_detection.debuger.Debugger
import com.w3conext.enhanced_jailbreak_root_detection.devmode.DevMode
import com.w3conext.enhanced_jailbreak_root_detection.frida.AntiFridaChecker
import com.w3conext.enhanced_jailbreak_root_detection.magisk.MagiskChecker
import com.w3conext.enhanced_jailbreak_root_detection.proxy.ProxyCheck
import com.w3conext.enhanced_jailbreak_root_detection.tamper.TamperCheck
import io.flutter.embedding.engine.plugins.FlutterPlugin
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.launch

/** JailbreakRootDetectionPlugin */
class JailbreakRootDetectionPlugin : FlutterPlugin, JailbreakRootDetectionApi {

    private lateinit var appContext: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        appContext = flutterPluginBinding.applicationContext
        JailbreakRootDetectionApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        JailbreakRootDetectionApi.setUp(binding.binaryMessenger, null)
    }

    override fun checkForIssues(callback: (Result<List<String>>) -> Unit) {
        val scope = CoroutineScope(Job() + Dispatchers.Default)
        scope.launch {
            QLog.LOGGING_LEVEL = QLog.NONE

            val issues = mutableListOf<String>()
            if (RootedCheck.isJailBroken(appContext)) {
                issues.add("jailbreak")
            }

            if (AntiFridaChecker.checkFrida()) {
                issues.add("fridaFound")
            }

            if (Debugger.isDebugged(appContext)) {
                issues.add("debugged")
            }

            if (DevMode.isDevMode(appContext)) {
                issues.add("devMode")
            }

            if (MagiskChecker.isInstalled()) {
                issues.add("magiskFound")
            }

            if (EmulatorCheck.isEmulator) {
                issues.add("notRealDevice")
            }

            if (ExternalStorageCheck.isOnExternalStorage(appContext)) {
                issues.add("onExternalStorage")
            }

            if (ProxyCheck.isProxied(appContext)) {
                issues.add("proxied")
            }

            callback(Result.success(issues))
        }
    }

    override fun isJailBroken(callback: (Result<Boolean>) -> Unit) {
        val scope = CoroutineScope(Job() + Dispatchers.Default)
        scope.launch {
            QLog.LOGGING_LEVEL = QLog.NONE

            val isRootBeer = RootedCheck.isJailBroken(appContext)
            val isFrida = AntiFridaChecker.checkFrida()
            val isMagisk = MagiskChecker.isInstalled()
            val isRooted = isRootBeer || isFrida || isMagisk

            callback(Result.success(isRooted))
        }
    }

    override fun isRealDevice(): Boolean = !EmulatorCheck.isEmulator

    override fun isDevMode(): Boolean = DevMode.isDevMode(appContext)

    override fun isDebugged(): Boolean = Debugger.isDebugged(appContext)

    override fun isTampered(bundleId: String): Boolean =
        TamperCheck.isTampered(appContext, bundleId)

    override fun isOnExternalStorage(): Boolean =
        ExternalStorageCheck.isOnExternalStorage(appContext)

    override fun isProxied(): Boolean = ProxyCheck.isProxied(appContext)
}
