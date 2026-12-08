
package com.example.callblocker.database

import android.content.Context
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.runBlocking
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class DatabaseMigrationTest {

    private lateinit var context: Context
    private lateinit var database: AppDatabase

    private val databaseName = "migration-test.db"

    @Before
    fun setUp() {
        context = ApplicationProvider.getApplicationContext()

        context.deleteDatabase(databaseName)

        // Eski sürüm 1 veritabanını oluştur.
        val oldDatabase = context.openOrCreateDatabase(
            databaseName,
            Context.MODE_PRIVATE,
            null
        )

        oldDatabase.execSQL(
            """
            CREATE TABLE IF NOT EXISTS blocking_rules (
                id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
                countryCode TEXT NOT NULL,
                numberPattern TEXT NOT NULL,
                description TEXT NOT NULL,
                isActive INTEGER NOT NULL,
                createdAt INTEGER NOT NULL
            )
            """.trimIndent()
        )

        // Eski veritabanına örnek bir kural ekle.
        oldDatabase.execSQL(
            """
            INSERT INTO blocking_rules
            (id, countryCode, numberPattern, description, isActive, createdAt)
            VALUES (1, '+90', '5371234567', 'Eski test kuralı', 1, 1000)
            """.trimIndent()
        )

        oldDatabase.close()

        // Yeni sürüm veritabanını aç.
        database = Room.databaseBuilder(
            context,
            AppDatabase::class.java,
            databaseName
        )
            .addMigrations(AppDatabase.MIGRATION_1_2)
            .build()
    }

    @After
    fun tearDown() {
        if (::database.isInitialized) {
            database.close()
        }

        context.deleteDatabase(databaseName)
    }

    @Test
    fun migrationPreservesExistingRules() = runBlocking {

        val rules = database
            .blockingRuleDao()
            .getAllRules()
            .first()

        assertEquals(1, rules.size)
        assertEquals(1L, rules[0].id)
        assertEquals("+90", rules[0].countryCode)
        assertEquals("5371234567", rules[0].numberPattern)
        assertEquals("Eski test kuralı", rules[0].description)
        assertTrue(rules[0].isActive)
        assertEquals(1000L, rules[0].createdAt)
    }

    @Test
    fun migrationCreatesBlockedCallsTable() {

        val cursor = database.openHelper.readableDatabase.query(
            """
            SELECT name FROM sqlite_master
            WHERE type = 'table'
            AND name = 'blocked_calls'
            """.trimIndent()
        )

        cursor.use {
            assertTrue(it.moveToFirst())
            assertEquals("blocked_calls", it.getString(0))
        }
    }

    @Test
    fun blockedCallsCanBeInsertedAfterMigration() = runBlocking {

        val id = database.blockedCallDao().insert(
            BlockedCall(
                phoneNumber = "+905371234567",
                matchedRuleId = 1L,
                callTimestamp = 2000L
            )
        )

        assertTrue(id > 0)

        val calls = database
            .blockedCallDao()
            .getAllBlockedCalls()
            .first()

        assertEquals(1, calls.size)
        assertEquals("+905371234567", calls[0].phoneNumber)
        assertEquals(1L, calls[0].matchedRuleId)
    }
}
