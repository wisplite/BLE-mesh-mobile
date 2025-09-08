import 'package:flutter_test/flutter_test.dart';
import 'package:ble_mesh_mobile/ble_mesh_mobile.dart';
import 'package:ble_mesh_mobile/ble_mesh_mobile_platform_interface.dart';
import 'package:ble_mesh_mobile/ble_mesh_mobile_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBleMeshMobilePlatform
    with MockPlatformInterfaceMixin
    implements BleMeshMobilePlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final BleMeshMobilePlatform initialPlatform = BleMeshMobilePlatform.instance;

  test('$MethodChannelBleMeshMobile is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelBleMeshMobile>());
  });

  test('getPlatformVersion', () async {
    BleMeshMobile bleMeshMobilePlugin = BleMeshMobile();
    MockBleMeshMobilePlatform fakePlatform = MockBleMeshMobilePlatform();
    BleMeshMobilePlatform.instance = fakePlatform;

    expect(await bleMeshMobilePlugin.getPlatformVersion(), '42');
  });
}
