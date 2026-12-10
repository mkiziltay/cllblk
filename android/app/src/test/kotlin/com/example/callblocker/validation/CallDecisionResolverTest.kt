
package com.example.callblocker.validation

import com.example.callblocker.database.AllowedNumber
import com.example.callblocker.database.BlockingRule
import org.junit.Assert.assertEquals
import org.junit.Test

class CallDecisionResolverTest {
    private fun allowedNumber() =
        AllowedNumber(
            countryCode = "+90",
            numberPattern = "5371234567",
            description = "İzin verilen numara",
        )

    private fun blockingRule() =
        BlockingRule(
            countryCode = "+90",
            numberPattern = "5371234567",
            description = "Engelleme kuralı",
        )

    @Test
    fun allowedNumberHasPriorityOverBlockingRule() {
        val result =
            CallDecisionResolver.resolve(
                phoneNumber = "+905371234567",
                allowedNumbers = listOf(allowedNumber()),
                blockingRules = listOf(blockingRule()),
                simCountryIso = null,
            )

        assertEquals(CallDecision.ALLOW, result)
    }

    @Test
    fun blockingRuleBlocksNumberNotInAllowedList() {
        val result =
            CallDecisionResolver.resolve(
                phoneNumber = "+905371234567",
                allowedNumbers = emptyList(),
                blockingRules = listOf(blockingRule()),
                simCountryIso = null,
            )

        assertEquals(CallDecision.BLOCK, result)
    }

    @Test
    fun unknownNumberIsAllowed() {
        val result =
            CallDecisionResolver.resolve(
                phoneNumber = "+905551112233",
                allowedNumbers = emptyList(),
                blockingRules = listOf(blockingRule()),
                simCountryIso = null,
            )

        assertEquals(CallDecision.ALLOW, result)
    }

    @Test
    fun allowedNumberIsAllowedWithoutBlockingRules() {
        val result =
            CallDecisionResolver.resolve(
                phoneNumber = "+905371234567",
                allowedNumbers = listOf(allowedNumber()),
                blockingRules = emptyList(),
                simCountryIso = null,
            )

        assertEquals(CallDecision.ALLOW, result)
    }

    @Test
    fun emptyPhoneNumberIsAllowed() {
        val result =
            CallDecisionResolver.resolve(
                phoneNumber = null,
                allowedNumbers = emptyList(),
                blockingRules = listOf(blockingRule()),
                simCountryIso = null,
            )

        assertEquals(CallDecision.ALLOW, result)
    }
}
