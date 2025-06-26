import 'package:flutter/widgets.dart';

class LifeCycleObserve extends WidgetsBindingObserver {
  final VoidCallback onUserActivity;

  LifeCycleObserve(this.onUserActivity);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // App became active again (user came back)
      onUserActivity();
    }
  }
}
