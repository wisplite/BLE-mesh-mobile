
import 'ble_mesh_mobile_platform_interface.dart';

class BleMeshMobile {
  Future<String?> getPlatformVersion() {
    return BleMeshMobilePlatform.instance.getPlatformVersion();
  }

  Future<void> startScan() {
    return BleMeshMobilePlatform.instance.startScan();
  }

  Future<void> stopScan() {
    return BleMeshMobilePlatform.instance.stopScan();
  }

  Future<void> startAdvertising() {
    return BleMeshMobilePlatform.instance.startAdvertising();
  }

  Future<void> stopAdvertising() {
    return BleMeshMobilePlatform.instance.stopAdvertising();
  }
}
