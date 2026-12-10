
package com.example.callblocker.database

import android.content.Context
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import kotlinx.coroutines.runBlocking
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class AllowedNumberRepositoryTest {
    private lateinit var database: AppDatabase
    private lateinit var repository: AllowedNumberRepository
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

        repository = AllowedNumberRepository(dao)
    }

    @After
    fun teardown() {
        database.close()
    }

    private fun createNumber(
        countryCode: String = "+90",
        pattern: String = "5551234567",
        description: String = "Test numarası",
    ) = AllowedNumber(
        countryCode = countryCode,
        numberPattern = pattern,
        description = description,
    )

    @Test
    fun addNumberSuccessfully() =
        runBlocking {
            val result = repository.add(createNumber())

            assertTrue(result is AllowedNumberResult.Success)

            assertEquals(1, dao.getAllowedNumberCount())
        }

    @Test
    fun duplicateNumberIsRejected() =
        runBlocking {
            repository.add(createNumber())

            val result = repository.add(createNumber())

            assertTrue(result is AllowedNumberResult.Duplicate)

            assertEquals(1, dao.getAllowedNumberCount())
        }

    @Test
    fun differentNumberCanBeAdded() =
        runBlocking {
            repository.add(createNumber())

            val result =
                repository.add(
                    createNumber(
                        pattern = "5559876543",
                    ),
                )

            assertTrue(result is AllowedNumberResult.Success)

            assertEquals(2, dao.getAllowedNumberCount())
        }

    @Test
    fun updateOwnNumberSuccessfully() =
        runBlocking {
            val addResult = repository.add(createNumber())

            val id = (addResult as AllowedNumberResult.Success).id

            val updatedNumber =
                AllowedNumber(
                    id = id,
                    countryCode = "+90",
                    numberPattern = "5551234567",
                    description = "Güncellenmiş açıklama",
                    createdAt = 1000L,
                )

            val result = repository.update(updatedNumber)

            assertTrue(result is AllowedNumberResult.Success)

            assertEquals(1, dao.getAllowedNumberCount())

            val saved = dao.getAllowedNumberById(id)

            assertEquals(
                "Güncellenmiş açıklama",
                saved?.description,
            )
        }

    @Test
    fun updateToAnotherExistingNumberIsRejected() =
        runBlocking {
            repository.add(createNumber())

            val secondResult =
                repository.add(
                    createNumber(
                        pattern = "5559876543",
                    ),
                )

            val secondId =
                (secondResult as AllowedNumberResult.Success).id

            val updatedNumber =
                AllowedNumber(
                    id = secondId,
                    countryCode = "+90",
                    numberPattern = "5551234567",
                    description = "Çakışan kayıt",
                )

            val result = repository.update(updatedNumber)

            assertTrue(result is AllowedNumberResult.Duplicate)

            assertEquals(2, dao.getAllowedNumberCount())
        }

    @Test
    fun updateNonExistingNumberReturnsNotFound() =
        runBlocking {
            val number =
                AllowedNumber(
                    id = 999,
                    countryCode = "+90",
                    numberPattern = "5551234567",
                    description = "Olmayan kayıt",
                )

            val result = repository.update(number)

            assertTrue(result is AllowedNumberResult.NotFound)

            assertEquals(0, dao.getAllowedNumberCount())
        }
}
