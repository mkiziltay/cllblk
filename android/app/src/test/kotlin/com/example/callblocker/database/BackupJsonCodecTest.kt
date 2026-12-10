
package com.example.callblocker.database

import androidx.test.ext.junit.runners.AndroidJUnit4
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Assert.fail
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class BackupJsonCodecTest {
    private fun createSampleData(includeHistory: Boolean = true): DatabaseBackupData =
        DatabaseBackupData(
            blockingRules =
                listOf(
                    BlockingRule(
                        id = 1,
                        countryCode = "+90",
                        numberPattern = "903*",
                        description = "Test kuralı",
                        isActive = true,
                        createdAt = 1000L,
                    ),
                ),
            allowedNumbers =
                listOf(
                    AllowedNumber(
                        id = 2,
                        countryCode = "+90",
                        numberPattern = "5551234567",
                        description = "Güvenilir numara",
                        createdAt = 2000L,
                    ),
                ),
            blockedCalls =
                if (includeHistory) {
                    listOf(
                        BlockedCall(
                            id = 3,
                            phoneNumber = "905551234567",
                            countryCode = "+90",
                            matchedRuleId = 1,
                            matchedRuleDescription = "Test kuralı",
                            callTimestamp = 3000L,
                        ),
                    )
                } else {
                    emptyList()
                },
            includeBlockedCalls = includeHistory,
        )

    private fun assertDecodeFails(json: String) {
        try {
            BackupJsonCodec.decode(json)
            fail("Geçersiz yedek dosyası kabul edilmemeliydi.")
        } catch (_: IllegalArgumentException) {
            // Beklenen sonuç.
        } catch (_: Exception) {
            // JSON veya doğrulama hatası da reddedilmelidir.
        }
    }

    @Test
    fun encodeAndDecodePreservesAllData() {
        val original = createSampleData()

        val json = BackupJsonCodec.encode(original)

        val restored = BackupJsonCodec.decode(json)

        assertEquals(original.blockingRules, restored.blockingRules)
        assertEquals(original.allowedNumbers, restored.allowedNumbers)
        assertEquals(original.blockedCalls, restored.blockedCalls)
        assertTrue(restored.includeBlockedCalls)
    }

    @Test
    fun encodeAndDecodeWithoutHistory() {
        val original = createSampleData(false)

        val json = BackupJsonCodec.encode(original)

        val restored = BackupJsonCodec.decode(json)

        assertEquals(original.blockingRules, restored.blockingRules)
        assertEquals(original.allowedNumbers, restored.allowedNumbers)
        assertTrue(restored.blockedCalls.isEmpty())
        assertEquals(false, restored.includeBlockedCalls)
    }

    @Test
    fun nullableFieldsArePreserved() {
        val original =
            DatabaseBackupData(
                blockingRules = emptyList(),
                allowedNumbers = emptyList(),
                blockedCalls =
                    listOf(
                        BlockedCall(
                            id = 1,
                            phoneNumber = "905551234567",
                            countryCode = null,
                            matchedRuleId = null,
                            matchedRuleDescription = "Test",
                            callTimestamp = 5000L,
                        ),
                    ),
                includeBlockedCalls = true,
            )

        val restored =
            BackupJsonCodec.decode(
                BackupJsonCodec.encode(original),
            )

        assertNull(restored.blockedCalls[0].countryCode)
        assertNull(restored.blockedCalls[0].matchedRuleId)
    }

    @Test
    fun unsupportedFormatVersionIsRejected() {
        val json =
            JSONObject(
                BackupJsonCodec.encode(createSampleData()),
            )

        json.put("formatVersion", 99)

        assertDecodeFails(json.toString())
    }

    @Test
    fun wrongApplicationNameIsRejected() {
        val json =
            JSONObject(
                BackupJsonCodec.encode(createSampleData()),
            )

        json.put("appName", "AnotherApplication")

        assertDecodeFails(json.toString())
    }

    @Test
    fun duplicateRuleIdsAreRejected() {
        val data = createSampleData()

        val duplicated =
            data.copy(
                blockingRules =
                    listOf(
                        data.blockingRules[0],
                        data.blockingRules[0].copy(
                            numberPattern = "0850*",
                        ),
                    ),
            )

        assertDecodeFails(
            BackupJsonCodec.encode(duplicated),
        )
    }

    @Test
    fun historyRecordsWithoutHistoryFlagAreRejected() {
        val data =
            createSampleData().copy(
                includeBlockedCalls = false,
            )

        assertDecodeFails(
            BackupJsonCodec.encode(data),
        )
    }

    @Test
    fun emptyJsonIsRejected() {
        assertDecodeFails("")
    }

    @Test
    fun invalidJsonIsRejected() {
        assertDecodeFails("{invalid json")
    }
}
