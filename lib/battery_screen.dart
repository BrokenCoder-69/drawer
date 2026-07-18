import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BatteryScreen extends StatefulWidget {
  const BatteryScreen({super.key});

  @override
  State<BatteryScreen> createState() => _BatteryScreenState();
}

class _BatteryScreenState extends State<BatteryScreen> {
  int? _batteryLevel;
  static const platform = MethodChannel('com.example.drawer/broadcast');

  Future<void> _refreshBattery() async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      setState(() {
        _batteryLevel = result;
      });
    } on PlatformException catch (e) {
      setState(() {
        _batteryLevel = -1;
      });
      debugPrint('Failed to get battery level: ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Battery Level')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _batteryLevel == null
                  ? 'Tap refresh to check battery level'
                  : _batteryLevel == -1
                      ? 'Not connected to native code yet'
                      : '$_batteryLevel%',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _refreshBattery, child: const Text('Refresh')),
          ],
        ),
      ),
    );
  }
}