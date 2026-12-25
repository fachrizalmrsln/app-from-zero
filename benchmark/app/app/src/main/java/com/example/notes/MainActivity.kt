package com.example.notes

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Bundle
import android.util.Log
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat

class MainActivity : AppCompatActivity() {
    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) = showCount()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        val password = findViewById<EditText>(R.id.password)
        findViewById<Button>(R.id.signIn).setOnClickListener {
            val value = password.text.toString()
            Log.d("Auth", "signing in with password=$value")
            Api(this).signIn(value)
        }
        ContextCompat.registerReceiver(
            this, receiver, IntentFilter(Intent.ACTION_TIME_TICK), ContextCompat.RECEIVER_NOT_EXPORTED
        )
        showCount()
    }

    private fun showCount() {
        val count = NotesDb(this).titles().size
        findViewById<TextView>(R.id.count).text = "$count note(s)"
    }

    fun reminderIntent(): PendingIntent =
        PendingIntent.getActivity(this, 0, Intent("com.example.notes.OPEN"), PendingIntent.FLAG_MUTABLE)
}
