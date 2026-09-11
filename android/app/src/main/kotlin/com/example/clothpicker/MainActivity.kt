package com.example.clothpicker

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import com.google.android.gms.common.GoogleApiAvailability
import com.google.android.gms.common.ConnectionResult
import com.google.android.gms.common.moduleinstall.ModuleInstall
import com.google.android.gms.common.moduleinstall.ModuleInstallRequest
import com.google.android.gms.tasks.Tasks
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.segmentation.subject.SubjectSegmentation
import com.google.mlkit.vision.segmentation.subject.SubjectSegmenterOptions
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

class MainActivity : FlutterActivity() {
    private val worker = Executors.newSingleThreadExecutor()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "clothpicker/subject_segmentation")
            .setMethodCallHandler { call, result ->
                if (call.method != "removeBackground") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val bytes = call.arguments as? ByteArray
                if (bytes == null) {
                    result.error("INVALID_IMAGE", "This photo could not be read.", null)
                    return@setMethodCallHandler
                }
                worker.execute {
                    try {
                        val png = removeBackground(bytes)
                        runOnUiThread { result.success(png) }
                    } catch (error: Exception) {
                        val message = error.cause?.message ?: error.message
                            ?: "Background removal failed. Try again."
                        runOnUiThread { result.error("SEGMENTATION_FAILED", message, null) }
                    }
                }
            }
    }

    private fun removeBackground(bytes: ByteArray): ByteArray {
        check(GoogleApiAvailability.getInstance().isGooglePlayServicesAvailable(this) == ConnectionResult.SUCCESS) {
            "Update Google Play services to remove backgrounds on this device."
        }
        val segmenter = SubjectSegmentation.getClient(
            SubjectSegmenterOptions.Builder().enableForegroundBitmap().build()
        )
        try {
            val modules = ModuleInstall.getClient(applicationContext)
            if (!Tasks.await(modules.areModulesAvailable(segmenter), 15, TimeUnit.SECONDS).areModulesAvailable()) {
                Tasks.await(modules.installModules(ModuleInstallRequest.newBuilder().addApi(segmenter).build()), 30, TimeUnit.SECONDS)
                // Installation requests may return before the model download finishes.
                val deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(90)
                while (!Tasks.await(modules.areModulesAvailable(segmenter), 15, TimeUnit.SECONDS).areModulesAvailable()) {
                    check(System.nanoTime() < deadline) {
                        "The background-removal model is still downloading. Connect to the internet and retry shortly."
                    }
                    Thread.sleep(1000)
                }
            }
            val bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.size)
                ?: error("This photo could not be read.")
            try {
                val output = Tasks.await(segmenter.process(InputImage.fromBitmap(bitmap, 0)), 90, TimeUnit.SECONDS)
                val foreground = output.foregroundBitmap
                    ?: error("No garment was found. Try a clearer photo.")
                try {
                    return ByteArrayOutputStream().use { stream ->
                        check(foreground.compress(Bitmap.CompressFormat.PNG, 100, stream)) {
                            "The cutout could not be saved."
                        }
                        stream.toByteArray()
                    }
                } finally {
                    if (foreground !== bitmap) foreground.recycle()
                }
            } finally {
                bitmap.recycle()
            }
        } finally {
            segmenter.close()
        }
    }

    override fun onDestroy() {
        worker.shutdown()
        super.onDestroy()
    }
}
