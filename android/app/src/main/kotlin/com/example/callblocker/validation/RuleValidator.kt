
package com.example.callblocker.validation

import com.google.i18n.phonenumbers.NumberParseException
import com.google.i18n.phonenumbers.PhoneNumberUtil

object RuleValidator {

    private val phoneUtil = PhoneNumberUtil.getInstance()

    fun validate(
        countryCode: String,
        isoCode: String,
        numberPattern: String
    ): String? {

        if (countryCode.isBlank()) {
            return "Ülke kodu boş olamaz."
        }

        if (!countryCode.matches(Regex("^\\+[1-9][0-9]{0,3}$"))) {
            return "Geçersiz ülke kodu."
        }

        if (!isoCode.matches(Regex("^[A-Z]{2}$"))) {
            return "Geçersiz ülke ISO kodu."
        }

        if (numberPattern.isBlank()) {
            return "Numara şablonu boş olamaz."
        }

        if (!numberPattern.matches(Regex("^[0-9*]+$"))) {
            return "Numara şablonunda yalnızca rakam ve * kullanılabilir."
        }

        val possibleLengths = mutableSetOf<Int>()

        for (length in 2..17) {
            try {
                val testNumber = phoneUtil.parse(
                    "1".repeat(length),
                    isoCode
                )

                val result =
                    phoneUtil.isPossibleNumberWithReason(testNumber)

                if (
                    result == PhoneNumberUtil.ValidationResult.IS_POSSIBLE ||
                    result == PhoneNumberUtil.ValidationResult.IS_POSSIBLE_LOCAL_ONLY
                ) {
                    possibleLengths.add(length)
                }

            } catch (_: NumberParseException) {
                // Bu uzunluk için numara oluşturulamıyorsa devam et.
            }
        }

        if (possibleLengths.isEmpty()) {
            return "Seçilen ülke için telefon numarası uzunluğu belirlenemedi."
        }

        if (numberPattern.length !in possibleLengths) {
            val expectedLengths = possibleLengths
                .sorted()
                .joinToString(" veya ")

            return "Bu ülke için numara şablonu $expectedLengths karakter uzunluğunda olmalıdır."
        }

        return null
    }
}
