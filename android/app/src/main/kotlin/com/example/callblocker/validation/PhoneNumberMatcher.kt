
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

    private val countryRegions =
        mapOf(
            "93" to "AF",
            "355" to "AL",
            "213" to "DZ",
            "376" to "AD",
            "244" to "AO",
            "1268" to "AG",
            "54" to "AR",
            "374" to "AM",
            "61" to "AU",
            "43" to "AT",
            "994" to "AZ",
            "1242" to "BS",
            "973" to "BH",
            "880" to "BD",
            "1246" to "BB",
            "375" to "BY",
            "32" to "BE",
            "501" to "BZ",
            "229" to "BJ",
            "975" to "BT",
            "591" to "BO",
            "387" to "BA",
            "267" to "BW",
            "55" to "BR",
            "673" to "BN",
            "359" to "BG",
            "226" to "BF",
            "257" to "BI",
            "855" to "KH",
            "237" to "CM",
            "1" to "CA",
            "238" to "CV",
            "236" to "CF",
            "235" to "TD",
            "56" to "CL",
            "86" to "CN",
            "57" to "CO",
            "269" to "KM",
            "506" to "CR",
            "385" to "HR",
            "53" to "CU",
            "357" to "CY",
            "420" to "CZ",
            "243" to "CD",
            "45" to "DK",
            "253" to "DJ",
            "1767" to "DM",
            "1809" to "DO",
            "593" to "EC",
            "20" to "EG",
            "503" to "SV",
            "240" to "GQ",
            "291" to "ER",
            "372" to "EE",
            "268" to "SZ",
            "251" to "ET",
            "679" to "FJ",
            "358" to "FI",
            "33" to "FR",
            "241" to "GA",
            "220" to "GM",
            "995" to "GE",
            "49" to "DE",
            "233" to "GH",
            "30" to "GR",
            "1473" to "GD",
            "502" to "GT",
            "224" to "GN",
            "245" to "GW",
            "592" to "GY",
            "509" to "HT",
            "504" to "HN",
            "36" to "HU",
            "354" to "IS",
            "91" to "IN",
            "62" to "ID",
            "98" to "IR",
            "964" to "IQ",
            "353" to "IE",
            "972" to "IL",
            "39" to "IT",
            "225" to "CI",
            "1876" to "JM",
            "81" to "JP",
            "962" to "JO",
            "7" to "KZ",
            "254" to "KE",
            "686" to "KI",
            "965" to "KW",
            "996" to "KG",
            "856" to "LA",
            "371" to "LV",
            "961" to "LB",
            "266" to "LS",
            "231" to "LR",
            "218" to "LY",
            "423" to "LI",
            "370" to "LT",
            "352" to "LU",
            "261" to "MG",
            "265" to "MW",
            "60" to "MY",
            "960" to "MV",
            "223" to "ML",
            "356" to "MT",
            "692" to "MH",
            "222" to "MR",
            "230" to "MU",
            "52" to "MX",
            "691" to "FM",
            "373" to "MD",
            "377" to "MC",
            "976" to "MN",
            "382" to "ME",
            "212" to "MA",
            "258" to "MZ",
            "95" to "MM",
            "264" to "NA",
            "674" to "NR",
            "977" to "NP",
            "31" to "NL",
            "64" to "NZ",
            "505" to "NI",
            "227" to "NE",
            "234" to "NG",
            "850" to "KP",
            "389" to "MK",
            "47" to "NO",
            "968" to "OM",
            "92" to "PK",
            "680" to "PW",
            "970" to "PS",
            "507" to "PA",
            "675" to "PG",
            "595" to "PY",
            "51" to "PE",
            "63" to "PH",
            "48" to "PL",
            "351" to "PT",
            "974" to "QA",
            "242" to "CG",
            "40" to "RO",
            "7" to "RU",
            "250" to "RW",
            "1869" to "KN",
            "1758" to "LC",
            "1784" to "VC",
            "685" to "WS",
            "378" to "SM",
            "239" to "ST",
            "966" to "SA",
            "221" to "SN",
            "381" to "RS",
            "248" to "SC",
            "232" to "SL",
            "65" to "SG",
            "421" to "SK",
            "386" to "SI",
            "677" to "SB",
            "252" to "SO",
            "27" to "ZA",
            "82" to "KR",
            "211" to "SS",
            "34" to "ES",
            "94" to "LK",
            "249" to "SD",
            "597" to "SR",
            "46" to "SE",
            "41" to "CH",
            "963" to "SY",
            "886" to "TW",
            "992" to "TJ",
            "255" to "TZ",
            "66" to "TH",
            "670" to "TL",
            "228" to "TG",
            "676" to "TO",
            "1868" to "TT",
            "216" to "TN",
            "90" to "TR",
            "993" to "TM",
            "688" to "TV",
            "256" to "UG",
            "380" to "UA",
            "971" to "AE",
            "44" to "GB",
            "1" to "US",
            "598" to "UY",
            "998" to "UZ",
            "678" to "VU",
            "39" to "VA",
            "58" to "VE",
            "84" to "VN",
            "967" to "YE",
            "260" to "ZM",
            "263" to "ZW"
        )

    // Engelleme kuralı eşleştirme
    fun matches(
        context: Context,
        phoneNumber: String?,
        rule: BlockingRule,
        simCountryIso: String?,
    ): Boolean =
        matchesPattern(
            phoneNumber,
            rule.countryCode,
            rule.numberPattern,
            simCountryIso,
        )

    // İzin verilen numara eşleştirme
    fun matches(
        context: Context,
        phoneNumber: String?,
        allowedNumber: AllowedNumber,
        simCountryIso: String?,
    ): Boolean =
        matchesPattern(
            phoneNumber,
            allowedNumber.countryCode,
            allowedNumber.numberPattern,
            simCountryIso,
        )

    // Ortak numara eşleştirme algoritması
    private fun matchesPattern(
        phoneNumber: String?,
        ruleCountryCode: String,
        pattern: String,
        simCountryIso: String?,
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
            val parsed =
                if (isInternational) {
                    val normalizedInput =
                        if (digits.startsWith("00")) {
                            "+" + digits.removePrefix("00")
                        } else {
                            input
                        }

                    phoneUtil.parse(normalizedInput, null)
                } else {
                    val iso =
                        simCountryIso
                            ?.uppercase()
                            ?.takeIf { it.isNotBlank() }
                            ?: run {
                                Log.d(
                                    TAG,
                                    "SIM ülke bilgisi güvenilir değil.",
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
                        "kural=$countryCode",
                )
                return false
            }

            val nationalNumber =
                parsed.nationalNumber.toString()

            if (nationalNumber.length != pattern.length) {
                Log.d(TAG, "Numara uzunluğu uyuşmuyor.")
                return false
            }

            val matched =
                pattern.indices.all { index ->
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
                "Numara çözümlenemedi: ${e.message}",
            )
            return false
        } catch (e: Exception) {
            Log.e(
                TAG,
                "Numara eşleştirme hatası.",
                e,
            )
            return false
        }
    }

    fun matchesRule(
        phoneNumber: String?,
        rule: BlockingRule,
        simCountryIso: String?,
    ): Boolean =
        matchesPattern(
            phoneNumber,
            rule.countryCode,
            rule.numberPattern,
            simCountryIso,
        )

    fun matchesAllowedNumber(
        phoneNumber: String?,
        allowedNumber: AllowedNumber,
        simCountryIso: String?,
    ): Boolean =
        matchesPattern(
            phoneNumber,
            allowedNumber.countryCode,
            allowedNumber.numberPattern,
            simCountryIso,
        )
}
