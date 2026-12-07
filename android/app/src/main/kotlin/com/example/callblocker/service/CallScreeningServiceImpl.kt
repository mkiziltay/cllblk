
package com.example.callblocker.service

import android.Manifest
import android.content.pm.PackageManager
import android.telephony.PhoneStateListener
import java.util.concurrent.ConcurrentHashMap
import android.telephony.SubscriptionInfo
import kotlinx.coroutines.delay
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

    override fun onCreate() {
    super.onCreate()

    if (checkSelfPermission(Manifest.permission.READ_PHONE_STATE)
        != PackageManager.PERMISSION_GRANTED
    ) {
        Log.w(TAG, "READ_PHONE_STATE izni yok.")
        return
    }

    val subscriptionManager =
        getSystemService(SubscriptionManager::class.java)

    val telephonyManager =
        getSystemService(TelephonyManager::class.java)

    val subscriptions = try {
        subscriptionManager?.activeSubscriptionInfoList.orEmpty()
    } catch (e: Exception) {
        Log.e(TAG, "SIM listesi okunamadı.", e)
        emptyList()
    }

    Log.d(TAG, "========== SIM ÇAĞRI DURUMLARI ==========")

subscriptions.forEach { info ->

    val state = simCallStates[info.subscriptionId]

    val stateName = when (state) {
        TelephonyManager.CALL_STATE_IDLE -> "IDLE"
        TelephonyManager.CALL_STATE_RINGING -> "RINGING"
        TelephonyManager.CALL_STATE_OFFHOOK -> "OFFHOOK"
        else -> "BİLGİ BEKLENİYOR"
    }

    Log.d(
        TAG,
        "Slot=${info.simSlotIndex}, " +
            "SubscriptionId=${info.subscriptionId}, " +
            "State=$stateName"
    )
}

val ringingSims = subscriptions.filter {
    simCallStates[it.subscriptionId] ==
        TelephonyManager.CALL_STATE_RINGING
}

Log.d(
    TAG,
    "RINGING SIM sayısı: ${ringingSims.size}"
)

if (ringingSims.size == 1) {
    val sim = ringingSims.first()

    Log.d(
        TAG,
        "TEK RINGING SIM ADAYI: " +
            "Slot=${sim.simSlotIndex}, " +
            "SubscriptionId=${sim.subscriptionId}, " +
            "CountryISO=${sim.countryIso}"
    )
}

Log.d(TAG, "========== SIM ÇAĞRI DURUMLARI SON ==========")

    Log.d(TAG, "SIM çağrı dinleyicileri başlatılıyor.")

    subscriptions.forEach { info ->

        val subId = info.subscriptionId

        val perSimManager =
            telephonyManager?.createForSubscriptionId(subId)
                ?: return@forEach

        val listener = object : PhoneStateListener() {

            override fun onCallStateChanged(
                state: Int,
                phoneNumber: String?
            ) {
                simCallStates[subId] = state

                val stateName = when (state) {
                    TelephonyManager.CALL_STATE_IDLE -> "IDLE"
                    TelephonyManager.CALL_STATE_RINGING -> "RINGING"
                    TelephonyManager.CALL_STATE_OFFHOOK -> "OFFHOOK"
                    else -> "UNKNOWN"
                }

                Log.d(
                    TAG,
                    "SIM ÇAĞRI DURUMU: " +
                        "Slot=${info.simSlotIndex}, " +
                        "SubscriptionId=$subId, " +
                        "State=$stateName"
                )
            }
        }

        try {
            perSimManager.listen(
                listener,
                PhoneStateListener.LISTEN_CALL_STATE
            )

            simCallStateListeners.add(
                perSimManager to listener
            )

        } catch (e: SecurityException) {
            Log.e(TAG, "SIM çağrı dinleyicisi başlatılamadı.", e)
        }
    }
}

    companion object {
        private const val TAG = "CallBlockerScreening"
        private const val DATABASE_TIMEOUT = 3000L
    }

    private val serviceScope =
        CoroutineScope(SupervisorJob() + Dispatchers.IO)

    private val simCallStates = ConcurrentHashMap<Int, Int>()

private val simCallStateListeners =
    mutableListOf<Pair<TelephonyManager, PhoneStateListener>>()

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

                // Çağrı SIM'i biliniyorsa yalnızca o SIM'i kullan.
                // Bilinmiyorsa bütün aktif SIM'lerin ülkeleri aynı olmalı.
                // Çağrının hangi SIM üzerinden geldiğini belirle.
val ringingSubscription =
    awaitRingingSubscription(subscriptions)

val resolvedSubscriptionId =
    incomingSubscriptionId ?: ringingSubscription?.subscriptionId

Log.d(
    TAG,
    "Çözümlenen çağrı SIM: ${resolvedSubscriptionId ?: "BELİRLENEMEDİ"}"
)

// Numara eşleştirmesi için kullanılacak ülkeyi belirle.
val countryForMatching: String? =
    if (resolvedSubscriptionId != null) {

        // Çağrı SIM'i belirlendiyse yalnızca o SIM'i kullan.
        subscriptions
            .firstOrNull {
                it.subscriptionId == resolvedSubscriptionId
            }
            ?.let { info ->
                SimCountryResolver.getCountryIso(
                    this,
                    info.subscriptionId
                )
            }

    } else {

        // Çağrı SIM'i belirlenemediyse ortak ülke kontrolü yap.
        val countries = subscriptions.map { info ->
            SimCountryResolver.getCountryIso(
                this,
                info.subscriptionId
            )
        }

        if (countries.any { it.isNullOrBlank() }) {
            null
        } else {
            CallSubscriptionResolver.resolveCommonCountry(countries)
        }
    }

Log.d(
    TAG,
    "Eşleştirme için SIM ülkesi: ${countryForMatching ?: "BELİRLENEMEDİ"}"
)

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

    simCallStateListeners.forEach { (manager, listener) ->
        manager.listen(
            listener,
            PhoneStateListener.LISTEN_NONE
        )
    }

    simCallStateListeners.clear()
    simCallStates.clear()

    serviceScope.cancel()

    super.onDestroy()
}

private suspend fun awaitRingingSubscription(
    subscriptions: List<SubscriptionInfo>
): SubscriptionInfo? {

    return withTimeoutOrNull(600L) {

        while (true) {

            val ringingSims = subscriptions.filter {
                simCallStates[it.subscriptionId] ==
                    TelephonyManager.CALL_STATE_RINGING
            }

            if (ringingSims.size == 1) {
                return@withTimeoutOrNull ringingSims.first()
            }

            if (ringingSims.size > 1) {
                Log.w(TAG, "Birden fazla SIM RINGING. SIM belirlenemedi.")
                return@withTimeoutOrNull null
            }

            delay(50)
        }

        null
    }
}
}
