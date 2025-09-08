package com.wisplite.ble_mesh_mobile

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothAdapter
import android.content.Intent
import android.content.Context
import android.app.Activity
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding

const val REQUEST_ENABLE_BT = 1

/** BleMeshMobilePlugin */
class BleMeshMobilePlugin: FlutterPlugin, MethodCallHandler, ActivityAware {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private lateinit var channel : MethodChannel
  private lateinit var context: Context
  private lateinit var bluetoothManager: BluetoothManager
  private lateinit var bluetoothAdapter: BluetoothAdapter
  private var activity: Activity? = null

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "ble_mesh_mobile")
    channel.setMethodCallHandler(this)
    context = flutterPluginBinding.applicationContext
    @Suppress("DEPRECATION")
    run {
      val service = context.getSystemService(Context.BLUETOOTH_SERVICE)
      bluetoothManager = service as BluetoothManager
    }
    @Suppress("DEPRECATION")
    run {
      bluetoothAdapter = bluetoothManager.adapter
    }
    if (bluetoothAdapter == null) {
      throw IllegalStateException("device does not support bluetooth")
    }
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "getPlatformVersion" -> {
        result.success("Android ${android.os.Build.VERSION.RELEASE}")
      }
      "startScan" -> {
        if (!bluetoothAdapter.isEnabled) {
          val currentActivity = activity
          if (currentActivity == null) {
            result.error("NO_ACTIVITY", "Bluetooth is disabled and no Activity is attached to prompt the user.", null)
            return
          }
          val enableBtIntent = Intent(BluetoothAdapter.ACTION_REQUEST_ENABLE)
          @Suppress("DEPRECATION")
          currentActivity.startActivityForResult(enableBtIntent, REQUEST_ENABLE_BT)
          result.success(null)
          return
        }
        @Suppress("DEPRECATION")
        bluetoothAdapter.startDiscovery()
        result.success(null)
      }
      "stopScan" -> {
        bluetoothAdapter.cancelDiscovery()
        result.success(null)
      }
      "startAdvertising" -> {
        // No-op for now
        result.success(null)
      }
      "stopAdvertising" -> {
        // No-op for now
        result.success(null)
      }
      else -> result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }

  // ActivityAware implementation
  override fun onAttachedToActivity(binding: ActivityPluginBinding) {
    activity = binding.activity
  }

  override fun onDetachedFromActivityForConfigChanges() {
    activity = null
  }

  override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
    activity = binding.activity
  }

  override fun onDetachedFromActivity() {
    activity = null
  }
}
