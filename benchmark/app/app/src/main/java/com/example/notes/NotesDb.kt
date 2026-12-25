package com.example.notes

import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper

class NotesDb(context: Context) : SQLiteOpenHelper(context, "notes.db", null, 1) {
    override fun onCreate(db: SQLiteDatabase) = db.execSQL("CREATE TABLE notes (title TEXT)")

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) = Unit

    fun titles(): List<String> {
        val cursor = readableDatabase.rawQuery("SELECT title FROM notes", null)
        val titles = mutableListOf<String>()
        while (cursor.moveToNext()) titles.add(cursor.getString(0))
        return titles
    }
}
