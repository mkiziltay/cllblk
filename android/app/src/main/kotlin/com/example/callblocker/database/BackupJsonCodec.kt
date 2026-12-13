
package com.example.callblocker.database

import org.json.JSONArray
import org.json.JSONObject

/**
 * CallBlocker JSON yedek dosyası oluşturma ve okuma işlemleri.
 */
object BackupJsonCodec {
    private const val FORMAT_VERSION = 1
    private const val APP_NAME = "CallBlocker"

    /**
     * Veritabanı verilerini JSON formatına dönüştürür.
     */
    fun encode(data: DatabaseBackupData): String {
        val root = JSONObject()

        root.put("formatVersion", FORMAT_VERSION)
        root.put("appName", APP_NAME)
        root.put("createdAt", System.currentTimeMillis())
        root.put("includeBlockedCalls", data.includeBlockedCalls)

        val rulesArray = JSONArray()

        data.blockingRules.forEach { rule ->

            val item = JSONObject()

            item.put("id", rule.id)
            item.put("countryCode", rule.countryCode)
            item.put("isoCode", rule.isoCode)
            item.put("numberPattern", rule.numberPattern)
            item.put("description", rule.description)
            item.put("isActive", rule.isActive)
            item.put("createdAt", rule.createdAt)

            rulesArray.put(item)
        }

        root.put("blockingRules", rulesArray)

        val allowedArray = JSONArray()

        data.allowedNumbers.forEach { number ->

            val item = JSONObject()

            item.put("id", number.id)
            item.put("countryCode", number.countryCode)
            item.put("isoCode", number.isoCode)
            item.put("numberPattern", number.numberPattern)
            item.put("description", number.description)
            item.put("createdAt", number.createdAt)

            allowedArray.put(item)
        }

        root.put("allowedNumbers", allowedArray)

        val blockedCallsArray = JSONArray()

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

            blockedCallsArray.put(item)
        }

        root.put("blockedCalls", blockedCallsArray)

        return root.toString(2)
    }

    /**
     * JSON yedek dosyasını okuyup doğrular.
     */
    fun decode(json: String): DatabaseBackupData {
        require(json.isNotBlank()) {
            "Yedek dosyası boş."
        }

        val root = JSONObject(json)

        val formatVersion = root.requiredInt("formatVersion")

        require(formatVersion == FORMAT_VERSION) {
            "Desteklenmeyen yedek formatı: $formatVersion"
        }

        require(root.requiredString("appName") == APP_NAME) {
            "Bu dosya CallBlocker yedeği değil."
        }

        root.requiredLong("createdAt")

        val includeBlockedCalls =
            root.requiredBoolean("includeBlockedCalls")

        val rulesArray = root.requiredArray("blockingRules")
        val allowedArray = root.requiredArray("allowedNumbers")
        val callsArray = root.requiredArray("blockedCalls")

        val rules = mutableListOf<BlockingRule>()

        for (i in 0 until rulesArray.length()) {
            val item = rulesArray.getJSONObject(i)

            rules.add(
                BlockingRule(
                    id =
                        item.requiredLong("id").also {
                            require(it > 0) { "Geçersiz kural ID." }
                        },
                    countryCode = item.requiredString("countryCode"),
                    isoCode = item.optionalString("isoCode") ?: "",
                    numberPattern = item.requiredString("numberPattern"),
                    description = item.requiredString("description"),
                    isActive = item.requiredBoolean("isActive"),
                    createdAt = item.requiredLong("createdAt"),
                ),
            )
        }

        val allowedNumbers = mutableListOf<AllowedNumber>()

        for (i in 0 until allowedArray.length()) {
            val item = allowedArray.getJSONObject(i)

            allowedNumbers.add(
                AllowedNumber(
                    id =
                        item.requiredLong("id").also {
                            require(it > 0) { "Geçersiz izin verilen numara ID." }
                        },
                    countryCode = item.requiredString("countryCode"),
                    isoCode = item.optionalString("isoCode") ?: "",
                    numberPattern = item.requiredString("numberPattern"),
                    description = item.requiredString("description"),
                    createdAt = item.requiredLong("createdAt"),
                ),
            )
        }

        val blockedCalls = mutableListOf<BlockedCall>()

        for (i in 0 until callsArray.length()) {
            val item = callsArray.getJSONObject(i)

            val countryCode =
                item.optionalString("countryCode")

            val matchedRuleId =
                item.optionalLong("matchedRuleId")

            blockedCalls.add(
                BlockedCall(
                    id =
                        item.requiredLong("id").also {
                            require(it > 0) { "Geçersiz geçmiş kayıt ID." }
                        },
                    phoneNumber = item.requiredString("phoneNumber"),
                    countryCode = countryCode,
                    matchedRuleId = matchedRuleId,
                    matchedRuleDescription =
                        item.requiredString("matchedRuleDescription"),
                    callTimestamp = item.requiredLong("callTimestamp"),
                ),
            )
        }

        require(includeBlockedCalls || blockedCalls.isEmpty()) {
            "Geçmiş dahil edilmeyen yedekte geçmiş kayıtları bulunamaz."
        }

        validateUniqueIds(rules.map { it.id }, "kural")
        validateUniqueIds(allowedNumbers.map { it.id }, "izin verilen numara")
        validateUniqueIds(blockedCalls.map { it.id }, "geçmiş")

        return DatabaseBackupData(
            blockingRules = rules,
            allowedNumbers = allowedNumbers,
            blockedCalls = blockedCalls,
            includeBlockedCalls = includeBlockedCalls,
        )
    }

    private fun validateUniqueIds(
        ids: List<Long>,
        label: String,
    ) {
        require(ids.distinct().size == ids.size) {
            "Yedek dosyasında yinelenen $label ID değeri bulundu."
        }
    }

    private fun JSONObject.requiredString(key: String): String {
        require(has(key) && !isNull(key)) {
            "Eksik veya geçersiz alan: $key"
        }

        val value = get(key)

        require(value is String) {
            "Geçersiz metin alanı: $key"
        }

        return value
    }

    private fun JSONObject.requiredBoolean(key: String): Boolean {
        require(has(key)) {
            "Eksik alan: $key"
        }

        val value = get(key)

        require(value is Boolean) {
            "Geçersiz mantıksal alan: $key"
        }

        return value
    }

    private fun JSONObject.requiredLong(key: String): Long {
        require(has(key) && !isNull(key)) {
            "Eksik sayısal alan: $key"
        }

        val value = get(key)

        require(value is Number) {
            "Geçersiz sayısal alan: $key"
        }

        val number = value.toDouble()

        require(number.isFinite() && number == number.toLong().toDouble()) {
            "Geçersiz tam sayı alanı: $key"
        }

        return value.toLong()
    }

    private fun JSONObject.requiredInt(key: String): Int {
        val value = requiredLong(key)

        require(value in Int.MIN_VALUE..Int.MAX_VALUE) {
            "Geçersiz sürüm numarası."
        }

        return value.toInt()
    }

    private fun JSONObject.optionalString(key: String): String? {
        if (!has(key) || isNull(key)) {
            return null
        }

        val value = get(key)

        require(value is String) {
            "Geçersiz metin alanı: $key"
        }

        return value
    }

    private fun JSONObject.optionalLong(key: String): Long? {
        if (!has(key) || isNull(key)) {
            return null
        }

        return requiredLong(key)
    }

    private fun JSONObject.requiredArray(key: String): JSONArray {
        require(has(key) && !isNull(key)) {
            "Eksik liste alanı: $key"
        }

        return getJSONArray(key)
    }
}
