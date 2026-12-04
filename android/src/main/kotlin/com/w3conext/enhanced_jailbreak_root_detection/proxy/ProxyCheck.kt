package com.w3conext.enhanced_jailbreak_root_detection.proxy

import android.content.Context
import android.net.ConnectivityManager
import android.os.Build

object ProxyCheck {
    fun isProxied(context: Context): Boolean {
        val httpHost = System.getProperty("http.proxyHost")
        val httpsHost = System.getProperty("https.proxyHost")
        if (!httpHost.isNullOrEmpty() || !httpsHost.isNullOrEmpty()) {
            return true
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val connectivityManager =
                context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager
            val proxyInfo = connectivityManager?.defaultProxy
            if (proxyInfo != null && !proxyInfo.host.isNullOrEmpty()) {
                return true
            }
        }

        return false
    }
}
