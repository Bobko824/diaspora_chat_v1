import 'package:flutter/material.dart';

class JabanaGameScreen extends StatefulWidget {
  const JabanaGameScreen({super.key});

  @override
  State<JabanaGameScreen> createState() => _JabanaGameScreenState();
}

class _JabanaGameScreenState extends State<JabanaGameScreen> {
  int round = 1;
  int cupsServed = 0;
  int score = 0;

  void _pourAndServe() {
    setState(() {
      cupsServed += 1;
      score += 10;
      if (cupsServed % 3 == 0) {
        round += 1;
      }
    });
  }

  void _resetGame() {
    setState(() {
      round = 1;
      cupsServed = 0;
      score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jabana')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Jabana Round: $round'),
            const SizedBox(height: 8),
            Text('Cups Served: $cupsServed'),
            const SizedBox(height: 8),
            Text('Jabana Score: $score'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _pourAndServe,
              child: const Text('Pour & Serve Cup'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _resetGame,
              child: const Text('Reset Jabana'),
            ),
          ],
        ),
      ),
    );
  }
}