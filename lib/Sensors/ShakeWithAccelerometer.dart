  import 'package:flutter/material.dart';
  import 'package:sensors_plus/sensors_plus.dart';
  import 'dart:math';

  class ShakeListener extends StatefulWidget {
    const ShakeListener({super.key});

    @override
    State<ShakeListener> createState() => _ShakeListenerState();
  }

  class _ShakeListenerState extends State<ShakeListener> {

    static const double shakeThreshold = 12.0;
    DateTime? lastShake;
    @override
    void initState() {
      super.initState();
      accelerometerEvents.listen((event) {
        double gX = event.x / 9.8;
        double gY = event.y / 9.8;
        double gZ = event.z / 9.8;

        double gForce = sqrt(gX * gX + gY * gY + gZ * gZ);

        if (gForce > shakeThreshold) {
          final now = DateTime.now();
          if (lastShake == null ||
              now.difference(lastShake!) > Duration(seconds: 1)) {
            lastShake = now;
            print("📱 Phone Shaken!");
          }
        }
      });
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text("Shake Detector")),
        body: Center(child: Text("Shake your phone!")),
      );
    }
  }
