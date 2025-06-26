import 'package:flutter/material.dart';
import 'package:in_app_idle_detector/in_app_idle_detector.dart';
import 'package:in_app_idle_detector_example/home_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MyApp());

  InAppIdleDetector.initialize(
    timeout: const Duration(seconds: 10),
    onIdle: () {
      final context = navigatorKey.currentContext;
      if (context != null) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Idle"),
            content: const Text("You've been inactive for 10 seconds."),
            actions: [
              TextButton.icon(
                icon: const Icon(Icons.close),
                label: const Text("Dismiss"),
                onPressed: () =>  Navigator.of(navigatorKey.currentContext!).pop(),
              ),
            ],
          ),
        );
      }
    },
    onActive: () {
      debugPrint("✅ User is active again.");
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Idle Detector Example',
      navigatorKey: navigatorKey,
      home: const HomePage(),
    );
  }
}


