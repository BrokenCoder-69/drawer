import 'package:flutter/material.dart';
import 'custom_input_screen.dart';
import 'battery_screen.dart';

class BroadcastScreen extends StatefulWidget {
  const BroadcastScreen({super.key});

  @override
  State<BroadcastScreen> createState() => _BroadcastScreenState();
}

class _BroadcastScreenState extends State<BroadcastScreen> {
  String _selectedType = 'Custom';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Select a broadcast type', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: _selectedType,
              items: const [
                DropdownMenuItem(value: 'Custom', child: Text('Custom')),
                DropdownMenuItem(value: 'Battery', child: Text('Battery')),
              ],
              onChanged: (String? newValue) {
                setState(() {
                  _selectedType = newValue!;
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_selectedType == 'Custom') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CustomInputScreen()),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BatteryScreen()),
                  );
                }
              },
              child: const Text('Proceed'),
            ),
          ],
        ),
      ),
    );
  }
}