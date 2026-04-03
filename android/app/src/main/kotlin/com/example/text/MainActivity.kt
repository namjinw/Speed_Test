package com.example.text

import android.content.ContentResolver
import android.content.ContentValues
import android.os.Environment
import android.provider.MediaStore
import android.widget.Toast
import androidx.core.content.contentValuesOf
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "toast"
        ).setMethodCallHandler { call, result ->
            if (call.method == "message") {
                val text = call.argument<String>("text")

                Toast.makeText(this, text, Toast.LENGTH_SHORT).show()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "save"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "image" -> {
                    val bytes = call.argument<ByteArray>("bytes")

                    val value = ContentValues().apply {
                        put(
                            MediaStore.Images.Media.DISPLAY_NAME,
                            "tarot_${System.currentTimeMillis()}.png"
                        )
                        put(MediaStore.Images.Media.MIME_TYPE, "image/png")
                        put(
                            MediaStore.Images.Media.RELATIVE_PATH,
                            Environment.DIRECTORY_PICTURES + "/Tarot"
                        )
                    }

                    val uri =
                        contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, value)

                    contentResolver.openOutputStream(uri!!)
                        ?.use { outputStream -> outputStream.write(bytes) }
                    result.success(true)
                }

                "txt" -> {
                    val text = call.argument<String>("text")

                    val bom = byteArrayOf(0XEF.toByte(), 0XBB.toByte(), 0xBF.toByte())
                    val textByte = text!!.toByteArray(Charsets.UTF_8)
                    val byte = bom + textByte

                    val value = ContentValues().apply {
                        put(
                            MediaStore.Files.FileColumns.DISPLAY_NAME,
                            "tarot_${System.currentTimeMillis()}.txt"
                        )
                        put(MediaStore.Files.FileColumns.MIME_TYPE, "text/plain")
                        put(
                            MediaStore.Files.FileColumns.RELATIVE_PATH,
                            Environment.DIRECTORY_DOCUMENTS + "/Tarot"
                        )
                    }

                    val uri =
                        contentResolver.insert(MediaStore.Files.getContentUri("external"), value)

                    contentResolver.openOutputStream(uri!!)?.use { outputStream -> outputStream.write(byte) }
                    result.success(true)
                }
            }
        }
    }
}
