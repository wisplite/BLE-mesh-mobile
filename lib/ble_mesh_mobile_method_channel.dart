import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'ble_mesh_mobile_platform_interface.dart';

/// An implementation of [BleMeshMobilePlatform] that uses method channels.
class MethodChannelBleMeshMobile extends BleMeshMobilePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('ble_mesh_mobile');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<void> startScan() async {
    await methodChannel.invokeMethod('startScan');
  }
  
  @override
  Future<void> stopScan() async {
    await methodChannel.invokeMethod('stopScan');
  }
  
  @override
  Future<void> startAdvertising() async {
    await methodChannel.invokeMethod('startAdvertising');
  }
  
  
  @override
  Future<void> stopAdvertising() async {
    await methodChannel.invokeMethod('stopAdvertising');
  }
}
