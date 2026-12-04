import 'package:flutter/material.dart';

class GabataGameScreen extends StatefulWidget {
  const GabataGameScreen({super.key});

  @override
  State<GabataGameScreen> createState() => _GabataGameScreenState();
}

class _GabataGameScreenState extends State<GabataGameScreen> {
  List<int> pits = List<int>.filled(6, 4);
  int playerTurn = 1;
  int movesCount = 0;

  void _sowPit(int index) {
    final seeds = pits[index];
    if (seeds == 0) return;

    setState(() {
      pits[index] = 0;
      var cursor = index;
      for (var i = 0; i < seeds; i++) {
        cursor = (cursor + 1) % pits.length;
        pits[cursor] += 1;
      }
      movesCount += 1;
      playerTurn = playerTurn == 1 ? 2 : 1;
    });
  }

  void _resetBoard() {
    setState(() {
      pits = List<int>.filled(6, 4);
      playerTurn = 1;
      movesCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gabata')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Gabata Turn: Player $playerTurn'),
            const SizedBox(height: 8),
            Text('Moves: $movesCount'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(pits.length, (index) {
                return ElevatedButton(
                  onPressed: () => _sowPit(index),
                  child: Text('Pit ${index + 1}: ${pits[index]}'),
                );
              }),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: _resetBoard,
              child: const Text('Reset Gabata'),
            ),
          ],
        ),
      ),
    );
  }
}