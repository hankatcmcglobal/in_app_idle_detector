import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:in_app_idle_detector/in_app_idle_detector.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Duration remaining;
  late final Ticker _ticker;

  @override
  void initState() {
    super.initState();
    remaining = const Duration(seconds: 10);
    _ticker = Ticker((_) {
      if (!mounted) return;
      final t = InAppIdleDetector.remainingTime;
      if (t != remaining) {
        setState(() => remaining = t);
      }
    })..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isIdle = InAppIdleDetector.isIdle;

    return Scaffold(
      appBar: AppBar(
        title: const Text('In-App Idle Detector Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isIdle ? "🔒 User is IDLE" : "✅ User is ACTIVE",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            Text(
              "⏳ Time remaining: ${remaining.inSeconds}s",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: InAppIdleDetector.reset,
              child: const Text("Reset Timer"),
            ),
          ],
        ),
      ),
    );
  }
}