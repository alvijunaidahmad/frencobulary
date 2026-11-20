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

  final Map<String, String> allWords = { // set the all words instead words
    "Red": "rouge",
    "Blue": "bleu",
    "Green": "vert",
    "Yellow": "jaune",
    "Black": "noir",
    "White": "blanc",
    "Orange": "orange",
    "Purple": "violet",
    "Brown": "marron",
    "Pink": "rose",
  };

  Map<String, String> words = {};

  String? selectedEnglish;
  String? selectedFrench;

  int currentRound = 1;
  int currentStartIndex = 0;

  final int wordsPerRound = 5;

  int score = 0;
  int totalScore =0;
  int xp = 0;
  bool gameFinished = false;
  bool roundFinished = false;


  late List<String> englishWords;
  late List<String> frenchWords;

  final Set<String> matchedEnglish = {};
  final Set<String> matchedFrench = {};

  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));

    // englishWords = words.keys.toList();
    // frenchWords = words.values.toList();
    //
    // frenchWords.shuffle(Random());

    loadRound();
  }

  void loadRound() {
    final entries = allWords.entries.toList();

    final endIndex =
    min(currentStartIndex + wordsPerRound, entries.length);

    words = Map.fromEntries(
      entries.sublist(currentStartIndex, endIndex),
    );

    englishWords = words.keys.toList();
    frenchWords = words.values.toList();

    frenchWords.shuffle(Random());

    score = 0;

    matchedEnglish.clear();
    matchedFrench.clear();
  }

  void checkMatch() {
    if (selectedEnglish == null || selectedFrench == null) return;

    if (words[selectedEnglish] == selectedFrench) {
      setState(() {
        matchedEnglish.add(selectedEnglish!);
        matchedFrench.add(selectedFrench!);
        score++;
        totalScore++;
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

          if (currentStartIndex + wordsPerRound >= allWords.length) {

            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("🏆 Congratulations!", style: TextStyle(fontSize: 18),),
                content: Text(
                  "🎨 Colours Challenge\nComplete!\n\n"
                      "📊 Final Score: ${allWords.length}/${allWords.length}\n"
                      "⭐ Total XP: $xp\n"
                      "🎯 Rounds Completed: $currentRound",
                ),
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

          } else {

            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("🎉 Round Complete", style:TextStyle(fontSize: 18),),
                content: Text(
                  "Round $currentRound\ncompleted successfully!", textAlign: TextAlign.center,
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);

                      setState(() {
                        roundFinished = true;
                      });
                    },
                    child: const Text("OK"),
                  ),
                ],
              ),
            );

          }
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
      totalScore = 0;
      xp = 0;

      currentRound = 1;
      currentStartIndex = 0;


      selectedEnglish = null;
      selectedFrench = null;

      matchedEnglish.clear();
      matchedFrench.clear();

      frenchWords.shuffle(Random());

      loadRound();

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

            if (!gameFinished)
            Text(
              "🎨 Colours Challenge",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: flagBlue,
              ),
            ),

            if (!gameFinished)
              Text(
                "📊 Round: $score/${words.length}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

            Text(
              "🎯 Total: $totalScore/${allWords.length}   ⭐ XP: $xp",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (!gameFinished)
            Text(
              "🎯 Round $currentRound",
              style: const TextStyle(
                fontSize: 16,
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
            if (!gameFinished)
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

            if (roundFinished) ...[
              const SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  setState(() {
                    currentStartIndex += wordsPerRound;

                    if (currentStartIndex >= allWords.length) {
                      roundFinished = false;
                      gameFinished = true;
                    } else {
                      currentRound++;
                      roundFinished = false;
                      loadRound();
                    }
                  });
                },

                child: Text("Round $currentRound Complete - Next Round"),
              ),

              const SizedBox(height: 10),
            ],

            if (gameFinished) ...[
              const SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: restartGame,
                child: const Text("🔄 Play Again"),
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
                child: const Text("🚪 Quit"),
              ),

              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}