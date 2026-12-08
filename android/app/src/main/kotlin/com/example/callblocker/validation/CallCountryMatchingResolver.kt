
package com.example.callblocker.validation

object CallCountryMatchingResolver {

    fun resolveCountryForMatching(
        resolvedSubscriptionId: Int?,
        activeSubscriptionIds: List<Int>,
        countryBySubscriptionId: Map<Int, String?>
    ): String? {

        // Çağrı SIM'i belirlenmişse yalnızca o SIM'i kullan.
        if (resolvedSubscriptionId != null) {

            if (resolvedSubscriptionId !in activeSubscriptionIds) {
                return null
            }

            return countryBySubscriptionId[resolvedSubscriptionId]
                ?.trim()
                ?.takeIf { it.isNotBlank() }
                ?.uppercase()
        }

        // Çağrı SIM'i belirlenememişse aktif SIM'leri değerlendir.
        if (activeSubscriptionIds.isEmpty()) {
            return null
        }

        val countries = activeSubscriptionIds.map { subscriptionId ->

            countryBySubscriptionId[subscriptionId]
                ?.trim()
                ?.takeIf { it.isNotBlank() }
                ?: return null
        }

        // Bütün SIM'ler aynı ülkedeyse ortak ülkeyi döndür.
        return CallSubscriptionResolver.resolveCommonCountry(countries)
    }
}
