import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_idle_detector/in_app_idle_detector.dart';
import 'package:in_app_idle_detector/in_app_idle_detector_platform_interface.dart';
import 'package:in_app_idle_detector/in_app_idle_detector_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockInAppIdleDetectorPlatform
    with MockPlatformInterfaceMixin
    implements InAppIdleDetectorPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final InAppIdleDetectorPlatform initialPlatform = InAppIdleDetectorPlatform.instance;

  test('$MethodChannelInAppIdleDetector is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelInAppIdleDetector>());
  });

  test('getPlatformVersion', () async {
    InAppIdleDetector inAppIdleDetectorPlugin = InAppIdleDetector();
    MockInAppIdleDetectorPlatform fakePlatform = MockInAppIdleDetectorPlatform();
    InAppIdleDetectorPlatform.instance = fakePlatform;

    expect(await inAppIdleDetectorPlugin.getPlatformVersion(), '42');
  });
}
