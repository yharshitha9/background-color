import 'package:flutter/material.dart';

void main() {
  runApp(const DynamicBackgroundApp());
}

class DynamicBackgroundApp extends StatelessWidget {
  const DynamicBackgroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DynamicBackgroundScreen(),
    );
  }
}

class DynamicBackgroundScreen extends StatefulWidget {
  const DynamicBackgroundScreen({super.key});

  @override
  State<DynamicBackgroundScreen> createState() => _DynamicBackgroundScreenState();
}

class _DynamicBackgroundScreenState extends State<DynamicBackgroundScreen> {
  Color _backgroundColor = Colors.white;

  void _changeColor(Color color) {
    setState(() {
      _backgroundColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text('Dynamic Background Color'),
        backgroundColor: Colors.grey[900],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _changeColor(Colors.red),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Red'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _changeColor(Colors.green),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Green'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _changeColor(Colors.blue),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: const Text('Blue'),
            ),
          ],
        ),
      ),
    );
  }
}
