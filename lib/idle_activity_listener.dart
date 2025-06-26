import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:in_app_idle_detector/life_cycle_observe.dart';

class IdleActivityListener {
  final VoidCallback onUserActivity;
  late final WidgetsBinding binding;
  final LifeCycleObserve lifeCycleObserve;
  PointerDataPacketCallback? _previousPointerHandler;
  bool Function(KeyEvent)? _keyboardHandler;

  IdleActivityListener(this.onUserActivity)
      : binding = WidgetsBinding.instance,
        lifeCycleObserve = LifeCycleObserve(onUserActivity);

  void attach() {
    final dispatcher = binding.platformDispatcher;

    // Save previous handler (important!)
    _previousPointerHandler = dispatcher.onPointerDataPacket;

    dispatcher.onPointerDataPacket = (packet) {
      onUserActivity();
      _previousPointerHandler?.call(packet); // Call original handler too
    };

    _keyboardHandler = (event) {
      onUserActivity();
      return false;
    };

    binding.keyboard.addHandler(_keyboardHandler!);
    binding.addObserver(lifeCycleObserve);
  }

  void detch() {
    final dispatcher = binding.platformDispatcher;
    dispatcher.onPointerDataPacket = _previousPointerHandler;

    if (_keyboardHandler != null) {
      binding.keyboard.removeHandler(_keyboardHandler!);
    }

    binding.removeObserver(lifeCycleObserve);
  }
}
