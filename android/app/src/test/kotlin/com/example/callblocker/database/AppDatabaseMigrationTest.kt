
package com.example.callblocker.database

import android.content.Context
import android.database.sqlite.SQLiteDatabase
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class AppDatabaseMigrationTest {
    private lateinit var context: Context
    private var database: AppDatabase? = null

    @Before
    fun setup() {
        context = ApplicationProvider.getApplicationContext()
    }

    @After
    fun teardown() {
        database?.close()
        database = null

        context.deleteDatabase("migration_test.db")
    }

    private fun createLegacyDatabase(version: Int) {
        context.deleteDatabase("migration_test.db")

        val sqlite =
            context.openOrCreateDatabase(
                "migration_test.db",
                Context.MODE_PRIVATE,
                null,
            )

        sqlite.execSQL(
            """
            CREATE TABLE blocking_rules (
                id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
                countryCode TEXT NOT NULL,
                numberPattern TEXT NOT NULL,
                description TEXT NOT NULL,
                isActive INTEGER NOT NULL,
                createdAt INTEGER NOT NULL
            )
            """.trimIndent(),
        )

        sqlite.execSQL(
            """
            INSERT INTO blocking_rules
            (id, countryCode, numberPattern, description, isActive, createdAt)
            VALUES (1, '+90', '5551234567', 'Test kuralı', 1, 1000)
            """.trimIndent(),
        )

        if (version >= 2) {
            sqlite.execSQL(
                """
                CREATE TABLE blocked_calls (
                    id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
                    phoneNumber TEXT NOT NULL,
                    countryCode TEXT,
                    matchedRuleId INTEGER,
                    matchedRuleDescription TEXT NOT NULL,
                    callTimestamp INTEGER NOT NULL
                )
                """.trimIndent(),
            )

            sqlite.execSQL(
                """
                INSERT INTO blocked_calls
                (id, phoneNumber, countryCode, matchedRuleId,
                 matchedRuleDescription, callTimestamp)
                VALUES (1, '+905551234567', '+90', 1, 'Test kuralı', 2000)
                """.trimIndent(),
            )
        }

        sqlite.version = version
        sqlite.close()
    }

    private fun openMigratedDatabase() {
        database =
            Room
                .databaseBuilder(
                    context,
                    AppDatabase::class.java,
                    "migration_test.db",
                ).addMigrations(
                    AppDatabase.MIGRATION_1_2,
                    AppDatabase.MIGRATION_2_3,
                ).allowMainThreadQueries()
                .build()

        // Migration işlemini tetikle.
        database!!.openHelper.writableDatabase
    }

    private fun tableExists(tableName: String): Boolean {
        val cursor =
            database!!.openHelper.readableDatabase.query(
                """
                SELECT name FROM sqlite_master
                WHERE type = 'table' AND name = ?
                """.trimIndent(),
                arrayOf(tableName),
            )

        return cursor.use { it.moveToFirst() }
    }

    private fun rowCount(tableName: String): Int {
        val cursor =
            database!!.openHelper.readableDatabase.query(
                "SELECT COUNT(*) FROM $tableName",
            )

        return cursor.use {
            it.moveToFirst()
            it.getInt(0)
        }
    }

    @Test
    fun migration1To3PreservesBlockingRules() {
        createLegacyDatabase(1)

        openMigratedDatabase()

        assertTrue(tableExists("blocking_rules"))
        assertTrue(tableExists("blocked_calls"))
        assertTrue(tableExists("allowed_numbers"))

        assertEquals(1, rowCount("blocking_rules"))
        assertEquals(0, rowCount("blocked_calls"))
        assertEquals(0, rowCount("allowed_numbers"))
    }

    @Test
    fun migration2To3PreservesExistingData() {
        createLegacyDatabase(2)

        openMigratedDatabase()

        assertTrue(tableExists("blocking_rules"))
        assertTrue(tableExists("blocked_calls"))
        assertTrue(tableExists("allowed_numbers"))

        assertEquals(1, rowCount("blocking_rules"))
        assertEquals(1, rowCount("blocked_calls"))
        assertEquals(0, rowCount("allowed_numbers"))
    }
}
