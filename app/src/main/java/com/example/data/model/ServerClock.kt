package com.example.data.model

/**
 * How far back "now" is placed on entries logged automatically. Phone and server clocks can differ slightly even
 * with NTP, and Baby Buddy rejects any timestamp later than the server's current time.
 */
const val SERVER_TIME_MARGIN_MS = 60_000L

/** The current time moved back by [SERVER_TIME_MARGIN_MS] for an entry logged "now". */
fun serverSafeCurrentTimeMillis(): Long = System.currentTimeMillis() - SERVER_TIME_MARGIN_MS
