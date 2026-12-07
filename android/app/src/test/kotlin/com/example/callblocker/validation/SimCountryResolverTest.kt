
package com.example.callblocker.validation

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class SimCountryResolverTest {

    @Test
    fun twoTurkishSimsReturnTR() {
        assertEquals(
            "TR",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR", "TR")
            )
        )
    }

    @Test
    fun differentCountriesReturnNull() {
        assertNull(
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR", "DE")
            )
        )
    }

    @Test
    fun oneTurkishSimReturnsTR() {
        assertEquals(
            "TR",
            CallSubscriptionResolver.resolveCommonCountry(
                listOf("TR")
            )
        )
    }

    @Test
    fun emptyCountriesReturnNull() {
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
                listOf("tr", "TR")
            )
        )
    }
}
