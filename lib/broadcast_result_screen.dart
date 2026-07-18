import 'package:flutter/material.dart';

class BroadcastResultScreen extends StatelessWidget {
  final String receivedMessage;

  const BroadcastResultScreen({super.key, required this.receivedMessage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Broadcast Received')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Message received via broadcast:', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 12),
              Text(receivedMessage, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}