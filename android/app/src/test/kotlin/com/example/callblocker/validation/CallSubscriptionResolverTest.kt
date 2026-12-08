
package com.example.callblocker.validation

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class CallSubscriptionResolverTest {

    @Test
    fun sameCountrySimsReturnCommonCountry() {
        assertEquals(
            "TR",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR", "TR")
            )
        )
    }

    @Test
    fun differentCountrySimsReturnNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR", "DE")
            )
        )
    }

    @Test
    fun singleSimReturnsItsCountry() {
        assertEquals(
            "DE",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("DE")
            )
        )
    }

    @Test
    fun emptyListReturnsNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                emptyList()
            )
        )
    }

    @Test
    fun duplicateCountriesAreNormalized() {
        assertEquals(
            "TR",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("tr", "TR", " tr ")
            )
        )
    }

    @Test
fun blankCountriesReturnNull() {
    assertNull(
        CallSubscriptionResolver.resolveCommonCountry(
            listOf("", "TR", " ")
        )
    )
}

    @Test
    fun allBlankCountriesReturnNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("", " ", "")
            )
        )
    }

    @Test
    fun reversedDifferentCountriesReturnNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("DE", "TR")
            )
        )
    }

    @Test
    fun multipleDifferentCountriesReturnNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR", "DE", "GB")
            )
        )
    }

    @Test
    fun lowercaseGermanCountryReturnsUppercase() {
        assertEquals(
            "DE",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("de", "DE")
            )
        )
    }

    @Test
    fun whitespaceCountriesAreNormalized() {
        assertEquals(
            "TR",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf(" TR ", "tr")
            )
        )
    }
}
