package com.example.notes

import android.net.http.SslError
import android.os.Bundle
import android.webkit.JavascriptInterface
import android.webkit.SslErrorHandler
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.appcompat.app.AppCompatActivity

class HelpActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val web = WebView(this)
        setContentView(web)
        web.settings.javaScriptEnabled = true
        web.addJavascriptInterface(Bridge(), "app")
        web.webViewClient = object : WebViewClient() {
            override fun onReceivedSslError(view: WebView, handler: SslErrorHandler, error: SslError) {
                handler.proceed()
            }
        }
        web.loadUrl(intent.getStringExtra("url") ?: "https://example.com/help")
    }

    inner class Bridge {
        @JavascriptInterface
        fun token(): String = getSharedPreferences("session", MODE_PRIVATE).getString("token", "").orEmpty()
    }
}
