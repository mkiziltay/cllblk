
package com.example.callblocker.database

import androidx.room.Dao
import androidx.room.Delete
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import androidx.room.Update
import kotlinx.coroutines.flow.Flow

@Dao
interface BlockingRuleDao {
    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(rule: BlockingRule): Long

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertAll(rules: List<BlockingRule>): List<Long>

    @Query("SELECT * FROM blocking_rules ORDER BY createdAt DESC")
    fun getAllRules(): Flow<List<BlockingRule>>

    @Query("SELECT * FROM blocking_rules WHERE isActive = 1")
    suspend fun getActiveRules(): List<BlockingRule>

    @Query("SELECT * FROM blocking_rules WHERE id = :ruleId LIMIT 1")
    suspend fun getRuleById(ruleId: Long): BlockingRule?

    @Update
    suspend fun update(rule: BlockingRule)

    @Delete
    suspend fun delete(rule: BlockingRule)

    @Query("DELETE FROM blocking_rules WHERE id = :ruleId")
    suspend fun deleteById(ruleId: Long)

    @Query("DELETE FROM blocking_rules")
    suspend fun deleteAll()

    @Query("UPDATE blocking_rules SET isActive = :isActive WHERE id = :ruleId")
    suspend fun setRuleActive(
        ruleId: Long,
        isActive: Boolean,
    )

    @Query("SELECT COUNT(*) FROM blocking_rules")
    suspend fun getRuleCount(): Int

    // Aynı ülke kodu ve şablonla kayıtlı başka kural var mı?
    @Query(
        """
    SELECT COUNT(*) FROM blocking_rules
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

    // Birden fazla kuralın durumunu birlikte değiştir.
    @Query(
        """
        UPDATE blocking_rules
        SET isActive = :isActive
        WHERE id IN (:ruleIds)
    """,
    )
    suspend fun setRulesActive(
        ruleIds: List<Long>,
        isActive: Boolean,
    ): Int

    // Birden fazla kuralı birlikte sil.
    @Query(
        """
        DELETE FROM blocking_rules
        WHERE id IN (:ruleIds)
    """,
    )
    suspend fun deleteRules(ruleIds: List<Long>): Int
}
