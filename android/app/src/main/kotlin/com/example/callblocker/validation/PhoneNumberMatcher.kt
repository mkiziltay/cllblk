
package com.example.callblocker.validation

import android.content.Context
import android.util.Log
import com.example.callblocker.database.AllowedNumber
import com.example.callblocker.database.BlockingRule
import com.google.i18n.phonenumbers.NumberParseException
import com.google.i18n.phonenumbers.PhoneNumberUtil

object PhoneNumberMatcher {

    private const val TAG = "PhoneNumberMatcher"

    private val phoneUtil = PhoneNumberUtil.getInstance()

    private val countryRegions = mapOf(
        "90" to "TR",
        "1" to "US",
        "44" to "GB",
        "49" to "DE",
        "33" to "FR",
        "39" to "IT",
        "34" to "ES",
        "31" to "NL",
        "32" to "BE",
        "43" to "AT",
        "41" to "CH",
        "7" to "RU",
        "994" to "AZ",
        "995" to "GE",
        "30" to "GR",
        "359" to "BG",
        "40" to "RO",
        "48" to "PL",
        "351" to "PT",
        "61" to "AU",
        "81" to "JP",
        "86" to "CN",
        "91" to "IN",
        "971" to "AE",
        "966" to "SA",
        "98" to "IR",
        "55" to "BR",
        "52" to "MX",
        "82" to "KR",
        "380" to "UA"
    )

    // Engelleme kuralı eşleştirme
    fun matches(
        context: Context,
        phoneNumber: String?,
        rule: BlockingRule,
        simCountryIso: String?
    ): Boolean {

        return matchesPattern(
            phoneNumber,
            rule.countryCode,
            rule.numberPattern,
            simCountryIso
        )
    }

    // İzin verilen numara eşleştirme
    fun matches(
        context: Context,
        phoneNumber: String?,
        allowedNumber: AllowedNumber,
        simCountryIso: String?
    ): Boolean {

        return matchesPattern(
            phoneNumber,
            allowedNumber.countryCode,
            allowedNumber.numberPattern,
            simCountryIso
        )
    }

    // Ortak numara eşleştirme algoritması
    private fun matchesPattern(
        phoneNumber: String?,
        ruleCountryCode: String,
        pattern: String,
        simCountryIso: String?
    ): Boolean {

        if (phoneNumber.isNullOrBlank()) return false

        val countryCode =
            ruleCountryCode.filter { it.isDigit() }

        if (
            countryCode.isBlank() ||
            pattern.isBlank() ||
            !pattern.all { it in '0'..'9' || it == '*' }
        ) {
            return false
        }

        if (countryRegions[countryCode] == null) {
            return false
        }

        val input = phoneNumber.trim()
        val digits = input.filter { it.isDigit() }

        val isInternational =
            input.startsWith("+") || digits.startsWith("00")

        try {

            val parsed = if (isInternational) {

                val normalizedInput =
                    if (digits.startsWith("00")) {
                        "+" + digits.removePrefix("00")
                    } else {
                        input
                    }

                phoneUtil.parse(normalizedInput, null)

            } else {

                val iso = simCountryIso
                    ?.uppercase()
                    ?.takeIf { it.isNotBlank() }
                    ?: run {
                        Log.d(
                            TAG,
                            "SIM ülke bilgisi güvenilir değil."
                        )
                        return false
                    }

                phoneUtil.parse(input, iso)
            }

            if (!phoneUtil.isValidNumber(parsed)) {
                Log.d(TAG, "Telefon numarası geçerli değil.")
                return false
            }

            val actualCountryCode =
                parsed.countryCode.toString()

            if (actualCountryCode != countryCode) {
                Log.d(
                    TAG,
                    "Ülke kodu uyuşmuyor: " +
                        "gelen=$actualCountryCode " +
                        "kural=$countryCode"
                )
                return false
            }

            val nationalNumber =
                parsed.nationalNumber.toString()

            if (nationalNumber.length != pattern.length) {
                Log.d(TAG, "Numara uzunluğu uyuşmuyor.")
                return false
            }

            val matched = pattern.indices.all { index ->
                pattern[index] == '*' ||
                    pattern[index] == nationalNumber[index]
            }

            Log.d(TAG, "Kural ülke kodu: $countryCode")
            Log.d(TAG, "Algılanan ülke kodu: $actualCountryCode")
            Log.d(TAG, "Numara eşleşme sonucu: $matched")

            return matched

        } catch (e: NumberParseException) {

            Log.d(
                TAG,
                "Numara çözümlenemedi: ${e.message}"
            )
            return false

        } catch (e: Exception) {

            Log.e(
                TAG,
                "Numara eşleştirme hatası.",
                e
            )
            return false
        }
    }

    
fun matchesRule(
    phoneNumber: String?,
    rule: BlockingRule,
    simCountryIso: String?
): Boolean {
    return matchesPattern(
        phoneNumber,
        rule.countryCode,
        rule.numberPattern,
        simCountryIso
    )
}

fun matchesAllowedNumber(
    phoneNumber: String?,
    allowedNumber: AllowedNumber,
    simCountryIso: String?
): Boolean {
    return matchesPattern(
        phoneNumber,
        allowedNumber.countryCode,
        allowedNumber.numberPattern,
        simCountryIso
    )
}

}
