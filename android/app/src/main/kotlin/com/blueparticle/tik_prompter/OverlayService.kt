package com.blueparticle.tik_prompter

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.view.*
import android.view.WindowManager.LayoutParams
import android.widget.*
import androidx.core.app.NotificationCompat
import kotlin.math.max
import kotlin.math.min

/**
 * Foreground service that displays a TYPE_APPLICATION_OVERLAY window
 * containing a scrolling teleprompter — draggable and resizable by the user.
 */
class OverlayService : Service() {

    companion object {
        const val CHANNEL_ID = "tik_prompter_overlay"
        const val NOTIF_ID = 1001
    }

    private lateinit var windowManager: WindowManager
    private lateinit var overlayView: View
    private lateinit var params: LayoutParams

    // Overlay state
    private var scriptText: String = ""
    private var textSizeSp: Float = 28f
    private var scrollSpeedPxPerSec: Float = 80f
    private var isScrolling: Boolean = false

    // Scroll ticker
    private val handler = Handler(Looper.getMainLooper())
    private var lastTickMs: Long = 0L
    private val scrollRunnable = object : Runnable {
        override fun run() {
            if (!isScrolling) return
            val now = System.currentTimeMillis()
            val dt = (now - lastTickMs) / 1000f
            lastTickMs = now
            scrollView?.let {
                val delta = (scrollSpeedPxPerSec * dt).toInt()
                it.scrollBy(0, delta)
            }
            handler.postDelayed(this, 16L) // ~60fps
        }
    }

    private var scrollView: ScrollView? = null

    // Drag tracking
    private var initialX = 0
    private var initialY = 0
    private var initialTouchX = 0f
    private var initialTouchY = 0f

    // Resize tracking
    private var isResizing = false
    private var initialW = 0
    private var initialH = 0
    private var resizeTouchX = 0f
    private var resizeTouchY = 0f

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        windowManager = getSystemService(WINDOW_SERVICE) as WindowManager
        createNotificationChannel()
        startForeground(NOTIF_ID, buildNotification())
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        scriptText = intent?.getStringExtra("scriptText") ?: ""
        textSizeSp = intent?.getFloatExtra("textSize", 28f) ?: 28f
        scrollSpeedPxPerSec = intent?.getFloatExtra("scrollSpeed", 80f) ?: 80f

        if (::overlayView.isInitialized) {
            windowManager.removeView(overlayView)
        }
        buildOverlayView()
        return START_STICKY
    }

    override fun onDestroy() {
        handler.removeCallbacks(scrollRunnable)
        if (::overlayView.isInitialized) {
            runCatching { windowManager.removeView(overlayView) }
        }
        super.onDestroy()
    }

    // ── Build the overlay window ──────────────────────────────────────────

    private fun buildOverlayView() {
        val displayMetrics = resources.displayMetrics
        val screenW = displayMetrics.widthPixels
        val screenH = displayMetrics.heightPixels

        val initW = (screenW * 0.75).toInt()
        val initH = (screenH * 0.35).toInt()

        val overlayType = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
            LayoutParams.TYPE_APPLICATION_OVERLAY
        else
            @Suppress("DEPRECATION")
            LayoutParams.TYPE_PHONE

        params = LayoutParams(
            initW, initH,
            overlayType,
            LayoutParams.FLAG_NOT_FOCUSABLE or
                    LayoutParams.FLAG_LAYOUT_NO_LIMITS or
                    LayoutParams.FLAG_WATCH_OUTSIDE_TOUCH,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = (screenW - initW) / 2
            y = (screenH - initH) / 4
        }

        // ── Root container ────────────────────────────────────────────
        val root = FrameLayout(this)
        root.setBackgroundColor(Color.argb(180, 0, 0, 0))
        root.background = createRoundedBackground(Color.argb(180, 0, 0, 0))

        // ── ScrollView for script text ────────────────────────────────
        val sv = ScrollView(this).apply {
            isVerticalScrollBarEnabled = false
            overScrollMode = View.OVER_SCROLL_NEVER
        }
        val tv = TextView(this).apply {
            text = scriptText
            setTextColor(Color.WHITE)
            textSize = textSizeSp
            setTypeface(null, android.graphics.Typeface.BOLD)
            setPadding(dpToPx(16), dpToPx(12), dpToPx(16), dpToPx(12))
            setLineSpacing(0f, 1.4f)
        }
        sv.addView(tv, ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT
        ))
        scrollView = sv

        val svParams = FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT,
            FrameLayout.LayoutParams.MATCH_PARENT
        ).apply { setMargins(0, 0, 0, dpToPx(48)) }
        root.addView(sv, svParams)

        // ── Controls bar (bottom) ─────────────────────────────────────
        val controlBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            setBackgroundColor(Color.argb(220, 20, 20, 40))
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dpToPx(8), 0, dpToPx(8), 0)
        }

        // Play/Pause button
        val playBtn = Button(this).apply {
            text = "▶"
            setTextColor(Color.WHITE)
            setBackgroundColor(Color.TRANSPARENT)
            textSize = 16f
            minWidth = dpToPx(40)
            setPadding(dpToPx(8), 0, dpToPx(8), 0)
            setOnClickListener {
                isScrolling = !isScrolling
                text = if (isScrolling) "⏸" else "▶"
                if (isScrolling) {
                    lastTickMs = System.currentTimeMillis()
                    handler.post(scrollRunnable)
                } else {
                    handler.removeCallbacks(scrollRunnable)
                }
            }
        }
        controlBar.addView(playBtn)

        // Speed label
        val speedLabel = TextView(this).apply {
            text = "${scrollSpeedPxPerSec.toInt()} px/s"
            setTextColor(Color.argb(180, 200, 200, 220))
            textSize = 10f
            setPadding(dpToPx(4), 0, 0, 0)
        }
        controlBar.addView(speedLabel, LinearLayout.LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f))

        // Slower button
        val slowerBtn = Button(this).apply {
            text = "−"
            setTextColor(Color.WHITE)
            setBackgroundColor(Color.TRANSPARENT)
            textSize = 16f
            minWidth = dpToPx(36)
            setOnClickListener {
                scrollSpeedPxPerSec = max(20f, scrollSpeedPxPerSec - 20f)
                speedLabel.text = "${scrollSpeedPxPerSec.toInt()} px/s"
            }
        }
        controlBar.addView(slowerBtn)

        // Faster button
        val fasterBtn = Button(this).apply {
            text = "+"
            setTextColor(Color.WHITE)
            setBackgroundColor(Color.TRANSPARENT)
            textSize = 16f
            minWidth = dpToPx(36)
            setOnClickListener {
                scrollSpeedPxPerSec = min(400f, scrollSpeedPxPerSec + 20f)
                speedLabel.text = "${scrollSpeedPxPerSec.toInt()} px/s"
            }
        }
        controlBar.addView(fasterBtn)

        // Close button
        val closeBtn = Button(this).apply {
            text = "✕"
            setTextColor(Color.argb(220, 255, 107, 107))
            setBackgroundColor(Color.TRANSPARENT)
            textSize = 14f
            minWidth = dpToPx(36)
            setOnClickListener { stopSelf() }
        }
        controlBar.addView(closeBtn)

        val barParams = FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT,
            dpToPx(48),
            Gravity.BOTTOM
        )
        root.addView(controlBar, barParams)

        // ── Resize handle (bottom-right corner) ───────────────────────
        val resizeHandle = View(this).apply {
            setBackgroundColor(Color.argb(80, 255, 255, 255))
        }
        val rhSize = dpToPx(20)
        val rhParams = FrameLayout.LayoutParams(rhSize, rhSize, Gravity.BOTTOM or Gravity.END)
        root.addView(resizeHandle, rhParams)

        // ── Drag gesture (on the scrollview area) ─────────────────────
        sv.setOnTouchListener { _, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    initialX = params.x
                    initialY = params.y
                    initialTouchX = event.rawX
                    initialTouchY = event.rawY
                    false
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = (event.rawX - initialTouchX).toInt()
                    val dy = (event.rawY - initialTouchY).toInt()
                    if (kotlin.math.abs(dx) > 10 || kotlin.math.abs(dy) > 10) {
                        params.x = initialX + dx
                        params.y = initialY + dy
                        windowManager.updateViewLayout(overlayView, params)
                        true
                    } else false
                }
                else -> false
            }
        }

        // ── Resize gesture ────────────────────────────────────────────
        resizeHandle.setOnTouchListener { _, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    isResizing = true
                    initialW = params.width
                    initialH = params.height
                    resizeTouchX = event.rawX
                    resizeTouchY = event.rawY
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    if (!isResizing) return@setOnTouchListener false
                    val minW = dpToPx(160)
                    val minH = dpToPx(100)
                    val maxW = displayMetrics.widthPixels - dpToPx(40)
                    val maxH = (displayMetrics.heightPixels * 0.85).toInt()
                    params.width = (initialW + (event.rawX - resizeTouchX).toInt())
                        .coerceIn(minW, maxW)
                    params.height = (initialH + (event.rawY - resizeTouchY).toInt())
                        .coerceIn(minH, maxH)
                    windowManager.updateViewLayout(overlayView, params)
                    true
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    isResizing = false
                    true
                }
                else -> false
            }
        }

        overlayView = root
        windowManager.addView(overlayView, params)
    }

    // ── Notification ──────────────────────────────────────────────────────

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "TikPrompter Overlay",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "TikPrompter floating teleprompter overlay"
                setShowBadge(false)
            }
            (getSystemService(NOTIFICATION_SERVICE) as NotificationManager)
                .createNotificationChannel(channel)
        }
    }

    private fun buildNotification(): Notification {
        val openIntent = Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this, 0, openIntent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("TikPrompter")
            .setContentText("Overlay is active. Tap to open app.")
            .setSmallIcon(android.R.drawable.ic_menu_view)
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .build()
    }

    // ── Helpers ───────────────────────────────────────────────────────────

    private fun dpToPx(dp: Int): Int =
        (dp * resources.displayMetrics.density).toInt()

    private fun createRoundedBackground(color: Int): android.graphics.drawable.GradientDrawable {
        return android.graphics.drawable.GradientDrawable().apply {
            setColor(color)
            cornerRadius = dpToPx(12).toFloat()
        }
    }
}
