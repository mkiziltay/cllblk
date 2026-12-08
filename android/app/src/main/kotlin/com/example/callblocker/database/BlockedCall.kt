
package com.example.callblocker.database

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "blocked_calls")
data class BlockedCall(

    @PrimaryKey(autoGenerate = true)
    val id: Long = 0,

    val phoneNumber: String,

    val countryCode: String? = null,

    val matchedRuleId: Long? = null,

    val matchedRuleDescription: String = "",

    val callTimestamp: Long = System.currentTimeMillis()
)
