
package com.example.callblocker.validation

import android.content.Context
import android.telephony.TelephonyManager
import android.util.Log

object SimCountryResolver {

    private const val TAG = "SimCountryResolver"

    fun getCountryIso(
        context: Context,
        subscriptionId: Int?
    ): String? {

        if (subscriptionId == null) {
            Log.d(TAG, "SIM ID bulunamadı.")
            return null
        }

        return try {
            val baseManager =
                context.getSystemService(
                    TelephonyManager::class.java
                ) ?: return null

            val manager =
                baseManager.createForSubscriptionId(
                    subscriptionId
                )

            val country =
                manager.simCountryIso
                    .takeIf { it.isNotBlank() }
                    ?.uppercase()

            Log.d(TAG, "SIM ülke ISO: ${country ?: "BULUNAMADI"}")

            country

        } catch (e: SecurityException) {
            Log.e(TAG, "SIM ülke bilgisi izni yok.", e)
            null
        } catch (e: Exception) {
            Log.e(TAG, "SIM ülke bilgisi okunamadı.", e)
            null
        }
    }
}
