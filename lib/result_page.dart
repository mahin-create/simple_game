import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  int score = 0;
  String player = "";
  ResultPage({
    super.key,
    required this.score,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          player == "Player A Win" ? Colors.redAccent : Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              score.toString(),
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              player,
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            MaterialButton(
              color: Colors.white,
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Restart game'),
            ),
          ],
        ),
      ),
    );
  }
}
