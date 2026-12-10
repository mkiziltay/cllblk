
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
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class AllowedNumberDaoTest {
    private lateinit var database: AppDatabase
    private lateinit var dao: AllowedNumberDao

    @Before
    fun setup() {
        val context =
            ApplicationProvider.getApplicationContext<Context>()

        database =
            Room
                .inMemoryDatabaseBuilder(
                    context,
                    AppDatabase::class.java,
                ).allowMainThreadQueries()
                .build()

        dao = database.allowedNumberDao()
    }

    @After
    fun teardown() {
        database.close()
    }

    private fun createNumber(
        countryCode: String = "+90",
        numberPattern: String = "5551234567",
        description: String = "Test numarası",
    ) = AllowedNumber(
        countryCode = countryCode,
        numberPattern = numberPattern,
        description = description,
    )

    @Test
    fun insertNumberSuccessfully() =
        runBlocking {
            val id = dao.insert(createNumber())

            assertTrue(id > 0)

            assertEquals(1, dao.getAllowedNumberCount())
        }

    @Test
    fun getNumberByIdSuccessfully() =
        runBlocking {
            val id = dao.insert(createNumber())

            val number = dao.getAllowedNumberById(id)

            assertNotNull(number)
            assertEquals("+90", number?.countryCode)
            assertEquals("5551234567", number?.numberPattern)
        }

    @Test
    fun getAllNumbersSuccessfully() =
        runBlocking {
            dao.insert(createNumber())

            dao.insert(
                createNumber(
                    countryCode = "+49",
                    numberPattern = "301234567",
                ),
            )

            val numbers = dao.getAllAllowedNumbersOnce()

            assertEquals(2, numbers.size)
        }

    @Test
    fun getAllNumbersFlowSuccessfully() =
        runBlocking {
            dao.insert(createNumber())

            val numbers = dao.getAllAllowedNumbers().first()

            assertEquals(1, numbers.size)
        }

    @Test
    fun findDuplicateNumberSuccessfully() =
        runBlocking {
            dao.insert(createNumber())

            val duplicateCount =
                dao.findDuplicate(
                    countryCode = "+90",
                    numberPattern = "5551234567",
                )

            assertEquals(1, duplicateCount)
        }

    @Test
    fun differentCountryCodeIsNotDuplicate() =
        runBlocking {
            dao.insert(createNumber())

            val duplicateCount =
                dao.findDuplicate(
                    countryCode = "+49",
                    numberPattern = "5551234567",
                )

            assertEquals(0, duplicateCount)
        }

    @Test
    fun excludeIdDoesNotFindItself() =
        runBlocking {
            val id = dao.insert(createNumber())

            val duplicateCount =
                dao.findDuplicate(
                    countryCode = "+90",
                    numberPattern = "5551234567",
                    excludeId = id,
                )

            assertEquals(0, duplicateCount)
        }

    @Test
    fun deleteNumberByIdSuccessfully() =
        runBlocking {
            val id = dao.insert(createNumber())

            dao.deleteById(id)

            assertNull(dao.getAllowedNumberById(id))

            assertEquals(0, dao.getAllowedNumberCount())
        }

    @Test
    fun deleteNumberSuccessfully() =
        runBlocking {
            val number = createNumber()

            dao.insert(number)

            val savedNumber = dao.getAllAllowedNumbersOnce().first()

            dao.delete(savedNumber)

            assertEquals(0, dao.getAllowedNumberCount())
        }

    @Test
    fun deleteAllNumbersSuccessfully() =
        runBlocking {
            dao.insert(createNumber())

            dao.insert(
                createNumber(
                    countryCode = "+49",
                    numberPattern = "301234567",
                ),
            )

            dao.deleteAll()

            assertEquals(0, dao.getAllowedNumberCount())
        }

    @Test
    fun insertAllNumbersSuccessfully() =
        runBlocking {
            val numbers =
                listOf(
                    createNumber(),
                    createNumber(
                        countryCode = "+49",
                        numberPattern = "301234567",
                    ),
                )

            val ids = dao.insertAll(numbers)

            assertEquals(2, ids.size)
            assertEquals(2, dao.getAllowedNumberCount())
        }
}
