import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'in_app_idle_detector_method_channel.dart';

abstract class InAppIdleDetectorPlatform extends PlatformInterface {
  /// Constructs a InAppIdleDetectorPlatform.
  InAppIdleDetectorPlatform() : super(token: _token);

  static final Object _token = Object();

  static InAppIdleDetectorPlatform _instance = MethodChannelInAppIdleDetector();

  /// The default instance of [InAppIdleDetectorPlatform] to use.
  ///
  /// Defaults to [MethodChannelInAppIdleDetector].
  static InAppIdleDetectorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [InAppIdleDetectorPlatform] when
  /// they register themselves.
  static set instance(InAppIdleDetectorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
