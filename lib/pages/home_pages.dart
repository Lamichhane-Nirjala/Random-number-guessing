import 'dart:math';

import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  final String title;

  const HomePage({super.key, required this.title});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int numberA = 0;
  int numberB = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  String result = 'Choose the card with the higher number!';

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate two different random numbers
  void generateNumbers() {
    Random random = Random();

    numberA = random.nextInt(100) + 1;
    numberB = random.nextInt(100) + 1;

    while (numberA == numberB) {
      numberB = random.nextInt(100) + 1;
    }
  }

  // Check the selected card
  void checkAnswer(String selectedCard) {
    if (gameOver) return;

    bool isCorrect;

    if (selectedCard == 'A') {
      isCorrect = numberA > numberB;
    } else {
      isCorrect = numberB > numberA;
    }

    setState(() {
      if (isCorrect) {
        correct++;
        result = 'Correct! Great job!';
      } else {
        incorrect++;
        result = 'Incorrect! Try again!';
      }

      if (round == 10) {
        gameOver = true;

        if (correct > incorrect) {
          result = 'Congratulations! YOU ARE THE WINNER!';
        } else {
          result = 'Sorry! YOU ARE THE LOSER!';
        }
      } else {
        round++;
        generateNumbers();
      }
    });
  }

  // Restart the game
  void restartGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 1;
      gameOver = false;
      result = 'Choose the card with the higher number!';

      generateNumbers();
    });
  }

  // Card design
  Widget numberCard(String label, VoidCallback onTap) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: InkWell(
          onTap: gameOver ? null : onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 180,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Card $label',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                const Icon(Icons.help_outline, size: 55, color: Colors.blue),
                const SizedBox(height: 10),
                const Text('Tap to choose', style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 15),

              const Text(
                'Random Number Generator',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 25),

              // Score section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text('Correct', style: TextStyle(fontSize: 16)),
                      Text(
                        '$correct',
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      const Text('Incorrect', style: TextStyle(fontSize: 16)),
                      Text(
                        '$incorrect',
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                'Round: $round / 10',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Which card has the greater number?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              // Two clickable cards
              Row(
                children: [
                  numberCard('A', () => checkAnswer('A')),

                  const SizedBox(width: 12),

                  numberCard('B', () => checkAnswer('B')),
                ],
              ),

              const SizedBox(height: 25),

              // Result message
              Text(
                result,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: gameOver
                      ? (correct > incorrect ? Colors.green : Colors.red)
                      : Colors.blue,
                ),
              ),

              const SizedBox(height: 25),

              // Restart button
              if (gameOver)
                ElevatedButton(
                  onPressed: restartGame,
                  child: const Text('Play Again'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
