
package com.example.callblocker.validation

import android.content.Context
import com.example.callblocker.database.BlockingRule
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.mockito.Mockito.mock
import com.example.callblocker.database.AllowedNumber

class PhoneNumberMatcherTest {

    private lateinit var context: Context

    @Before
    fun setUp() {
        context = mock(Context::class.java)
    }

    private fun createRule(
        countryCode: String,
        pattern: String
    ) = BlockingRule(
        countryCode = countryCode,
        numberPattern = pattern,
        description = "Test kuralı"
    )

    
@Test
fun allowedTurkishNumberMatchesTurkishNumber() {
    val allowed = AllowedNumber(
        countryCode = "+90",
        numberPattern = "5371234567",
        description = "İzin verilen numara"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "+905371234567",
        allowed,
        null
    )

    assertTrue(result)
}

@Test
fun allowedGermanNumberMatchesGermanNumber() {
    val allowed = AllowedNumber(
        countryCode = "+49",
        numberPattern = "15112345678",
        description = "İzin verilen Alman numarası"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "+4915112345678",
        allowed,
        null
    )

    assertTrue(result)
}

@Test
fun allowedTurkishNumberDoesNotMatchGermanNumber() {
    val allowed = AllowedNumber(
        countryCode = "+90",
        numberPattern = "5371234567",
        description = "İzin verilen numara"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "+4915112345678",
        allowed,
        null
    )

    assertFalse(result)
}

@Test
fun allowedNumberSupportsWildcard() {
    val allowed = AllowedNumber(
        countryCode = "+90",
        numberPattern = "537*******",
        description = "Wildcard numara"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "+905371234567",
        allowed,
        null
    )

    assertTrue(result)
}

@Test
fun allowedNationalNumberMatchesWithTurkishSim() {
    val allowed = AllowedNumber(
        countryCode = "+90",
        numberPattern = "5371234567",
        description = "İzin verilen numara"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "05371234567",
        allowed,
        "TR"
    )

    assertTrue(result)
}

@Test
fun allowedNationalNumberDoesNotMatchUnknownSim() {
    val allowed = AllowedNumber(
        countryCode = "+90",
        numberPattern = "5371234567",
        description = "İzin verilen numara"
    )

    val result = PhoneNumberMatcher.matches(
        context,
        "05371234567",
        allowed,
        null
    )

    assertFalse(result)
}

    
    @Test
    fun turkishNumberMatchesTurkishRule() {
        val result = PhoneNumberMatcher.matches(
            context,
            "+905371234567",
            createRule("+90", "5371234567"),
            null
        )

        assertTrue(result)
    }

    @Test
    fun germanNumberMatchesGermanRule() {
        val result = PhoneNumberMatcher.matches(
            context,
            "+4915112345678",
            createRule("+49", "15112345678"),
            null
        )

        assertTrue(result)
    }

    @Test
    fun turkishNumberDoesNotMatchGermanRule() {
        val result = PhoneNumberMatcher.matches(
            context,
            "+905371234567",
            createRule("+49", "5371234567"),
            null
        )

        assertFalse(result)
    }

    @Test
    fun germanNumberDoesNotMatchTurkishRule() {
        val result = PhoneNumberMatcher.matches(
            context,
            "+4915112345678",
            createRule("+90", "15112345678"),
            null
        )

        assertFalse(result)
    }

    @Test
    fun wildcardMatchesAnyDigit() {
        val result = PhoneNumberMatcher.matches(
            context,
            "+905371234567",
            createRule("+90", "537*******"),
            null
        )

        assertTrue(result)
    }

    @Test
    fun nationalNumberWithoutCountryCodeDoesNotMatch() {
        val result = PhoneNumberMatcher.matches(
            context,
            "05371234567",
            createRule("+90", "5371234567"),
            null
        )

        assertFalse(result)
    }

    @Test
    fun nationalTurkishNumberMatchesTurkishSim() {
        val result = PhoneNumberMatcher.matches(
            context,
            "05371234567",
            createRule("+90", "5371234567"),
            "TR"
        )

        assertTrue(result)
    }

    @Test
    fun nationalTurkishNumberDoesNotMatchGermanSim() {
        val result = PhoneNumberMatcher.matches(
            context,
            "05371234567",
            createRule("+90", "5371234567"),
            "DE"
        )

        assertFalse(result)
    }

    @Test
    fun internationalNumberWithDoubleZeroMatches() {
        val result = PhoneNumberMatcher.matches(
            context,
            "00905371234567",
            createRule("+90", "5371234567"),
            null
        )

        assertTrue(result)
    }

    @Test
    fun nationalNumberDoesNotMatchWhenSimCountryIsUnknown() {
        val result = PhoneNumberMatcher.matches(
            context,
            "05371234567",
            createRule("+49", "15112345678"),
            null
        )

        assertFalse(result)
    }

    @Test
fun germanNumberWithDoubleZeroMatchesGermanRule() {
    assertTrue(
        PhoneNumberMatcher.matches(
            context,
            "004915112345678",
            createRule("+49", "15112345678"),
            null
        )
    )
}

@Test
fun turkishInternationalNumberDoesNotMatchGermanRule() {
    assertFalse(
        PhoneNumberMatcher.matches(
            context,
            "+905371234567",
            createRule("+49", "5371234567"),
            "TR"
        )
    )
}

@Test
fun unknownCountryDoesNotMatchNationalNumber() {
    assertFalse(
        PhoneNumberMatcher.matches(
            context,
            "05371234567",
            createRule("+90", "5371234567"),
            null
        )
    )
}
}
