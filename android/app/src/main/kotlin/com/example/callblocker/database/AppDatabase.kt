
package com.example.callblocker.database

import android.content.Context
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase
import androidx.room.migration.Migration
import androidx.sqlite.db.SupportSQLiteDatabase

@Database(
    entities = [
        BlockingRule::class,
        BlockedCall::class
    ],
    version = 2,
    exportSchema = false
)
abstract class AppDatabase : RoomDatabase() {

    abstract fun blockingRuleDao(): BlockingRuleDao

    abstract fun blockedCallDao(): BlockedCallDao

    companion object {

        @Volatile
        private var INSTANCE: AppDatabase? = null

        internal val MIGRATION_1_2 = object : Migration(1, 2) {

            override fun migrate(database: SupportSQLiteDatabase) {

                database.execSQL(
    """
    CREATE TABLE IF NOT EXISTS blocked_calls (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        phoneNumber TEXT NOT NULL,
        countryCode TEXT,
        matchedRuleId INTEGER,
        matchedRuleDescription TEXT NOT NULL,
        callTimestamp INTEGER NOT NULL
    )
    """.trimIndent()
)
            }
        }

        fun getDatabase(context: Context): AppDatabase {

            return INSTANCE ?: synchronized(this) {

                val instance = Room.databaseBuilder(
                    context.applicationContext,
                    AppDatabase::class.java,
                    "callblocker_database"
                )
                    .addMigrations(MIGRATION_1_2)
                    .build()

                INSTANCE = instance

                instance
            }
        }
    }
}
