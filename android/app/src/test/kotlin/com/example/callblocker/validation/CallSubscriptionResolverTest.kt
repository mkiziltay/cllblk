
package com.example.callblocker.validation

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class CallSubscriptionResolverTest {

    @Test
    fun sameCountrySimsReturnCommonCountry() {
        val result = CallSubscriptionResolver.resolveCommonCountry(
            listOf("TR", "TR")
        )

        assertEquals("TR", result)
    }

    @Test
    fun differentCountrySimsReturnNull() {
        val result = CallSubscriptionResolver.resolveCommonCountry(
            listOf("TR", "DE")
        )

        assertNull(result)
    }

    @Test
    fun singleSimReturnsItsCountry() {
        val result = CallSubscriptionResolver.resolveCommonCountry(
            listOf("DE")
        )

        assertEquals("DE", result)
    }

    @Test
    fun emptyListReturnsNull() {
        val result = CallSubscriptionResolver.resolveCommonCountry(
            emptyList()
        )

        assertNull(result)
    }

    @Test
    fun duplicateCountriesAreNormalized() {
        val result = CallSubscriptionResolver.resolveCommonCountry(
            listOf("tr", "TR", " tr ")
        )

        assertEquals("TR", result)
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
        val result = CallSubscriptionResolver.resolveCommonCountry(
            listOf("", " ", "")
        )

        assertNull(result)
    }

    @Test
fun turkishAndGermanSimsReturnNull() {
    assertNull(
        CallSubscriptionResolver.resolveCommonCountry(
            listOf("TR", "DE")
        )
    )
}

@Test
fun germanAndUkSimsReturnNull() {
    assertNull(
        CallSubscriptionResolver.resolveCommonCountry(
            listOf("DE", "GB")
        )
    )
}

@Test
fun countriesWithDifferentLetterCasesReturnCommonCountry() {
    assertEquals(
        "TR",
        CallSubscriptionResolver.resolveCommonCountry(
            listOf("tr", "TR", "Tr")
        )
    )
}

@Test
fun missingCountryInformationReturnsNull() {
    assertNull(
        CallSubscriptionResolver.resolveCommonCountry(
            listOf("TR", null ?: "")
        )
    )
}
}
