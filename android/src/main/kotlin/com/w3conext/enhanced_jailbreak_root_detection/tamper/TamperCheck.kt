package com.w3conext.enhanced_jailbreak_root_detection.tamper

import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import java.security.MessageDigest

object TamperCheck {
    private val sha256Regex = Regex("^[0-9a-fA-F]{64}$")

    /**
     * Checks if the Android app has been tampered with.
     *
     * If [expected] is a 64-character hex SHA-256 digest, it verifies the APK
     * signing certificate against it. Otherwise, it verifies [context.packageName]
     * against [expected].
     */
    fun isTampered(context: Context, expected: String): Boolean {
        if (expected.isEmpty()) return false

        if (sha256Regex.matches(expected)) {
            val certHashes = getSigningCertSha256(context)
            return certHashes.none { it.equals(expected, ignoreCase = true) }
        }

        return context.packageName != expected
    }

    @Suppress("DEPRECATION")
    private fun getSigningCertSha256(context: Context): List<String> {
        val pm = context.packageManager
        val signatures = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val info = pm.getPackageInfo(
                context.packageName,
                PackageManager.GET_SIGNING_CERTIFICATES
            )
            val signingInfo = info.signingInfo ?: return emptyList()
            if (signingInfo.hasMultipleSigners()) {
                signingInfo.apkContentsSigners
            } else {
                signingInfo.signingCertificateHistory
            }
        } else {
            val info = pm.getPackageInfo(
                context.packageName,
                PackageManager.GET_SIGNATURES
            )
            info.signatures
        } ?: return emptyList()

        val digest = MessageDigest.getInstance("SHA-256")
        return signatures.map { sig ->
            digest.digest(sig.toByteArray()).joinToString("") { "%02x".format(it) }
        }
    }
}
