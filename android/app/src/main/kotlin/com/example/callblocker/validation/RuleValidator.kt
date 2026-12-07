
package com.example.callblocker.validation

object RuleValidator {

    fun validate(
        countryCode: String,
        numberPattern: String
    ): String? {

        if (countryCode.isBlank()) {
            return "Ülke kodu boş olamaz."
        }

        if (!countryCode.matches(Regex("^\\+[1-9][0-9]{0,3}$"))) {
            return "Geçersiz ülke kodu."
        }

        if (numberPattern.isBlank()) {
            return "Numara şablonu boş olamaz."
        }

        if (!numberPattern.matches(Regex("^[0-9*]+$"))) {
            return "Numara şablonunda yalnızca rakam ve * kullanılabilir."
        }

        if (numberPattern.length < 3) {
            return "Numara şablonu en az 3 karakter olmalıdır."
        }

        return null
    }
}
