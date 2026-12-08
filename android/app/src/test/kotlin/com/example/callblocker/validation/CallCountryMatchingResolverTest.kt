
package com.example.callblocker.validation

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class CallCountryMatchingResolverTest {

    @Test
    fun resolvedTurkishSimReturnsTR() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 1,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to "DE"
            )
        )

        assertEquals("TR", result)
    }

    @Test
    fun resolvedGermanSimReturnsDE() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 2,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to "DE"
            )
        )

        assertEquals("DE", result)
    }

    @Test
    fun unresolvedCallWithSameCountrySimsReturnsCommonCountry() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = null,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to "TR"
            )
        )

        assertEquals("TR", result)
    }

    @Test
    fun unresolvedCallWithDifferentCountrySimsReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = null,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to "DE"
            )
        )

        assertNull(result)
    }

    @Test
    fun missingCountryInformationReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = null,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to null
            )
        )

        assertNull(result)
    }

    @Test
    fun missingSubscriptionCountryReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 2,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR"
            )
        )

        assertNull(result)
    }

    @Test
    fun inactiveResolvedSubscriptionReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 3,
            activeSubscriptionIds = listOf(1, 2),
            countryBySubscriptionId = mapOf(
                1 to "TR",
                2 to "TR",
                3 to "DE"
            )
        )

        assertNull(result)
    }

    @Test
    fun emptyActiveSubscriptionsReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = null,
            activeSubscriptionIds = emptyList(),
            countryBySubscriptionId = emptyMap()
        )

        assertNull(result)
    }

    @Test
    fun lowercaseCountryIsNormalized() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 1,
            activeSubscriptionIds = listOf(1),
            countryBySubscriptionId = mapOf(
                1 to "tr"
            )
        )

        assertEquals("TR", result)
    }

    @Test
    fun blankCountryReturnsNull() {
        val result = CallCountryMatchingResolver.resolveCountryForMatching(
            resolvedSubscriptionId = 1,
            activeSubscriptionIds = listOf(1),
            countryBySubscriptionId = mapOf(
                1 to " "
            )
        )

        assertNull(result)
    }
}
