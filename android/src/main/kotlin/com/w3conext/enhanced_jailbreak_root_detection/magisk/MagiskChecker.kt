package com.w3conext.enhanced_jailbreak_root_detection.magisk

import java.io.File

object MagiskChecker {

    private val rootPaths = listOf(
        "/data/adb/magisk.img",
        "/data/adb/magisk",
        "/data/adb/ksu",
        "/data/adb/ksud",
        "/data/adb/apatch",
        "/data/adb/apd",
        "/su/bin/su",
        "/system/xbin/su",
    )

    private val suspiciousProcMarkers = listOf(
        "magisk",
        "ksu",
        "apatch",
        "zygisk",
        "lspd",
        "libxposed",
    )

    fun isInstalled(): Boolean {
        if (rootPaths.any { File(it).exists() }) {
            return true
        }
        return hasSuspiciousProcEntries("/proc/self/mountinfo") ||
            hasSuspiciousProcEntries("/proc/self/maps")
    }

    private fun hasSuspiciousProcEntries(path: String): Boolean {
        return try {
            File(path).useLines { lines ->
                lines.any { line ->
                    val lower = line.lowercase()
                    suspiciousProcMarkers.any { marker -> lower.contains(marker) }
                }
            }
        } catch (_: Exception) {
            false
        }
    }
}
