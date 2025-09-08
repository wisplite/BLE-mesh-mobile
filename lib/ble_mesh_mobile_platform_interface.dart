import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'ble_mesh_mobile_method_channel.dart';

abstract class BleMeshMobilePlatform extends PlatformInterface {
  /// Constructs a BleMeshMobilePlatform.
  BleMeshMobilePlatform() : super(token: _token);

  static final Object _token = Object();

  static BleMeshMobilePlatform _instance = MethodChannelBleMeshMobile();

  /// The default instance of [BleMeshMobilePlatform] to use.
  ///
  /// Defaults to [MethodChannelBleMeshMobile].
  static BleMeshMobilePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BleMeshMobilePlatform] when
  /// they register themselves.
  static set instance(BleMeshMobilePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> startScan() {
    throw UnimplementedError('startScan() has not been implemented.');
  }

  Future<void> stopScan() {
    throw UnimplementedError('stopScan() has not been implemented.');
  }

  Future<void> startAdvertising() {
    throw UnimplementedError('startAdvertising() has not been implemented.');
  }

  Future<void> stopAdvertising() {
    throw UnimplementedError('stopAdvertising() has not been implemented.');
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
