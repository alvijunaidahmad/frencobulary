import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
late ConfettiController _confettiController;


class WordMatchGame extends StatefulWidget {
  const WordMatchGame({super.key});

  @override
  State<WordMatchGame> createState() => _WordMatchGameState();
}

class _WordMatchGameState extends State<WordMatchGame> {
  final Color flagBlue = const Color(0xFF0055A4);
  final Color flagRed = const Color(0xFFEF4135);

  final Map<String, String> words = {
    "Red": "rouge",
    "Blue": "bleu",
    "Green": "vert",
    "Yellow": "jaune",
    "Black": "noir",
  };

  String? selectedEnglish;
  String? selectedFrench;

  int score = 0;
  int xp = 0;
  bool gameFinished = false;

  late List<String> englishWords;
  late List<String> frenchWords;

  final Set<String> matchedEnglish = {};
  final Set<String> matchedFrench = {};

  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));

    englishWords = words.keys.toList();
    frenchWords = words.values.toList();

    frenchWords.shuffle(Random());
  }

  void checkMatch() {
    if (selectedEnglish == null || selectedFrench == null) return;

    if (words[selectedEnglish] == selectedFrench) {
      setState(() {
        matchedEnglish.add(selectedEnglish!);
        matchedFrench.add(selectedFrench!);
        score++;
        xp += 10;

        selectedEnglish = null;
        selectedFrench = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("✅ Correct Match!"),
          backgroundColor: Color(0xFF0055A4),
          duration: const Duration(milliseconds: 700),
        ),
      );

      if (score == words.length) {
        Future.delayed(const Duration(milliseconds: 800), () {
          _confettiController.play();
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("🏆 Excellent!"),
              content:
              Text("You matched all ${words.length} pairs correctly."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);

                    setState(() {
                      gameFinished = true;
                    });
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("❎ Wrong Match"),
          backgroundColor: Color(0xFFEF4135),
          duration: const Duration(milliseconds: 800),
        ),
      );

      setState(() {
        selectedEnglish = null;
        selectedFrench = null;
      });
    }
  }

  void restartGame() {
    setState(() {
      score = 0;
      xp = 0;

      selectedEnglish = null;
      selectedFrench = null;

      matchedEnglish.clear();
      matchedFrench.clear();

      frenchWords.shuffle(Random());

      gameFinished = false;
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }


  Widget buildButton(
      String text,
      bool selected,
      bool matched,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: matched ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: matched ? Color(0xFF0055A4) : flagRed, // if word match change color red to blue
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? flagBlue : Colors.transparent,
            width: 4,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress = score / words.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Word Match"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade300,
              color: flagBlue,
            ),

            const SizedBox(height: 10),

            Text(
              "Score: $score/${words.length}   ⭐ XP: $xp",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Match English with French",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ListView(
                      children: englishWords.map((word) {
                        return buildButton(
                          word,
                          selectedEnglish == word,
                          matchedEnglish.contains(word),
                              () {
                            setState(() {
                              selectedEnglish = word;
                            });

                            checkMatch();
                          },
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ListView(
                      children: frenchWords.map((word) {
                        return buildButton(
                          word,
                          selectedFrench == word,
                          matchedFrench.contains(word),
                              () {
                            setState(() {
                              selectedFrench = word;
                            });

                            checkMatch();
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            if (gameFinished) ...[
              const SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: restartGame,
                child: const Text("Play Again"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Quit"),
              ),

              const SizedBox(height: 1),
            ],
          ],
        ),
      ),
    );
  }
}