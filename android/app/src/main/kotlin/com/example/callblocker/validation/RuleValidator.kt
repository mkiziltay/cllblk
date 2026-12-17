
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
            return "Country code cannot be empty."
        }

        if (!countryCode.matches(Regex("^\\+[1-9][0-9]{0,3}$"))) {
            return "Invalid country code."
        }

        if (!isoCode.matches(Regex("^[A-Z]{2}$"))) {
            return "Invalid country ISO code."
        }

        if (numberPattern.isBlank()) {
            return "Number template cannot be empty."
        }

        if (!numberPattern.matches(Regex("^[0-9*]+$"))) {
            return "Number template can only contain digits and *."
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
            return "The phone number length for the selected country could not be determined."
        }

        if (numberPattern.length !in possibleLengths) {
            val expectedLengths = possibleLengths
                .sorted()
                .joinToString(" or ")

            return "For this country, the number template must be $expectedLengths characters long."
        }

        return null
    }
}
