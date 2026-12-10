
package com.example.callblocker.database

import android.content.Context
import android.net.Uri
import java.io.ByteArrayOutputStream
import java.io.IOException
import java.nio.charset.StandardCharsets

/**
 * Android dosya sistemi üzerinden yedek dosyalarını okur ve yazar.
 *
 * Dosya erişimi Storage Access Framework tarafından seçilen
 * URI üzerinden gerçekleştirilir.
 */
object BackupFileManager {
    private const val MAX_BACKUP_SIZE = 20L * 1024L * 1024L

    /**
     * JSON yedeğini seçilen konuma kaydeder.
     */
    fun writeBackup(
        context: Context,
        uri: Uri,
        json: String,
    ) {
        val bytes = json.toByteArray(StandardCharsets.UTF_8)

        require(bytes.isNotEmpty()) {
            "Yedek verisi boş."
        }

        require(bytes.size.toLong() <= MAX_BACKUP_SIZE) {
            "Yedek dosyası 20 MB sınırını aşıyor."
        }

        val outputStream =
            context.contentResolver.openOutputStream(uri, "wt")
                ?: throw IOException("Yedek dosyası oluşturulamadı.")

        outputStream.use { stream ->
            stream.write(bytes)
            stream.flush()
        }
    }

    /**
     * Seçilen yedek dosyasını okur.
     *
     * Maksimum dosya boyutu 20 MB olarak sınırlandırılmıştır.
     */
    fun readBackup(
        context: Context,
        uri: Uri,
    ): String {
        val inputStream =
            context.contentResolver.openInputStream(uri)
                ?: throw IOException("Yedek dosyası okunamadı.")

        val output = ByteArrayOutputStream()

        inputStream.use { stream ->

            val buffer = ByteArray(8192)

            var totalBytes = 0L

            while (true) {
                val count = stream.read(buffer)

                if (count == -1) {
                    break
                }

                totalBytes += count

                if (totalBytes > MAX_BACKUP_SIZE) {
                    throw IOException(
                        "Yedek dosyası 20 MB sınırını aşıyor.",
                    )
                }

                output.write(buffer, 0, count)
            }
        }

        if (output.size() == 0) {
            throw IOException("Seçilen yedek dosyası boş.")
        }

        return output.toByteArray().toString(StandardCharsets.UTF_8)
    }
}
