
package com.example.callblocker.database

import android.content.Context
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.runBlocking
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class BlockedCallDaoTest {

    private lateinit var database: AppDatabase
    private lateinit var dao: BlockedCallDao

    @Before
    fun setUp() {
        val context = ApplicationProvider.getApplicationContext<Context>()

        database = Room.inMemoryDatabaseBuilder(
            context,
            AppDatabase::class.java
        )
            .allowMainThreadQueries()
            .build()

        dao = database.blockedCallDao()
    }

    @After
    fun tearDown() {
        database.close()
    }

    @Test
    fun insertBlockedCallReturnsGeneratedId() = runBlocking {
        val call = BlockedCall(
            phoneNumber = "+905371234567",
            matchedRuleId = 1L
        )

        val id = dao.insert(call)

        assertNotEquals(0L, id)
    }

    @Test
    fun insertedCallCanBeRetrieved() = runBlocking {
        val call = BlockedCall(
            phoneNumber = "+905371234567",
            matchedRuleId = 1L
        )

        dao.insert(call)

        val result = dao.getAllBlockedCalls().first()

        assertEquals(1, result.size)
        assertEquals("+905371234567", result[0].phoneNumber)
        assertEquals(1L, result[0].matchedRuleId)
    }

    @Test
    fun callsAreOrderedByNewestFirst() = runBlocking {
        dao.insert(
            BlockedCall(
                phoneNumber = "+905371111111",
                callTimestamp = 1000L
            )
        )

        dao.insert(
            BlockedCall(
                phoneNumber = "+905372222222",
                callTimestamp = 2000L
            )
        )

        val result = dao.getAllBlockedCalls().first()

        assertEquals(2, result.size)
        assertEquals("+905372222222", result[0].phoneNumber)
        assertEquals("+905371111111", result[1].phoneNumber)
    }

    @Test
    fun deleteByIdRemovesOnlySelectedCall() = runBlocking {
        val firstId = dao.insert(
            BlockedCall(phoneNumber = "+905371111111")
        )

        dao.insert(
            BlockedCall(phoneNumber = "+905372222222")
        )

        dao.deleteById(firstId)

        val result = dao.getAllBlockedCalls().first()

        assertEquals(1, result.size)
        assertEquals("+905372222222", result[0].phoneNumber)
    }

    @Test
    fun deleteAllRemovesEveryCall() = runBlocking {
        dao.insert(BlockedCall(phoneNumber = "+905371111111"))
        dao.insert(BlockedCall(phoneNumber = "+905372222222"))

        dao.deleteAll()

        val result = dao.getAllBlockedCalls().first()

        assertEquals(0, result.size)
    }

    @Test
    fun blockedCallCountIsCorrect() = runBlocking {
        assertEquals(0, dao.getBlockedCallCount())

        dao.insert(BlockedCall(phoneNumber = "+905371111111"))
        dao.insert(BlockedCall(phoneNumber = "+905372222222"))

        assertEquals(2, dao.getBlockedCallCount())
    }
}
