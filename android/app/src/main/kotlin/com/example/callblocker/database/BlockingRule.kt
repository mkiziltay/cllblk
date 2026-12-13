
package com.example.callblocker.database

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "blocking_rules")
data class BlockingRule(

    @PrimaryKey(autoGenerate = true)
    val id: Long = 0,

    val countryCode: String,

    val isoCode: String,

    val numberPattern: String,

    val description: String,

    val isActive: Boolean = true,

    val createdAt: Long = System.currentTimeMillis()
)
