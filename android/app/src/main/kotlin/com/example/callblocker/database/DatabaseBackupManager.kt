
package com.example.callblocker.database

import androidx.room.withTransaction
import kotlinx.coroutines.flow.first

/**
 * Veritabanı yedekleme ve geri yükleme işlemlerini yönetir.
 *
 * Bütün veritabanı işlemleri Kotlin / Room üzerinden gerçekleştirilir.
 */
class DatabaseBackupManager(
    private val database: AppDatabase
) {

    /**
     * Yedekleme için veritabanının tutarlı bir kopyasını oluşturur.
     *
     * Engellenen aramalar geçmişi isteğe bağlıdır.
     */
    suspend fun createSnapshot(
        includeBlockedCalls: Boolean
    ): DatabaseBackupData {

        return database.withTransaction {

            val blockingRules =
                database.blockingRuleDao()
                    .getAllRules()
                    .first()

            val allowedNumbers =
                database.allowedNumberDao()
                    .getAllAllowedNumbersOnce()

            val blockedCalls =
                if (includeBlockedCalls) {
                    database.blockedCallDao()
                        .getAllBlockedCallsOnce()
                } else {
                    emptyList()
                }

            DatabaseBackupData(
                blockingRules = blockingRules,
                allowedNumbers = allowedNumbers,
                blockedCalls = blockedCalls,
                includeBlockedCalls = includeBlockedCalls
            )
        }
    }

    /**
     * Yedek içerisindeki verileri veritabanına geri yükler.
     *
     * Kurallar ve izin verilen numaralar değiştirilir.
     *
     * Geçmiş yedekte mevcutsa değiştirilir.
     * Geçmiş yedekte yoksa mevcut geçmiş korunur.
     *
     * Bütün işlemler tek transaction içerisinde gerçekleştirilir.
     */
    suspend fun restoreSnapshot(
        backupData: DatabaseBackupData
    ) {

        database.withTransaction {

            val blockingRuleDao =
                database.blockingRuleDao()

            val allowedNumberDao =
                database.allowedNumberDao()

            val blockedCallDao =
                database.blockedCallDao()

            // Mevcut kuralları temizle.
            blockingRuleDao.deleteAll()

            // Mevcut izin verilen numaraları temizle.
            allowedNumberDao.deleteAll()

            // Yedekteki kuralları ekle.
            if (backupData.blockingRules.isNotEmpty()) {
                blockingRuleDao.insertAll(
                    backupData.blockingRules
                )
            }

            // Yedekteki izin verilen numaraları ekle.
            if (backupData.allowedNumbers.isNotEmpty()) {
                allowedNumberDao.insertAll(
                    backupData.allowedNumbers
                )
            }

            // Geçmiş yalnızca yedekte mevcutsa değiştirilir.
            if (backupData.includeBlockedCalls) {

                blockedCallDao.deleteAll()

                if (backupData.blockedCalls.isNotEmpty()) {
                    blockedCallDao.insertAll(
                        backupData.blockedCalls
                    )
                }
            }
        }
    }
}

/**
 * Veritabanından alınan yedekleme verileri.
 */
data class DatabaseBackupData(

    val blockingRules: List<BlockingRule>,

    val allowedNumbers: List<AllowedNumber>,

    val blockedCalls: List<BlockedCall>,

    val includeBlockedCalls: Boolean
)
