
package com.example.callblocker.validation

import android.telecom.Call
import android.telephony.SubscriptionManager
import android.util.Log

object CallSubscriptionResolver {

    private const val TAG = "CallSubscriptionResolver"

    data class SimCountryInfo(
        val subscriptionId: Int,
        val simSlotIndex: Int,
        val countryIso: String
    )

    fun resolveSubscriptionId(
        callDetails: Call.Details,
        subscriptionManager: SubscriptionManager
    ): Int? {

        val accountHandle =
            callDetails.accountHandle ?: run {
                Log.d(TAG, "Çağrı hesabı null; SIM belirlenemedi.")
                return null
            }

        val accountId = accountHandle.id

        if (accountId.isNullOrBlank()) {
            Log.d(TAG, "Telefon hesabı ID boş.")
            return null
        }

        val subscriptions = try {
            subscriptionManager.activeSubscriptionInfoList
        } catch (e: SecurityException) {
            Log.e(TAG, "Abonelik bilgisi okunamadı.", e)
            return null
        }

        val matches = subscriptions.orEmpty().filter { info ->
            info.iccId == accountId
        }

        val result = matches.singleOrNull()?.subscriptionId

        Log.d(
            TAG,
            "Çağrı SIM çözümleme sonucu: ${result ?: "BELİRLENEMEDİ"}"
        )

        return result
    }

    fun resolveCommonCountry(
        countries: List<String>
    ): String? {

        // Herhangi bir SIM'in ülke bilgisi yoksa
        // ortak ülke güvenilir kabul edilmez.
        if (countries.isEmpty() ||
            countries.any { it.isBlank() }
        ) {
            return null
        }

        val normalizedCountries = countries
            .map { it.trim().uppercase() }
            .distinct()

        return normalizedCountries.singleOrNull()
    }
}
