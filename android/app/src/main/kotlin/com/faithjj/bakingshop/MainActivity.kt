package com.faithjj.bakingshop

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.net.URLEncoder
import java.nio.charset.StandardCharsets

class MainActivity : FlutterActivity() {
    private val channelName = "com.faithjj.bakingshop/handoff"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "whatsapp" -> {
                        val number = call.argument<String>("number")
                        val message = call.argument<String>("message")
                        if (number.isNullOrBlank() || message == null) {
                            result.success(false)
                        } else {
                            result.success(openWhatsApp(number, message))
                        }
                    }
                    "call" -> {
                        val number = call.argument<String>("number")
                        if (number.isNullOrBlank()) result.success(false)
                        else result.success(openDialer(number))
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun openWhatsApp(number: String, message: String): Boolean {
        val encoded = URLEncoder.encode(message, StandardCharsets.UTF_8.name())
        val uri = Uri.parse("https://wa.me/$number?text=$encoded")
        for (packageName in listOf("com.whatsapp", "com.whatsapp.w4b")) {
            try {
                packageManager.getPackageInfo(packageName, 0)
                startActivity(Intent(Intent.ACTION_VIEW, uri).setPackage(packageName))
                return true
            } catch (_: android.content.pm.PackageManager.NameNotFoundException) {
                // Try the WhatsApp Business app before reporting unavailable.
            } catch (_: ActivityNotFoundException) {
                // Continue to the next installed WhatsApp client.
                            } catch (_: IllegalArgumentException) {
                                // A malformed or unsupported URI is unavailable.
                            } catch (_: SecurityException) {
                                // Device policy or package access may block launch.
            }
        }
        return false
    }

    private fun openDialer(number: String): Boolean = try {
        startActivity(Intent(Intent.ACTION_DIAL, Uri.parse("tel:$number")))
        true
    } catch (_: ActivityNotFoundException) {
        false
    } catch (_: IllegalArgumentException) {
        false
    } catch (_: SecurityException) {
        false
    }
}
