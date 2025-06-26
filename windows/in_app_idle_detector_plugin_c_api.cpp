#include "include/in_app_idle_detector/in_app_idle_detector_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "in_app_idle_detector_plugin.h"

void InAppIdleDetectorPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  in_app_idle_detector::InAppIdleDetectorPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
