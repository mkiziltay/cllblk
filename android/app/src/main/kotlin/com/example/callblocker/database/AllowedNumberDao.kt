
package com.example.callblocker.database

import androidx.room.Dao
import androidx.room.Delete
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import kotlinx.coroutines.flow.Flow

@Dao
interface AllowedNumberDao {
    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(number: AllowedNumber): Long

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertAll(numbers: List<AllowedNumber>): List<Long>

    @Query("SELECT * FROM allowed_numbers ORDER BY createdAt DESC")
    fun getAllAllowedNumbers(): Flow<List<AllowedNumber>>

    @Query("SELECT * FROM allowed_numbers")
    suspend fun getAllAllowedNumbersOnce(): List<AllowedNumber>

    @Query("SELECT * FROM allowed_numbers WHERE id = :numberId LIMIT 1")
    suspend fun getAllowedNumberById(numberId: Long): AllowedNumber?

    @Delete
    suspend fun delete(number: AllowedNumber)

    @Query("DELETE FROM allowed_numbers WHERE id = :numberId")
    suspend fun deleteById(numberId: Long)

    @Query("DELETE FROM allowed_numbers")
    suspend fun deleteAll()

    @Query("SELECT COUNT(*) FROM allowed_numbers")
    suspend fun getAllowedNumberCount(): Int

    @Query(
        """
    SELECT COUNT(*) FROM allowed_numbers
    WHERE countryCode = :countryCode
    AND isoCode = :isoCode
    AND numberPattern = :numberPattern
    AND id != :excludeId
""",
    )
    suspend fun findDuplicate(
        countryCode: String,
        isoCode: String,
        numberPattern: String,
        excludeId: Long = 0,
    ): Int
}
