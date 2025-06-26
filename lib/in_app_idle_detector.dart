import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:in_app_idle_detector/idle_activity_listener.dart';

class InAppIdleDetector {
  static Duration _timeout = const Duration(minutes: 2);
  static VoidCallback? _onIdle;
  static VoidCallback? _onActive;
  static Timer? _timer;
  static bool _isIdle = false;
  static bool _isPaused = false;
  
  static DateTime? _lastActivityTime;


 static IdleActivityListener? _listener;


  static void initialize({
  required Duration timeout,
  required VoidCallback onIdle,
  VoidCallback? onActive,
}) {
  _timeout = timeout;
  _onIdle = onIdle;
  _onActive = onActive;
  _isIdle = false;
  _isPaused = false;

  _lastActivityTime = DateTime.now(); // ✅ Start tracking time from now
  _listener = IdleActivityListener(_handleUserActivity); // ✅ Fresh instance
  _listener!.attach();

  _startTimer(); // ✅ Ensures timer starts properly on launch
}

 static void reset() {
  if (_isPaused) return;
  _lastActivityTime = DateTime.now(); 
  _startTimer();
  if (_isIdle) {
    _isIdle = false;
    _onActive?.call();
  }
}

  static void pause() {
    _isPaused = true;
    _timer?.cancel();
  }

  static void resume() {
    if (!_isPaused) return;
    _isPaused = false;
    _lastActivityTime = DateTime.now();
    _startTimer();
  }


  static Duration get remainingTime {
  if (_lastActivityTime == null || _timeout == Duration.zero) {
    return Duration.zero;
  }
  final now = DateTime.now();
  final elapsed = now.difference(_lastActivityTime!);
  final remaining = _timeout - elapsed;
  return remaining.isNegative ? Duration.zero : remaining;
}

  static bool get isIdle => _isIdle;

  static void _startTimer() {
    _timer?.cancel();
    _timer = Timer(_timeout, () {
      _isIdle = true;
      _onIdle?.call();
    });
  }

  static void _handleUserActivity() {
    reset();
  }
}
