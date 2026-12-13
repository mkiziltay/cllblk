
package com.example.callblocker.database

sealed class AllowedNumberResult {
    data class Success(
        val id: Long,
    ) : AllowedNumberResult()

    data object Duplicate : AllowedNumberResult()

    data object NotFound : AllowedNumberResult()

    data class Error(
        val message: String,
    ) : AllowedNumberResult()
}

class AllowedNumberRepository(
    private val dao: AllowedNumberDao,
) {
    suspend fun add(number: AllowedNumber): AllowedNumberResult {
        return try {
            val duplicateCount =
                dao.findDuplicate(
                    countryCode = number.countryCode,
                    isoCode = number.isoCode,
                    numberPattern = number.numberPattern,
                )

            if (duplicateCount > 0) {
                return AllowedNumberResult.Duplicate
            }

            val id = dao.insert(number)

            AllowedNumberResult.Success(id)
        } catch (e: Exception) {
            AllowedNumberResult.Error(
                e.message ?: "Numara kaydedilemedi.",
            )
        }
    }

    suspend fun update(number: AllowedNumber): AllowedNumberResult {
        return try {
            val duplicateCount =
                dao.findDuplicate(
                    countryCode = number.countryCode,
                    isoCode = number.isoCode,
                    numberPattern = number.numberPattern,
                    excludeId = number.id,
                )

            if (duplicateCount > 0) {
                return AllowedNumberResult.Duplicate
            }

            val existing = dao.getAllowedNumberById(number.id)

            if (existing == null) {
                return AllowedNumberResult.NotFound
            }

            dao.insert(number)

            AllowedNumberResult.Success(number.id)
        } catch (e: Exception) {
            AllowedNumberResult.Error(
                e.message ?: "Numara güncellenemedi.",
            )
        }
    }
}
