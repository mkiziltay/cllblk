
package com.example.callblocker.service

import android.telecom.Call
import android.telecom.CallScreeningService
import android.telephony.SubscriptionManager
import android.util.Log
import com.example.callblocker.database.AppDatabase
import com.example.callblocker.validation.CallSubscriptionResolver
import com.example.callblocker.validation.PhoneNumberMatcher
import com.example.callblocker.validation.SimCountryResolver
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withTimeoutOrNull

class CallScreeningServiceImpl : CallScreeningService() {

    companion object {
        private const val TAG = "CallBlockerScreening"
        private const val DATABASE_TIMEOUT = 3000L
    }

    private val serviceScope =
        CoroutineScope(SupervisorJob() + Dispatchers.IO)

    override fun onScreenCall(callDetails: Call.Details) {

        val phoneNumber =
            callDetails.handle?.schemeSpecificPart

        val subscriptionManager =
            getSystemService(SubscriptionManager::class.java)

        val subscriptions = try {
            subscriptionManager?.activeSubscriptionInfoList.orEmpty()
        } catch (e: SecurityException) {
            Log.e(TAG, "Aktif SIM bilgileri okunamadı.", e)
            emptyList()
        }

        val incomingSubscriptionId =
            subscriptionManager?.let {
                CallSubscriptionResolver.resolveSubscriptionId(
                    callDetails,
                    it
                )
            }

        // Her aktif SIM'in ülke bilgisini bir kez oku.
        val simCountries = subscriptions.mapNotNull { info ->

            val countryIso = SimCountryResolver.getCountryIso(
                applicationContext,
                info.subscriptionId
            )

            Log.d(
                TAG,
                "SIM: Slot=${info.simSlotIndex}, " +
                    "ID=${info.subscriptionId}, " +
                    "ISO=${countryIso ?: "BULUNAMADI"}"
            )

            countryIso?.let {
                info.subscriptionId to it
            }
        }

        // Çağrı SIM'i biliniyorsa yalnızca o SIM'i kullan.
        // Bilinmiyorsa bütün aktif SIM'lerin ülkeleri aynı olmalı.
        val countryForMatching = if (incomingSubscriptionId != null) {

            simCountries.firstOrNull {
                it.first == incomingSubscriptionId
            }?.second

        } else {

            val allSimCountriesKnown =
                subscriptions.isNotEmpty() &&
                    simCountries.size == subscriptions.size

            val distinctCountries =
                simCountries.map { it.second }.distinct()

            if (allSimCountriesKnown && distinctCountries.size == 1) {
                distinctCountries.first()
            } else {
                null
            }
        }

        Log.d(TAG, "Gelen arama: ${maskPhoneNumber(phoneNumber)}")
        Log.d(
            TAG,
            "Çağrı SIM ID: ${incomingSubscriptionId ?: "BELİRLENEMEDİ"}"
        )
        Log.d(
            TAG,
            "Aktif SIM ülkeleri: ${simCountries.map { it.second }.distinct()}"
        )
        Log.d(
            TAG,
            "Eşleştirme için SIM ülkesi: ${countryForMatching ?: "GÜVENİLİR DEĞİL"}"
        )

        serviceScope.launch {

            try {

                val dao = AppDatabase
                    .getDatabase(applicationContext)
                    .blockingRuleDao()

                val activeRules = withTimeoutOrNull(DATABASE_TIMEOUT) {
                    dao.getActiveRules()
                }

                if (activeRules == null) {
                    Log.e(TAG, "Veritabanı zaman aşımına uğradı.")

                    respondToCall(
                        callDetails,
                        createResponse(false)
                    )
                    return@launch
                }

                val shouldBlock = activeRules.any { rule ->

                    PhoneNumberMatcher.matches(
                        applicationContext,
                        phoneNumber,
                        rule,
                        countryForMatching
                    )
                }

                Log.d(TAG, "Aktif kural sayısı: ${activeRules.size}")
                Log.d(TAG, "Engelleme kararı: $shouldBlock")

                respondToCall(
                    callDetails,
                    createResponse(shouldBlock)
                )

                Log.d(
                    TAG,
                    if (shouldBlock) {
                        "Arama reddedildi."
                    } else {
                        "Aramaya izin verildi."
                    }
                )

            } catch (e: Exception) {

                Log.e(
                    TAG,
                    "Arama filtreleme hatası. Aramaya izin veriliyor.",
                    e
                )

                respondToCall(
                    callDetails,
                    createResponse(false)
                )
            }
        }
    }

    private fun createResponse(
        shouldBlock: Boolean
    ): CallResponse {

        return CallResponse.Builder()
            .setDisallowCall(shouldBlock)
            .setRejectCall(shouldBlock)
            .setSilenceCall(false)
            .setSkipCallLog(false)
            .setSkipNotification(false)
            .build()
    }

    private fun maskPhoneNumber(number: String?): String {

        if (number.isNullOrBlank()) {
            return "Bilinmeyen numara"
        }

        val digits = number.filter { it.isDigit() }

        return if (digits.length > 4) {
            "******${digits.takeLast(4)}"
        } else {
            "****"
        }
    }

    override fun onDestroy() {
        serviceScope.cancel()
        super.onDestroy()
    }
}
