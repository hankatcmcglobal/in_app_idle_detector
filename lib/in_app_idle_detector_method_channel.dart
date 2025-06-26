import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'in_app_idle_detector_platform_interface.dart';

/// An implementation of [InAppIdleDetectorPlatform] that uses method channels.
class MethodChannelInAppIdleDetector extends InAppIdleDetectorPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('in_app_idle_detector');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
