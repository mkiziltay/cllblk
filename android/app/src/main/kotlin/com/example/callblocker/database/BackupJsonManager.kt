
package com.example.callblocker.database

import com.example.callblocker.validation.RuleValidator
import org.json.JSONArray
import org.json.JSONObject
import java.security.MessageDigest

/**
 * CallBlocker JSON yedekleme ve doğrulama yöneticisi.
 */
object BackupJsonManager {

    private const val CURRENT_FORMAT_VERSION = 3

    /**
     * Veritabanı yedeğini JSON metnine dönüştürür.
     */
    fun toJson(data: DatabaseBackupData): String {

        val json = JSONObject()

        json.put("formatVersion", CURRENT_FORMAT_VERSION)
        json.put("appName", "CallBlocker")
        json.put("createdAt", System.currentTimeMillis())
        json.put("includeBlockedCalls", data.includeBlockedCalls)

        // Engelleme kuralları
        val rules = JSONArray()

        data.blockingRules.forEach { rule ->

            val item = JSONObject()

            item.put("id", rule.id)
            item.put("countryCode", rule.countryCode)
            item.put("isoCode", rule.isoCode)
            item.put("numberPattern", rule.numberPattern)
            item.put("description", rule.description)
            item.put("isActive", rule.isActive)
            item.put("createdAt", rule.createdAt)

            rules.put(item)
        }

        json.put("blockingRules", rules)

        // İzin verilen numaralar
        val allowedNumbers = JSONArray()

        data.allowedNumbers.forEach { number ->

            val item = JSONObject()

            item.put("id", number.id)
            item.put("countryCode", number.countryCode)
            item.put("isoCode", number.isoCode)
            item.put("numberPattern", number.numberPattern)
            item.put("description", number.description)
            item.put("createdAt", number.createdAt)

            allowedNumbers.put(item)
        }

        json.put("allowedNumbers", allowedNumbers)

        // Engellenen aramalar
        val blockedCalls = JSONArray()

        if (data.includeBlockedCalls) {

            data.blockedCalls.forEach { call ->

                val item = JSONObject()

                item.put("id", call.id)
                item.put("phoneNumber", call.phoneNumber)

                item.put(
                    "countryCode",
                    call.countryCode ?: JSONObject.NULL,
                )

                item.put(
                    "matchedRuleId",
                    call.matchedRuleId ?: JSONObject.NULL,
                )

                item.put(
                    "matchedRuleDescription",
                    call.matchedRuleDescription,
                )

                item.put("callTimestamp", call.callTimestamp)

                blockedCalls.put(item)
            }
        }

        json.put("blockedCalls", blockedCalls)

        val payload = json.toString(2)

        json.put("checksum", calculateChecksum(payload))

        return json.toString(2)
    }

    /**
     * JSON metnini doğrular ve Room nesnelerine dönüştürür.
     */
    fun fromJson(jsonText: String): DatabaseBackupData {

        val json =
            try {
                JSONObject(jsonText)
            } catch (e: Exception) {
                throw IllegalArgumentException(
                    "Yedek dosyası geçerli bir JSON değil.",
                )
            }

        val version = json.optInt("formatVersion", 1)

        if (version < 1 || version > CURRENT_FORMAT_VERSION) {
            throw IllegalArgumentException(
                "Desteklenmeyen yedek formatı: $version",
            )
        }

        // Format 2 ve üzeri yedeklerde checksum zorunludur.
        if (version >= 2) {

            val savedChecksum = json.optString("checksum", "")

            if (!savedChecksum.matches(Regex("^[a-f0-9]{64}$"))) {
                throw IllegalArgumentException(
                    "Yedek dosyasının checksum bilgisi eksik veya geçersiz.",
                )
            }

            // Checksum alanını kaldırarak orijinal JSON içeriğini oluştur.
            json.remove("checksum")

            val calculatedChecksum =
                calculateChecksum(json.toString(2))

            val isValid =
                MessageDigest.isEqual(
                    savedChecksum.toByteArray(Charsets.UTF_8),
                    calculatedChecksum.toByteArray(Charsets.UTF_8),
                )

            if (!isValid) {
                throw IllegalArgumentException(
                    "Yedek dosyasının bütünlük kontrolü başarısız. " +
                        "Dosya değiştirilmiş veya bozulmuş olabilir.",
                )
            }
        }

        val includeBlockedCalls =
            json.optBoolean("includeBlockedCalls", false)

        val rulesArray =
            json.optJSONArray("blockingRules")
                ?: throw IllegalArgumentException(
                    "Yedekte engelleme kuralları bulunamadı.",
                )

        val allowedArray =
            json.optJSONArray("allowedNumbers")
                ?: throw IllegalArgumentException(
                    "Yedekte izin verilen numaralar bulunamadı.",
                )

        val blockedArray =
            json.optJSONArray("blockedCalls") ?: JSONArray()

        // Engelleme kurallarını oku.
        val rules = mutableListOf<BlockingRule>()

        for (i in 0 until rulesArray.length()) {

            val item = rulesArray.getJSONObject(i)

            val countryCode = item.getString("countryCode")
            val isoCode = item.optString("isoCode", "")
            val numberPattern = item.getString("numberPattern")

            validateBackupRule(
                countryCode,
                isoCode,
                numberPattern,
            )

            val createdAt =
                item.optLong(
                    "createdAt",
                    System.currentTimeMillis(),
                )

            validateTimestamp(createdAt, "Engelleme kuralı")

            rules.add(
                BlockingRule(
                    id = item.optLong("id", 0L),
                    countryCode = countryCode,
                    isoCode = isoCode,
                    numberPattern = numberPattern,
                    description = item.optString("description", ""),
                    isActive = item.optBoolean("isActive", true),
                    createdAt = createdAt,
                ),
            )
        }

        // İzin verilen numaraları oku.
        val allowedNumbers = mutableListOf<AllowedNumber>()

        for (i in 0 until allowedArray.length()) {

            val item = allowedArray.getJSONObject(i)

            val countryCode = item.getString("countryCode")
            val isoCode = item.optString("isoCode", "")
            val numberPattern = item.getString("numberPattern")

            validateBackupRule(
                countryCode,
                isoCode,
                numberPattern,
            )

            val createdAt =
                item.optLong(
                    "createdAt",
                    System.currentTimeMillis(),
                )

            validateTimestamp(createdAt, "İzin verilen numara")

            allowedNumbers.add(
                AllowedNumber(
                    id = item.optLong("id", 0L),
                    countryCode = countryCode,
                    isoCode = isoCode,
                    numberPattern = numberPattern,
                    description = item.optString("description", ""),
                    createdAt = createdAt,
                ),
            )
        }

        // Engellenen aramaları oku.
        val blockedCalls = mutableListOf<BlockedCall>()

        if (includeBlockedCalls) {

            for (i in 0 until blockedArray.length()) {

                val item = blockedArray.getJSONObject(i)

                val phoneNumber = item.getString("phoneNumber")

                if (phoneNumber.isBlank()) {
                    throw IllegalArgumentException(
                        "Arama geçmişinde boş telefon numarası bulundu.",
                    )
                }

                val callTimestamp =
                    item.optLong(
                        "callTimestamp",
                        System.currentTimeMillis(),
                    )

                validateTimestamp(callTimestamp, "Arama geçmişi")

                val matchedRuleId =
                    if (
                        item.has("matchedRuleId") &&
                        !item.isNull("matchedRuleId")
                    ) {
                        item.getLong("matchedRuleId")
                    } else {
                        null
                    }

                if (matchedRuleId != null && matchedRuleId < 0L) {
                    throw IllegalArgumentException(
                        "Arama geçmişinde geçersiz kural ID bulundu.",
                    )
                }

                blockedCalls.add(
                    BlockedCall(
                        id = item.optLong("id", 0L),
                        phoneNumber = phoneNumber,
                        countryCode =
                            if (
                                item.has("countryCode") &&
                                !item.isNull("countryCode")
                            ) {
                                item.getString("countryCode")
                            } else {
                                null
                            },
                        matchedRuleId = matchedRuleId,
                        matchedRuleDescription =
                            item.optString(
                                "matchedRuleDescription",
                                "",
                            ),
                        callTimestamp = callTimestamp,
                    ),
                )
            }
        }

        validateIds(rules.map { it.id }, "Engelleme kuralları")
        validateIds(allowedNumbers.map { it.id }, "İzin verilen numaralar")
        validateIds(blockedCalls.map { it.id }, "Arama geçmişi")

        return DatabaseBackupData(
            blockingRules = rules,
            allowedNumbers = allowedNumbers,
            blockedCalls = blockedCalls,
            includeBlockedCalls = includeBlockedCalls,
        )
    }

    /**
     * Yeni yedeklerde ISO koduna göre,
     * eski yedeklerde temel kurallara göre doğrulama yapar.
     */
    private fun validateBackupRule(
        countryCode: String,
        isoCode: String,
        numberPattern: String,
    ) {

        // Eski yedeklerde ISO kodu bulunmayabilir.
        if (isoCode.isBlank()) {

            if (!countryCode.matches(Regex("^\\+[1-9][0-9]{0,3}$"))) {
                throw IllegalArgumentException(
                    "Yedekte geçersiz telefon ülke kodu bulundu.",
                )
            }

            if (
                numberPattern.isBlank() ||
                !numberPattern.matches(Regex("^[0-9*]+$")) ||
                numberPattern.length < 3
            ) {
                throw IllegalArgumentException(
                    "Yedekte geçersiz numara şablonu bulundu.",
                )
            }

            return
        }

        val error =
            RuleValidator.validate(
                countryCode,
                isoCode,
                numberPattern,
            )

        if (error != null) {
            throw IllegalArgumentException(
                "Yedekte geçersiz numara kaydı: $error",
            )
        }
    }

    /**
     * Negatif zaman damgalarını engeller.
     */
    private fun validateTimestamp(
        timestamp: Long,
        tableName: String,
    ) {

        if (timestamp < 0L) {
            throw IllegalArgumentException(
                "$tableName içerisinde geçersiz zaman damgası bulundu.",
            )
        }
    }

    /**
     * Aynı tabloda yinelenen pozitif ID değerlerini kontrol eder.
     */
    private fun validateIds(
        ids: List<Long>,
        tableName: String,
    ) {

        val existingIds = mutableSetOf<Long>()

        ids.forEach { id ->

            if (id < 0L) {
                throw IllegalArgumentException(
                    "$tableName içerisinde geçersiz ID bulundu.",
                )
            }

            if (id > 0L && !existingIds.add(id)) {
                throw IllegalArgumentException(
                    "$tableName içerisinde yinelenen ID bulundu: $id",
                )
            }
        }
    }

    /**
     * JSON içeriğinin SHA-256 özetini hesaplar.
     */
    private fun calculateChecksum(content: String): String {

        val digest = MessageDigest.getInstance("SHA-256")

        val hash = digest.digest(
            content.toByteArray(Charsets.UTF_8),
        )

        return hash.joinToString("") { byte ->
            "%02x".format(byte.toInt() and 0xff)
        }
    }
}