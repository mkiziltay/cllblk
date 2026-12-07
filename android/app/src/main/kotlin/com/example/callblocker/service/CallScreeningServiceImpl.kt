
package com.example.callblocker.service

import android.os.Build
import android.telecom.TelecomManager
import android.telephony.TelephonyManager
import android.telephony.SubscriptionInfo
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

        // Telefon hesapları ve SIM abonelikleri teşhisi
logPhoneAccountDiagnostics(callDetails, subscriptions)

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

    private fun logPhoneAccountDiagnostics(
    callDetails: Call.Details,
    subscriptions: List<SubscriptionInfo>
) {
    Log.d(TAG, "========== PHONE ACCOUNT TEŞHİSİ ==========")

    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
        Log.d(TAG, "getSubscriptionId(handle) API 30 gerektiriyor.")
        return
    }

    val telecomManager =
        getSystemService(TelecomManager::class.java)

    val telephonyManager =
        getSystemService(TelephonyManager::class.java)

    val incomingHandle = callDetails.accountHandle

    Log.d(
        TAG,
        "Gelen çağrının AccountHandle: " +
            if (incomingHandle == null) "NULL" else "MEVCUT"
    )

    fun inspectHandle(
        source: String,
        handle: android.telecom.PhoneAccountHandle
    ) {
        val accountId = handle.id.orEmpty()

        // Hassas hesap kimliğini tamamen loglamıyoruz.
        val maskedId = if (accountId.length > 4) {
            "****${accountId.takeLast(4)}"
        } else {
            "****"
        }

        val subscriptionId = try {
            telephonyManager.getSubscriptionId(handle)
        } catch (e: SecurityException) {
            Log.e(TAG, "Subscription ID için izin hatası.", e)
            SubscriptionManager.INVALID_SUBSCRIPTION_ID
        } catch (e: Exception) {
            Log.e(TAG, "Subscription ID okunamadı.", e)
            SubscriptionManager.INVALID_SUBSCRIPTION_ID
        }

        val subscription = subscriptions.firstOrNull {
            it.subscriptionId == subscriptionId
        }

        Log.d(
            TAG,
            "$source: ID=$maskedId, " +
                "Component=${handle.componentName.flattenToShortString()}, " +
                "SubscriptionId=$subscriptionId, " +
                "Slot=${subscription?.simSlotIndex ?: "BULUNAMADI"}, " +
                "CountryISO=${subscription?.countryIso ?: "BULUNAMADI"}"
        )
    }

    if (incomingHandle != null) {
        inspectHandle("GELEN ÇAĞRI HESABI", incomingHandle)
    }

    try {
        val accounts =
            telecomManager?.callCapablePhoneAccounts.orEmpty()

        Log.d(TAG, "Kayıtlı arama hesabı sayısı: ${accounts.size}")

        accounts.forEach { handle ->
            inspectHandle("KAYITLI HESAP", handle)

            if (incomingHandle != null && handle == incomingHandle) {
                Log.d(TAG, "Gelen çağrı hesabı kayıtlı hesapla eşleşti.")
            }
        }

    } catch (e: SecurityException) {
        Log.e(TAG, "Telefon hesapları okunamadı: izin hatası.", e)
    } catch (e: Exception) {
        Log.e(TAG, "Telefon hesapları okunurken hata oluştu.", e)
    }

    Log.d(TAG, "========== PHONE ACCOUNT TEŞHİSİ SON ==========")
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
