package com.example.callblocker.service

import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import android.telecom.Call
import android.telecom.CallScreeningService
import android.telecom.TelecomManager
import android.telephony.PhoneStateListener
import android.telephony.SubscriptionInfo
import android.telephony.SubscriptionManager
import android.telephony.TelephonyCallback
import android.telephony.TelephonyManager
import android.util.Log
import com.example.callblocker.database.AppDatabase
import com.example.callblocker.database.BlockedCall
import com.example.callblocker.validation.CallCountryMatchingResolver
import com.example.callblocker.validation.CallSubscriptionResolver
import com.example.callblocker.validation.CallDecision
import com.example.callblocker.validation.CallDecisionResolver
import com.example.callblocker.validation.PhoneNumberMatcher
import com.example.callblocker.validation.SimCountryResolver
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withTimeoutOrNull
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executor

class CallScreeningServiceImpl : CallScreeningService() {
    override fun onCreate() {
        super.onCreate()

        if (
            checkSelfPermission(Manifest.permission.READ_PHONE_STATE) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            Log.w(TAG, "READ_PHONE_STATE izni yok.")
            return
        }

        val subscriptionManager =
            getSystemService(SubscriptionManager::class.java)

        val telephonyManager =
            getSystemService(TelephonyManager::class.java)

        val subscriptions =
            try {
                subscriptionManager?.activeSubscriptionInfoList.orEmpty()
            } catch (e: Exception) {
                Log.e(TAG, "SIM listesi okunamadı.", e)
                emptyList()
            }

        simCallStates.clear()
        simCallStateListeners.clear()
        simTelephonyCallbacks.clear()

        Log.d(TAG, "Aktif SIM sayısı: ${subscriptions.size}")

        subscriptions.forEach { info ->

            val subId = info.subscriptionId

            val perSimManager =
                try {
                    telephonyManager?.createForSubscriptionId(subId)
                } catch (e: Exception) {
                    Log.e(TAG, "SIM yöneticisi oluşturulamadı: $subId", e)
                    null
                } ?: return@forEach

            try {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    val callback =
                        object :
                            TelephonyCallback(),
                            TelephonyCallback.CallStateListener {
                            override fun onCallStateChanged(state: Int) {
                                simCallStates[subId] = state

                                Log.d(
                                    TAG,
                                    "SIM ÇAĞRI DURUMU: " +
                                        "Slot=${info.simSlotIndex}, " +
                                        "SubscriptionId=$subId, " +
                                        "State=$state",
                                )
                            }
                        }

                    perSimManager.registerTelephonyCallback(
                        telephonyExecutor,
                        callback,
                    )

                    simTelephonyCallbacks.add(
                        perSimManager to callback,
                    )
                } else {
                    @Suppress("DEPRECATION")
                    val listener =
                        object : PhoneStateListener() {
                            @Deprecated("Deprecated in Java")
                            override fun onCallStateChanged(
                                state: Int,
                                phoneNumber: String?,
                            ) {
                                simCallStates[subId] = state

                                Log.d(
                                    TAG,
                                    "SIM ÇAĞRI DURUMU: " +
                                        "Slot=${info.simSlotIndex}, " +
                                        "SubscriptionId=$subId, " +
                                        "State=$state",
                                )
                            }
                        }

                    @Suppress("DEPRECATION")
                    perSimManager.listen(
                        listener,
                        PhoneStateListener.LISTEN_CALL_STATE,
                    )

                    simCallStateListeners.add(
                        perSimManager to listener,
                    )
                }

                Log.d(
                    TAG,
                    "SIM dinleyicisi kaydedildi: " +
                        "Slot=${info.simSlotIndex}, ID=$subId",
                )
            } catch (e: SecurityException) {
                Log.e(TAG, "SIM dinleyicisi izin hatası: $subId", e)
            } catch (e: Exception) {
                Log.e(TAG, "SIM dinleyicisi kaydedilemedi: $subId", e)
            }
        }

        Log.d(
            TAG,
            "Yeni API dinleyici sayısı: ${simTelephonyCallbacks.size}",
        )

        Log.d(
            TAG,
            "Eski API dinleyici sayısı: ${simCallStateListeners.size}",
        )
    }

    companion object {
        private const val TAG = "CallBlockerScreening"
        private const val DATABASE_TIMEOUT = 3000L
    }

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)

    private val simCallStates = ConcurrentHashMap<Int, Int>()

    private val simCallStateListeners =
        mutableListOf<Pair<TelephonyManager, PhoneStateListener>>()

    private val simTelephonyCallbacks =
        mutableListOf<Pair<TelephonyManager, TelephonyCallback>>()

    private val telephonyExecutor: Executor =
        java.util.concurrent.Executor { command ->
            command.run()
        }

    override fun onScreenCall(callDetails: Call.Details) {
        val phoneNumber = callDetails.handle?.schemeSpecificPart

        val subscriptionManager = getSystemService(SubscriptionManager::class.java)

        val subscriptions =
            try {
                subscriptionManager?.activeSubscriptionInfoList.orEmpty()
            } catch (e: SecurityException) {
                Log.e(TAG, "Aktif SIM bilgileri okunamadı.", e)
                emptyList()
            }

        // Telefon hesapları ve SIM abonelikleri teşhisi
        logPhoneAccountDiagnostics(callDetails, subscriptions)

        val incomingSubscriptionId =
            subscriptionManager?.let {
                CallSubscriptionResolver.resolveSubscriptionId(callDetails, it)
            }

        // Her aktif SIM'in ülke bilgisini bir kez oku.
        val simCountries =
            subscriptions.mapNotNull { info ->
                val countryIso =
                    SimCountryResolver.getCountryIso(applicationContext, info.subscriptionId)

                Log.d(
                    TAG,
                    "SIM: Slot=${info.simSlotIndex}, " +
                        "ID=${info.subscriptionId}, " +
                        "ISO=${countryIso ?: "BULUNAMADI"}",
                )

                countryIso?.let { info.subscriptionId to it }
            }

        Log.d(TAG, "Gelen arama: ${maskPhoneNumber(phoneNumber)}")
        Log.d(TAG, "Çağrı SIM ID: ${incomingSubscriptionId ?: "BELİRLENEMEDİ"}")
        Log.d(TAG, "Aktif SIM ülkeleri: ${simCountries.map { it.second }.distinct()}")

        serviceScope.launch {
            try {
                // 1. Çağrının hangi SIM üzerinden geldiğini belirle.
                val ringingSubscription =
                    awaitRingingSubscription(subscriptions)

                val resolvedSubscriptionId =
                    ringingSubscription?.subscriptionId
                        ?: incomingSubscriptionId

                Log.d(
                    TAG,
                    "Çözümlenen çağrı SIM: ${
                        resolvedSubscriptionId ?: "BELİRLENEMEDİ"
                    }",
                )

                // 2. Numara eşleştirmesi için ülkeyi belirle.

                // Daha önce okunan SIM ülkelerini abonelik ID'siyle eşleştir.
                // Ülke bilgisi okunamayan SIM'ler null olarak korunur.
                val countryBySubscriptionId =
                    subscriptions.associate { info ->

                        info.subscriptionId to
                            simCountries
                                .firstOrNull { it.first == info.subscriptionId }
                                ?.second
                    }

                // Ülke seçimini bağımsız resolver sınıfına devret.
                val countryForMatching =
                    CallCountryMatchingResolver.resolveCountryForMatching(
                        resolvedSubscriptionId = resolvedSubscriptionId,
                        activeSubscriptionIds =
                            subscriptions.map {
                                it.subscriptionId
                            },
                        countryBySubscriptionId = countryBySubscriptionId,
                    )

                Log.d(
                    TAG,
                    "Eşleştirme için SIM ülkesi: ${
                        countryForMatching ?: "GÜVENİLİR DEĞİL"
                    }",
                )

                // Gelen aramanın hangi SIM üzerinden yapıldığını logla.
                val selectedSubscription =
                    resolvedSubscriptionId?.let { id ->
                        subscriptions.firstOrNull {
                            it.subscriptionId == id
                        }
                    }

                Log.d(
                    TAG,
                    "GELEN ARAMA SIM: " +
                        "Slot=${selectedSubscription?.simSlotIndex ?: "BELİRLENEMEDİ"}, " +
                        "SubscriptionId=${resolvedSubscriptionId ?: "BELİRLENEMEDİ"}, " +
                        "CountryISO=${countryForMatching ?: "BİLİNMİYOR"}",
                )

                // 3. Önce izin verilen numaraları kontrol et.
                val allowedNumberDao =
                    AppDatabase
                        .getDatabase(applicationContext)
                        .allowedNumberDao()

                val allowedNumbers =
                    withTimeoutOrNull(DATABASE_TIMEOUT) {
                        allowedNumberDao.getAllAllowedNumbersOnce()
                    }

                if (allowedNumbers == null) {
    Log.e(
        TAG,
        "İzin verilen numaralar okunamadı. Aramaya izin veriliyor."
    )

    respondToCall(
        callDetails,
        createResponse(false)
    )

    return@launch
} else {
                    Log.d(
                        TAG,
                        "İzin verilen numara sayısı: ${allowedNumbers.size}",
                    )

                    val matchedAllowedNumber =
                        allowedNumbers.firstOrNull { allowed ->

                            PhoneNumberMatcher.matches(
                                applicationContext,
                                phoneNumber,
                                allowed,
                                countryForMatching,
                            )
                        }

                    if (matchedAllowedNumber != null) {
                        Log.d(
                            TAG,
                            "Numara izin verilenler listesinde bulundu: " +
                                matchedAllowedNumber.description,
                        )

                        Log.d(TAG, "Engelleme uygulanmayacak.")

                        respondToCall(
                            callDetails,
                            createResponse(false),
                        )

                        return@launch
                    }
                }

                Log.d(TAG, "İzin verilen numara eşleşmesi bulunamadı.")

                // 4. Aktif kuralları veritabanından oku.
                val dao =
                    AppDatabase
                        .getDatabase(applicationContext)
                        .blockingRuleDao()

                val activeRules =
                    withTimeoutOrNull(DATABASE_TIMEOUT) {
                        dao.getActiveRules()
                    }

                if (activeRules == null) {
                    Log.e(TAG, "Veritabanı zaman aşımına uğradı.")

                    respondToCall(
                        callDetails,
                        createResponse(false),
                    )

                    return@launch
                }

                // 5. Gelen numarayla eşleşen kuralı bul.
                val matchedRule =
                    activeRules.firstOrNull { rule ->

                        PhoneNumberMatcher.matches(
                            applicationContext,
                            phoneNumber,
                            rule,
                            countryForMatching,
                        )
                    }

                val shouldBlock = matchedRule != null

                // 6. Engellenen aramayı veritabanına kaydet.
                if (matchedRule != null && !phoneNumber.isNullOrBlank()) {
                    try {
                        val savedId =
                            withTimeoutOrNull(1000L) {
                                AppDatabase
                                    .getDatabase(applicationContext)
                                    .blockedCallDao()
                                    .insert(
                                        BlockedCall(
                                            phoneNumber = phoneNumber,
                                            countryCode = matchedRule.countryCode,
                                            matchedRuleId = matchedRule.id,
                                            matchedRuleDescription = matchedRule.description,
                                        ),
                                    )
                            }

                        if (savedId != null) {
                            Log.d(
                                TAG,
                                "Engellenen arama veritabanına kaydedildi. ID=$savedId",
                            )
                        } else {
                            Log.w(
                                TAG,
                                "Engellenen arama kaydı zaman aşımına uğradı.",
                            )
                        }
                    } catch (e: Exception) {
                        Log.e(
                            TAG,
                            "Engellenen arama veritabanına kaydedilemedi.",
                            e,
                        )
                    }
                }

                Log.d(TAG, "Aktif kural sayısı: ${activeRules.size}")

                Log.d(TAG, "Engelleme kararı: $shouldBlock")

                // 7. Arama kararını Android'e bildir.
                respondToCall(
                    callDetails,
                    createResponse(shouldBlock),
                )

                Log.d(
                    TAG,
                    if (shouldBlock) {
                        "Arama reddedildi."
                    } else {
                        "Aramaya izin verildi."
                    },
                )
            } catch (e: Exception) {
                Log.e(
                    TAG,
                    "Arama filtreleme hatası. Aramaya izin veriliyor.",
                    e,
                )

                respondToCall(
                    callDetails,
                    createResponse(false),
                )
            }
        }
    }

    private fun logPhoneAccountDiagnostics(
        callDetails: Call.Details,
        subscriptions: List<SubscriptionInfo>,
    ) {
        Log.d(TAG, "========== PHONE ACCOUNT TEŞHİSİ ==========")

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            Log.d(TAG, "getSubscriptionId(handle) API 30 gerektiriyor.")
            return
        }

        val telecomManager = getSystemService(TelecomManager::class.java)

        val telephonyManager = getSystemService(TelephonyManager::class.java)

        val incomingHandle = callDetails.accountHandle

        Log.d(
            TAG,
            "Gelen çağrının AccountHandle: " + if (incomingHandle == null) "NULL" else "MEVCUT",
        )

        fun inspectHandle(
            source: String,
            handle: android.telecom.PhoneAccountHandle,
        ) {
            val accountId = handle.id.orEmpty()

            // Hassas hesap kimliğini tamamen loglamıyoruz.
            val maskedId =
                if (accountId.length > 4) {
                    "****${accountId.takeLast(4)}"
                } else {
                    "****"
                }

            val subscriptionId =
                try {
                    telephonyManager.getSubscriptionId(handle)
                } catch (e: SecurityException) {
                    Log.e(TAG, "Subscription ID için izin hatası.", e)
                    SubscriptionManager.INVALID_SUBSCRIPTION_ID
                } catch (e: Exception) {
                    Log.e(TAG, "Subscription ID okunamadı.", e)
                    SubscriptionManager.INVALID_SUBSCRIPTION_ID
                }

            val subscription = subscriptions.firstOrNull { it.subscriptionId == subscriptionId }

            Log.d(
                TAG,
                "$source: ID=$maskedId, " +
                    "Component=${handle.componentName.flattenToShortString()}, " +
                    "SubscriptionId=$subscriptionId, " +
                    "Slot=${subscription?.simSlotIndex ?: "BULUNAMADI"}, " +
                    "CountryISO=${subscription?.countryIso ?: "BULUNAMADI"}",
            )
        }

        if (incomingHandle != null) {
            inspectHandle("GELEN ÇAĞRI HESABI", incomingHandle)
        }

        try {
            val accounts = telecomManager?.callCapablePhoneAccounts.orEmpty()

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

    private fun createResponse(shouldBlock: Boolean): CallResponse =
        CallResponse
            .Builder()
            .setDisallowCall(shouldBlock)
            .setRejectCall(shouldBlock)
            .setSilenceCall(false)
            .setSkipCallLog(false)
            .setSkipNotification(false)
            .build()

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
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            simTelephonyCallbacks.forEach { (manager, callback) ->
                try {
                    manager.unregisterTelephonyCallback(callback)
                } catch (e: Exception) {
                    Log.e(TAG, "TelephonyCallback kaldırılamadı.", e)
                }
            }

            simTelephonyCallbacks.clear()
        }

        simCallStateListeners.forEach { (manager, listener) ->
            try {
                @Suppress("DEPRECATION")
                manager.listen(
                    listener,
                    PhoneStateListener.LISTEN_NONE,
                )
            } catch (e: Exception) {
                Log.e(TAG, "PhoneStateListener kaldırılamadı.", e)
            }
        }

        simCallStateListeners.clear()
        simCallStates.clear()

        serviceScope.cancel()

        super.onDestroy()
    }

    private suspend fun awaitRingingSubscription(subscriptions: List<SubscriptionInfo>): SubscriptionInfo? {
        return withTimeoutOrNull(600L) {
            while (true) {
                val ringingSims =
                    subscriptions.filter {
                        simCallStates[it.subscriptionId] == TelephonyManager.CALL_STATE_RINGING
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
