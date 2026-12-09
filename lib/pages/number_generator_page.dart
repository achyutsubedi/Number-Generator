import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();
  final int maxRounds = 10;

  int leftNum = 0;
  int rightNum = 0;
  int correct = 0;
  int incorrect = 0;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    int a = random.nextInt(100) + 1;
    int b = random.nextInt(100) + 1;

    while (a == b) {
      b = random.nextInt(100) + 1;
    }

    setState(() {
      leftNum = a;
      rightNum = b;
    });
  }

  bool get isGameOver => (correct + incorrect) >= maxRounds;

  String get resultMessage {
    if (correct > incorrect) {
      return 'You Won';
    } else if (correct < incorrect) {
      return 'You Lose';
    } else {
      return 'Tie';
    }
  }

  void checkAnswer(int selected, int other) {
    if (isGameOver) return;

    setState(() {
      if (selected > other) {
        correct++;
      } else {
        incorrect++;
      }
    });

    if (!isGameOver) {
      generateNumbers();
    }
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
    });
    generateNumbers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              const Text(
                'Number Generator',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Round ${(correct + incorrect).clamp(1, maxRounds)} / $maxRounds',
                style: const TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 44),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  numberBox(
                    value: leftNum,
                    onTap: () => checkAnswer(leftNum, rightNum),
                  ),
                  numberBox(
                    value: rightNum,
                    onTap: () => checkAnswer(rightNum, leftNum),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              const Text(
                'Result',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'correct : $correct',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'incorrect : $incorrect',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              if (isGameOver) ...[
                Text(
                  resultMessage,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: correct > incorrect
                        ? Colors.green[800]
                        : Colors.red[800],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: resetGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    side: const BorderSide(color: Colors.black54),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 12,
                    ),
                  ),
                  child: const Text('Reset', style: TextStyle(fontSize: 16)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget numberBox({required int value, required VoidCallback onTap}) {
    return InkWell(
      onTap: isGameOver ? null : onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 115,
        height: 125,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black87, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$value',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
