#ifndef FLUTTER_PLUGIN_IN_APP_IDLE_DETECTOR_PLUGIN_H_
#define FLUTTER_PLUGIN_IN_APP_IDLE_DETECTOR_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace in_app_idle_detector {

class InAppIdleDetectorPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  InAppIdleDetectorPlugin();

  virtual ~InAppIdleDetectorPlugin();

  // Disallow copy and assign.
  InAppIdleDetectorPlugin(const InAppIdleDetectorPlugin&) = delete;
  InAppIdleDetectorPlugin& operator=(const InAppIdleDetectorPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace in_app_idle_detector

#endif  // FLUTTER_PLUGIN_IN_APP_IDLE_DETECTOR_PLUGIN_H_
