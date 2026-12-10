
package com.example.callblocker.validation

import com.example.callblocker.database.AllowedNumber
import com.example.callblocker.database.BlockingRule

enum class CallDecision {
    ALLOW,
    BLOCK
}

object CallDecisionResolver {

    fun resolve(
        phoneNumber: String?,
        allowedNumbers: List<AllowedNumber>,
        blockingRules: List<BlockingRule>,
        simCountryIso: String?
    ): CallDecision {

        if (phoneNumber.isNullOrBlank()) {
            return CallDecision.ALLOW
        }

        // 1. Önce izin verilen numaraları kontrol et.
        val isAllowed = allowedNumbers.any { allowed ->

            PhoneNumberMatcher.matchesAllowedNumber(
                phoneNumber,
                allowed,
                simCountryIso
            )
        }

        if (isAllowed) {
            return CallDecision.ALLOW
        }

        // 2. İzin verilenlerde yoksa engelleme kurallarını kontrol et.
        val shouldBlock = blockingRules.any { rule ->

            PhoneNumberMatcher.matchesRule(
                phoneNumber,
                rule,
                simCountryIso
            )
        }

        return if (shouldBlock) {
            CallDecision.BLOCK
        } else {
            CallDecision.ALLOW
        }
    }
}
