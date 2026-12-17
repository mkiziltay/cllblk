
package com.example.callblocker

import android.Manifest
import android.app.role.RoleManager
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.ContactsContract
import android.telephony.SubscriptionManager
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.example.callblocker.database.AllowedNumber
import com.example.callblocker.database.AppDatabase
import com.example.callblocker.database.BackupJsonManager
import com.example.callblocker.database.BlockingRule
import com.example.callblocker.database.DatabaseBackupManager
import com.example.callblocker.validation.RuleValidator
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : FlutterActivity() {
    companion object {
        private const val REQUEST_CONTACTS_PERMISSION = 1001
        private const val REQUEST_PHONE_STATE_PERMISSION = 1002

        private const val CHANNEL = "com.example.callblocker/database"
        private const val REQUEST_CALL_SCREENING_ROLE = 2001

        private const val TAG = "CallBlockerRole"
        private const val SIM_TAG = "SIM_DIAGNOSTIC"
    }

    private val activityScope =
        CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)

    private var pendingRoleResult: MethodChannel.Result? = null
    private var pendingContactsResult: MethodChannel.Result? = null
    private var pendingPhoneStateResult: MethodChannel.Result? = null
    private val REQUEST_CREATE_BACKUP = 3001
    private val REQUEST_OPEN_BACKUP = 3002

    private var pendingBackupResult: MethodChannel.Result? = null
    private var pendingRestoreResult: MethodChannel.Result? = null

    private var pendingBackupIncludeBlockedCalls = false

    private val backupManager by lazy {
        DatabaseBackupManager(
            AppDatabase.getDatabase(applicationContext),
        )
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        Log.e(SIM_TAG, "MAIN ACTIVITY ONCREATE ÇALIŞTI")

        diagnoseSubscriptions()

        Log.e(SIM_TAG, "SUBSCRIPTION TEST TAMAMLANDI")
    }

    // SIM abonelik teşhisi
    private fun diagnoseSubscriptions() {
        Log.d(SIM_TAG, "========== ABONELİK TEŞHİS ==========")

        Log.d(
            SIM_TAG,
            "READ_PHONE_STATE: ${
                ContextCompat.checkSelfPermission(
                    this,
                    Manifest.permission.READ_PHONE_STATE,
                ) == PackageManager.PERMISSION_GRANTED
            }",
        )

        Log.d(
            SIM_TAG,
            "READ_CONTACTS: ${
                ContextCompat.checkSelfPermission(
                    this,
                    Manifest.permission.READ_CONTACTS,
                ) == PackageManager.PERMISSION_GRANTED
            }",
        )

        val subscriptionManager =
            getSystemService(SubscriptionManager::class.java)

        if (subscriptionManager == null) {
            Log.e(SIM_TAG, "SubscriptionManager bulunamadı")
            return
        }

        try {
            val subscriptions =
                subscriptionManager.activeSubscriptionInfoList

            Log.d(
                SIM_TAG,
                "Aktif SIM sayısı: ${subscriptions?.size ?: 0}",
            )

            subscriptions?.forEach { info ->
                Log.d(SIM_TAG, "Subscription ID: ${info.subscriptionId}")
                Log.d(SIM_TAG, "SIM yuvası: ${info.simSlotIndex}")
                Log.d(SIM_TAG, "Operatör: ${info.carrierName}")
                Log.d(SIM_TAG, "Ülke: ${info.countryIso}")
            }
        } catch (e: Exception) {
            Log.e(SIM_TAG, "Abonelik bilgisi okunamadı", e)
        }

        Log.d(SIM_TAG, "========== TEŞHİS TAMAMLANDI ==========")
    }

    // Kişiler izni kontrolü
    private fun hasContactsPermission(): Boolean =
        ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.READ_CONTACTS,
        ) == PackageManager.PERMISSION_GRANTED

    // Kişiler iznini isteme
    private fun requestContactsPermission(result: MethodChannel.Result) {
        if (hasContactsPermission()) {
            result.success(true)
            return
        }

        if (pendingContactsResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Kişiler izni isteği zaten devam ediyor.",
                null,
            )
            return
        }

        pendingContactsResult = result

        ActivityCompat.requestPermissions(
            this,
            arrayOf(Manifest.permission.READ_CONTACTS),
            REQUEST_CONTACTS_PERMISSION,
        )
    }

    // Kişiler izni sonucunu Flutter'a bildir
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(
            requestCode,
            permissions,
            grantResults,
        )

        when (requestCode) {
            REQUEST_CONTACTS_PERMISSION -> {
                val granted = hasContactsPermission()

                Log.d(TAG, "READ_CONTACTS: $granted")

                pendingContactsResult?.success(granted)
                pendingContactsResult = null

                diagnoseSubscriptions()
            }

            REQUEST_PHONE_STATE_PERMISSION -> {
                val granted = hasPhoneStatePermission()

                Log.d(TAG, "READ_PHONE_STATE: $granted")

                pendingPhoneStateResult?.success(granted)
                pendingPhoneStateResult = null

                diagnoseSubscriptions()
            }
        }
    }

    private fun hasPhoneStatePermission(): Boolean =
        ContextCompat.checkSelfPermission(
            this,
            android.Manifest.permission.READ_PHONE_STATE,
        ) == PackageManager.PERMISSION_GRANTED

    private fun requestPhoneStatePermission(result: MethodChannel.Result) {
        if (hasPhoneStatePermission()) {
            result.success(true)
            return
        }

        if (pendingPhoneStateResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Telefon izni isteği zaten devam ediyor.",
                null,
            )
            return
        }

        pendingPhoneStateResult = result

        ActivityCompat.requestPermissions(
            this,
            arrayOf(Manifest.permission.READ_PHONE_STATE),
            REQUEST_PHONE_STATE_PERMISSION,
        )
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val database =
            AppDatabase.getDatabase(applicationContext)

        val backupManager =
            DatabaseBackupManager(database)

        val dao =
            AppDatabase
                .getDatabase(applicationContext)
                .blockingRuleDao()

        val blockedCallDao =
            AppDatabase
                .getDatabase(applicationContext)
                .blockedCallDao()

        val allowedNumberDao =
            AppDatabase
                .getDatabase(applicationContext)
                .allowedNumberDao()

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL,
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "isCallScreeningRoleHeld" -> {
                    result.success(isCallScreeningRoleHeld())
                    return@setMethodCallHandler
                }

                "requestCallScreeningRole" -> {
                    requestCallScreeningRole(result)
                    return@setMethodCallHandler
                }

                "hasContactsPermission" -> {
                    result.success(hasContactsPermission())
                    return@setMethodCallHandler
                }

                "getContactNames" -> {
                    activityScope.launch {
                        try {
                            val numbers =
                                call.arguments as? List<*>
                                    ?: emptyList<Any>()

                            val contactNames =
                                withContext(Dispatchers.IO) {
                                    getContactNames(numbers)
                                }

                            result.success(contactNames)
                        } catch (e: Exception) {
                            result.error(
                                "CONTACT_LOOKUP_FAILED",
                                e.message ?: "Kişi isimleri alınamadı.",
                                null,
                            )
                        }
                    }

                    return@setMethodCallHandler
                }

                "requestContactsPermission" -> {
                    requestContactsPermission(result)
                    return@setMethodCallHandler
                }

                "hasPhoneStatePermission" -> {
                    result.success(hasPhoneStatePermission())
                    return@setMethodCallHandler
                }

                "requestPhoneStatePermission" -> {
                    requestPhoneStatePermission(result)
                    return@setMethodCallHandler
                }

                "createBackupDocument" -> {
                    val args = call.arguments as? Map<*, *>

                    val includeBlockedCalls =
                        args?.get("includeBlockedCalls") as? Boolean ?: false

                    requestBackupFile(result, includeBlockedCalls)
                    return@setMethodCallHandler
                }

                "openBackupDocument" -> {
                    requestRestoreFile(result)
                    return@setMethodCallHandler
                }
            }

            activityScope.launch {
                try {
                    val response =
                        withContext(Dispatchers.IO) {
                            when (call.method) {
                                "addRule" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val countryCode =
                                        args["countryCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke kodu gerekli")

                                    val isoCode =
                                        args["isoCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke ISO kodu gerekli")

                                    val numberPattern =
                                        args["numberPattern"] as? String
                                            ?: throw IllegalArgumentException("Numara şablonu gerekli")

                                    val description = args["description"] as? String ?: ""
                                    val isActive = args["isActive"] as? Boolean ?: true

                                    val validationError =
                                        RuleValidator.validate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                        )

                                    if (validationError != null) {
                                        throw IllegalArgumentException(validationError)
                                    }

                                    if (dao.findDuplicate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                        ) > 0
                                    ) {
                                        throw IllegalArgumentException(
                                            "This blocking rule is already registered.",
                                        )
                                    }

                                    dao.insert(
                                        BlockingRule(
                                            countryCode = countryCode,
                                            isoCode = isoCode,
                                            numberPattern = numberPattern,
                                            description = description,
                                            isActive = isActive,
                                        ),
                                    )
                                }

                                "getRules" -> {
                                    dao.getAllRules().first().map {
                                        it.toMap()
                                    }
                                }

                                "updateRule" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val id =
                                        (args["id"] as? Number)?.toLong()
                                            ?: throw IllegalArgumentException("ID gerekli")

                                    val countryCode =
                                        args["countryCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke kodu gerekli")

                                    val isoCode =
                                        args["isoCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke ISO kodu gerekli")

                                    val numberPattern =
                                        args["numberPattern"] as? String
                                            ?: throw IllegalArgumentException("Numara şablonu gerekli")

                                    val description = args["description"] as? String ?: ""
                                    val isActive = args["isActive"] as? Boolean ?: true

                                    val validationError =
                                        RuleValidator.validate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                        )

                                    if (validationError != null) {
                                        throw IllegalArgumentException(validationError)
                                    }

                                    if (dao.findDuplicate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                            id,
                                        ) > 0
                                    ) {
                                        throw IllegalArgumentException(
                                            "This blocking rule is already registered.",
                                        )
                                    }

                                    val oldRule =
                                        dao.getRuleById(id)
                                            ?: throw IllegalArgumentException("Kural bulunamadı.")

                                    dao.update(
                                        BlockingRule(
                                            id = id,
                                            countryCode = countryCode,
                                            isoCode = isoCode,
                                            numberPattern = numberPattern,
                                            description = description,
                                            isActive = isActive,
                                            createdAt = oldRule.createdAt,
                                        ),
                                    )

                                    true
                                }

                                "deleteRule" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val id =
                                        (args["id"] as? Number)?.toLong()
                                            ?: throw IllegalArgumentException("ID gerekli")

                                    dao.deleteById(id)
                                    true
                                }

                                "setRuleActive" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val id =
                                        (args["id"] as? Number)?.toLong()
                                            ?: throw IllegalArgumentException("ID gerekli")

                                    val isActive =
                                        args["isActive"] as? Boolean
                                            ?: throw IllegalArgumentException("Durum gerekli")

                                    dao.setRuleActive(id, isActive)
                                    true
                                }

                                "setRulesActive" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val ruleIds =
                                        (args["ruleIds"] as? List<*>)
                                            ?.map {
                                                (it as? Number)?.toLong()
                                                    ?: throw IllegalArgumentException("Geçersiz kural ID")
                                            }
                                            ?: throw IllegalArgumentException("Kural ID listesi gerekli")

                                    val isActive =
                                        args["isActive"] as? Boolean
                                            ?: throw IllegalArgumentException("Durum gerekli")

                                    if (ruleIds.isEmpty()) {
                                        throw IllegalArgumentException("En az bir kural seçilmelidir.")
                                    }

                                    dao.setRulesActive(ruleIds, isActive)
                                }

                                "deleteRules" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val ruleIds =
                                        (args["ruleIds"] as? List<*>)
                                            ?.map {
                                                (it as? Number)?.toLong()
                                                    ?: throw IllegalArgumentException("Geçersiz kural ID")
                                            }
                                            ?: throw IllegalArgumentException("Kural ID listesi gerekli")

                                    if (ruleIds.isEmpty()) {
                                        throw IllegalArgumentException("En az bir kural seçilmelidir.")
                                    }

                                    dao.deleteRules(ruleIds)
                                }

                                "addAllowedNumber" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val countryCode =
                                        args["countryCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke kodu gerekli")

                                    val isoCode =
                                        args["isoCode"] as? String
                                            ?: throw IllegalArgumentException("Ülke ISO kodu gerekli")

                                    val numberPattern =
                                        args["numberPattern"] as? String
                                            ?: throw IllegalArgumentException("Numara şablonu gerekli")

                                    val description = args["description"] as? String ?: ""

                                    val validationError =
                                        RuleValidator.validate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                        )

                                    if (validationError != null) {
                                        throw IllegalArgumentException(validationError)
                                    }

                                    if (
                                        allowedNumberDao.findDuplicate(
                                            countryCode,
                                            isoCode,
                                            numberPattern,
                                        ) > 0
                                    ) {
                                        throw IllegalArgumentException(
                                            "This allowed number is already registered.",
                                        )
                                    }

                                    allowedNumberDao.insert(
                                        AllowedNumber(
                                            countryCode = countryCode,
                                            isoCode = isoCode,
                                            numberPattern = numberPattern,
                                            description = description,
                                        ),
                                    )
                                }

                                "getAllowedNumbers" -> {
                                    allowedNumberDao
                                        .getAllAllowedNumbers()
                                        .first()
                                        .map { number ->
                                            mapOf(
                                                "id" to number.id,
                                                "countryCode" to number.countryCode,
                                                "isoCode" to number.isoCode,
                                                "numberPattern" to number.numberPattern,
                                                "description" to number.description,
                                                "createdAt" to number.createdAt,
                                            )
                                        }
                                }

                                "deleteAllowedNumber" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val id =
                                        (args["id"] as? Number)?.toLong()
                                            ?: throw IllegalArgumentException("Kayıt ID gerekli")

                                    allowedNumberDao.deleteById(id)
                                    true
                                }

                                "deleteAllAllowedNumbers" -> {
                                    allowedNumberDao.deleteAll()
                                    true
                                }

                                "getBlockedCalls" -> {
                                    blockedCallDao
                                        .getAllBlockedCalls()
                                        .first()
                                        .map { blockedCall ->
                                            mapOf(
                                                "id" to blockedCall.id,
                                                "phoneNumber" to blockedCall.phoneNumber,
                                                "countryCode" to blockedCall.countryCode,
                                                "matchedRuleId" to blockedCall.matchedRuleId,
                                                "matchedRuleDescription" to
                                                    blockedCall.matchedRuleDescription,
                                                "callTimestamp" to blockedCall.callTimestamp,
                                            )
                                        }
                                }

                                "deleteBlockedCall" -> {
                                    val args =
                                        call.arguments as? Map<*, *>
                                            ?: throw IllegalArgumentException("Geçersiz parametreler")

                                    val id =
                                        (args["id"] as? Number)?.toLong()
                                            ?: throw IllegalArgumentException("Kayıt ID gerekli")

                                    blockedCallDao.deleteById(id)
                                    true
                                }

                                "deleteAllBlockedCalls" -> {
                                    blockedCallDao.deleteAll()
                                    true
                                }

                                else -> {
                                    throw IllegalArgumentException(
                                        "Desteklenmeyen metot: ${call.method}",
                                    )
                                }
                            }
                        }

                    result.success(response)
                } catch (e: Exception) {
                    result.error(
                        "DATABASE_ERROR",
                        e.message ?: "İşlem başarısız.",
                        null,
                    )
                }
            }
        }
    }

    // Android arama filtreleme rolü kontrolü
    private fun isCallScreeningRoleHeld(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            return false
        }

        val roleManager =
            getSystemService(RoleManager::class.java)
                ?: return false

        return roleManager.isRoleHeld(RoleManager.ROLE_CALL_SCREENING)
    }

    // Android resmi arama filtreleme rol ekranını aç
    private fun requestCallScreeningRole(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            result.error(
                "UNSUPPORTED_ANDROID_VERSION",
                "Arama filtreleme rolü Android 10 ve üzeri sürümlerde desteklenir.",
                null,
            )
            return
        }

        if (pendingRoleResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Bir izin isteği zaten devam ediyor.",
                null,
            )
            return
        }

        val roleManager = getSystemService(RoleManager::class.java)

        if (roleManager == null) {
            result.error(
                "ROLE_MANAGER_UNAVAILABLE",
                "Android rol yöneticisine erişilemedi.",
                null,
            )
            return
        }

        if (roleManager.isRoleHeld(RoleManager.ROLE_CALL_SCREENING)) {
            result.success(true)
            return
        }

        try {
            val intent =
                roleManager.createRequestRoleIntent(
                    RoleManager.ROLE_CALL_SCREENING,
                )

            pendingRoleResult = result

            startActivityForResult(
                intent,
                REQUEST_CALL_SCREENING_ROLE,
            )
        } catch (e: Exception) {
            pendingRoleResult = null

            result.error(
                "ROLE_REQUEST_FAILED",
                e.message ?: "Rol isteği başlatılamadı.",
                null,
            )
        }
    }

    // Android rol ekranından dönüş
    @Deprecated("Deprecated in Android API")
    override fun onActivityResult(
        requestCode: Int,
        resultCode: Int,
        data: Intent?,
    ) {
        super.onActivityResult(requestCode, resultCode, data)

        when (requestCode) {
            REQUEST_CALL_SCREENING_ROLE -> {
                val granted = isCallScreeningRoleHeld()

                pendingRoleResult?.success(granted)
                pendingRoleResult = null

                Log.d(TAG, "Arama filtreleme rolü aktif: $granted")
            }

            REQUEST_CREATE_BACKUP -> {
                val uri =
                    if (resultCode == RESULT_OK) {
                        data?.data
                    } else {
                        null
                    }

                if (uri == null) {
                    pendingBackupResult?.success(false)
                    pendingBackupResult = null
                    return
                }

                val includeHistory = pendingBackupIncludeBlockedCalls

                activityScope.launch {
                    try {
                        withContext(Dispatchers.IO) {
                            val backupData =
                                backupManager.createSnapshot(includeHistory)

                            val json =
                                BackupJsonManager.toJson(backupData)

                            contentResolver.openOutputStream(uri, "wt")?.use {
                                it.write(json.toByteArray(Charsets.UTF_8))
                            } ?: throw IllegalStateException(
                                "Yedek dosyası oluşturulamadı.",
                            )
                        }

                        pendingBackupResult?.success(true)
                    } catch (e: Exception) {
                        pendingBackupResult?.error(
                            "BACKUP_FAILED",
                            e.message ?: "Yedekleme başarısız.",
                            null,
                        )
                    } finally {
                        pendingBackupResult = null
                    }
                }
            }

            REQUEST_OPEN_BACKUP -> {
                val uri =
                    if (resultCode == RESULT_OK) {
                        data?.data
                    } else {
                        null
                    }

                if (uri == null) {
                    pendingRestoreResult?.success(false)
                    pendingRestoreResult = null
                    return
                }

                activityScope.launch {
                    try {
                        withContext(Dispatchers.IO) {
                            val json =
                                contentResolver
                                    .openInputStream(uri)
                                    ?.bufferedReader(Charsets.UTF_8)
                                    ?.use { it.readText() }
                                    ?: throw IllegalStateException(
                                        "Yedek dosyası okunamadı.",
                                    )

                            // Önce JSON doğrulanır.
                            val backupData =
                                BackupJsonManager.fromJson(json)

                            // Ancak doğrulama başarılıysa veritabanı değiştirilir.
                            backupManager.restoreSnapshot(backupData)
                        }

                        pendingRestoreResult?.success(true)
                    } catch (e: Exception) {
                        pendingRestoreResult?.error(
                            "RESTORE_FAILED",
                            e.message ?: "Geri yükleme başarısız.",
                            null,
                        )
                    } finally {
                        pendingRestoreResult = null
                    }
                }
            }
        }
    }

    // Activity kapatılırken bekleyen işlemleri temizle
    override fun onDestroy() {
        pendingRoleResult?.error(
            "ACTIVITY_DESTROYED",
            "İzin isteği tamamlanmadan etkinlik kapatıldı.",
            null,
        )

        pendingContactsResult?.error(
            "ACTIVITY_DESTROYED",
            "Kişiler izni isteği tamamlanmadan etkinlik kapatıldı.",
            null,
        )

        pendingPhoneStateResult?.error(
            "ACTIVITY_DESTROYED",
            "Telefon izni isteği tamamlanmadan etkinlik kapatıldı.",
            null,
        )

        pendingBackupResult?.error(
            "ACTIVITY_DESTROYED",
            "Yedekleme işlemi tamamlanmadan etkinlik kapatıldı.",
            null,
        )

        pendingRestoreResult?.error(
            "ACTIVITY_DESTROYED",
            "Geri yükleme işlemi tamamlanmadan etkinlik kapatıldı.",
            null,
        )

        pendingBackupResult = null
        pendingRestoreResult = null

        pendingPhoneStateResult = null
        pendingRoleResult = null
        pendingContactsResult = null

        activityScope.cancel()

        super.onDestroy()
    }

    private fun requestBackupFile(
        result: MethodChannel.Result,
        includeBlockedCalls: Boolean,
    ) {
        if (pendingBackupResult != null || pendingRestoreResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Başka bir dosya işlemi devam ediyor.",
                null,
            )
            return
        }

        pendingBackupResult = result
        pendingBackupIncludeBlockedCalls = includeBlockedCalls

        try {
            val intent =
                Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                    addCategory(Intent.CATEGORY_OPENABLE)
                    type = "application/json"
                    putExtra(
                        Intent.EXTRA_TITLE,
                        "callblocker_backup.json",
                    )
                }

            startActivityForResult(intent, REQUEST_CREATE_BACKUP)
        } catch (e: Exception) {
            pendingBackupResult = null

            result.error(
                "BACKUP_FILE_ERROR",
                e.message ?: "Dosya oluşturma ekranı açılamadı.",
                null,
            )
        }
    }

    private fun requestRestoreFile(result: MethodChannel.Result) {
        if (pendingBackupResult != null || pendingRestoreResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Başka bir dosya işlemi devam ediyor.",
                null,
            )
            return
        }

        pendingRestoreResult = result

        try {
            val intent =
                Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                    addCategory(Intent.CATEGORY_OPENABLE)
                    type = "application/json"
                }

            startActivityForResult(intent, REQUEST_OPEN_BACKUP)
        } catch (e: Exception) {
            pendingRestoreResult = null

            result.error(
                "RESTORE_FILE_ERROR",
                e.message ?: "Dosya seçme ekranı açılamadı.",
                null,
            )
        }
    }

    private fun getContactNames(numbers: List<*>): Map<String, String> {
        if (!hasContactsPermission()) {
            return emptyMap()
        }

        val result = mutableMapOf<String, String>()

        val queriedNumbers = mutableSetOf<String>()

        numbers
            .filterIsInstance<String>()
            .filter { it.isNotBlank() }
            .distinct()
            .forEach { phoneNumber ->

                val normalized =
                    phoneNumber.filter {
                        it.isDigit() || it == '+'
                    }

                val candidates = linkedSetOf<String>()

                // Önce orijinal numarayı dene.
                candidates.add(phoneNumber)

                // Biçimlendirilmiş numarayı dene.
                if (normalized.isNotBlank()) {
                    candidates.add(normalized)
                }

                // Türkiye numaraları için alternatif biçimler.
                val digits = normalized.filter { it.isDigit() }

                when {
                    digits.startsWith("90") && digits.length == 12 -> {
                        candidates.add("+$digits")
                        candidates.add("0${digits.substring(2)}")
                        candidates.add(digits.substring(2))
                    }

                    digits.startsWith("0") && digits.length == 11 -> {
                        candidates.add("+90${digits.substring(1)}")
                        candidates.add("90${digits.substring(1)}")
                        candidates.add(digits.substring(1))
                    }

                    digits.length == 10 -> {
                        candidates.add("0$digits")
                        candidates.add("+90$digits")
                        candidates.add("90$digits")
                    }
                }

                for (candidate in candidates) {
                    val queryKey = candidate.filter { it.isDigit() }

                    if (queryKey.isBlank() || !queriedNumbers.add(queryKey)) {
                        continue
                    }

                    val uri =
                        Uri.withAppendedPath(
                            ContactsContract.PhoneLookup.CONTENT_FILTER_URI,
                            Uri.encode(candidate),
                        )

                    val name =
                        contentResolver
                            .query(
                                uri,
                                arrayOf(
                                    ContactsContract.PhoneLookup.DISPLAY_NAME,
                                ),
                                null,
                                null,
                                null,
                            )?.use { cursor ->

                                if (cursor.moveToFirst()) {
                                    cursor.getString(0)
                                } else {
                                    null
                                }
                            }

                    if (!name.isNullOrBlank()) {
                        result[phoneNumber] = name
                        break
                    }
                }
            }

        return result
    }

    // Room nesnesini Flutter'a aktarılabilir Map'e dönüştür

    private fun BlockingRule.toMap(): Map<String, Any> =
        mapOf(
            "id" to id,
            "countryCode" to countryCode,
            "isoCode" to isoCode,
            "numberPattern" to numberPattern,
            "description" to description,
            "isActive" to isActive,
            "createdAt" to createdAt,
        )
}
