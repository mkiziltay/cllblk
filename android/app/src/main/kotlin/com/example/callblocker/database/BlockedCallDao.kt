
package com.example.callblocker.database

import androidx.room.Dao
import androidx.room.Insert
import androidx.room.Query
import kotlinx.coroutines.flow.Flow

@Dao
interface BlockedCallDao {

    @Insert
    suspend fun insert(call: BlockedCall): Long

    @Insert
    suspend fun insertAll(calls: List<BlockedCall>): List<Long>

    @Query("""
        SELECT * FROM blocked_calls
        ORDER BY callTimestamp DESC
    """)
    fun getAllBlockedCalls(): Flow<List<BlockedCall>>

    @Query("""
        SELECT * FROM blocked_calls
        ORDER BY callTimestamp DESC
    """)
    suspend fun getAllBlockedCallsOnce(): List<BlockedCall>

    @Query("""
        SELECT COUNT(*) FROM blocked_calls
    """)
    suspend fun getBlockedCallCount(): Int

    @Query("""
        DELETE FROM blocked_calls WHERE id = :callId
    """)
    suspend fun deleteById(callId: Long)

    @Query("""
        DELETE FROM blocked_calls
    """)
    suspend fun deleteAll()
}
