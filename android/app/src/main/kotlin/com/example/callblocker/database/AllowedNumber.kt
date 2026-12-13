
package com.example.callblocker.database

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "allowed_numbers")
data class AllowedNumber(

    @PrimaryKey(autoGenerate = true)
    val id: Long = 0,

    val countryCode: String,

    val isoCode: String,

    val numberPattern: String,

    val description: String,

    val createdAt: Long = System.currentTimeMillis()
)
