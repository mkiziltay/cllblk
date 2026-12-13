
package com.example.callblocker.database

import android.content.Context
import android.util.Log
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

object DatabaseTest {
    private const val TAG = "CallBlockerDB"

    fun runTest(context: Context) {
        CoroutineScope(Dispatchers.IO).launch {
            try {
                val database = AppDatabase.getDatabase(context)
                val dao = database.blockingRuleDao()

                // Örnek kural oluştur
                val testRule =
                    BlockingRule(
                        countryCode = "+90",
                        isoCode = "TR",
                        numberPattern = "0850*******",
                        description = "Test engelleme kuralı",
                        isActive = true,
                    )

                // Veritabanına kaydet
                val insertedId = dao.insert(testRule)

                Log.d(TAG, "Kayıt başarılı. ID: $insertedId")

                // Kaydedilen kaydı oku
                val savedRule = dao.getRuleById(insertedId)

                Log.d(TAG, "Okunan kayıt: $savedRule")

                // Toplam kayıt sayısını getir
                val count = dao.getRuleCount()

                Log.d(TAG, "Toplam kural sayısı: $count")
            } catch (e: Exception) {
                Log.e(TAG, "Veritabanı testinde hata oluştu", e)
            }
        }
    }
}
