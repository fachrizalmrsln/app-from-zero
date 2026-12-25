package com.example.notes

import android.content.Context
import java.net.HttpURLConnection
import java.net.URL
import java.util.Random
import kotlin.concurrent.thread

class Api(private val context: Context) {
    fun signIn(password: String) = thread {
        val connection = URL("https://api.example.com/login").openConnection() as HttpURLConnection
        connection.doOutput = true
        connection.outputStream.use { it.write(password.toByteArray()) }
        val token = connection.inputStream.bufferedReader().readText()
        context.getSharedPreferences("session", Context.MODE_PRIVATE)
            .edit().putString("token", token).apply()
    }

    fun resetCode(): String = (100000 + Random().nextInt(900000)).toString()
}
