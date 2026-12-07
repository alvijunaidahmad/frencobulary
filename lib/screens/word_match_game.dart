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

  final Map<String, String> allWords = {
    // set the all words instead words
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
  int totalScore = 0;
  int xp = 0;
  int correctMatches = 0;
  int wrongMatches = 0;
  int roundWrongMatches = 0;
  bool gameFinished = false;
  bool roundFinished = false;

  late List<String> englishWords;
  late List<String> frenchWords;

  final Set<String> matchedEnglish = {};
  final Set<String> matchedFrench = {};
  final Set<String> eliminatedEnglish = {};
  final Set<String> eliminatedFrench = {};
  final Set<String> recentlyMatched = {};

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    // englishWords = words.keys.toList();
    // frenchWords = words.values.toList();
    //
    // frenchWords.shuffle(Random());

    loadRound();
  }

  void loadRound() {
    final entries = allWords.entries.toList();

    final endIndex = min(currentStartIndex + wordsPerRound, entries.length);

    words = Map.fromEntries(entries.sublist(currentStartIndex, endIndex));

    englishWords = words.keys.toList();
    frenchWords = words.values.toList();

    frenchWords.shuffle(Random());

    score = 0;
    roundWrongMatches = 0;

    matchedEnglish.clear();
    matchedFrench.clear();

    eliminatedEnglish.clear();
    eliminatedFrench.clear();
  }

  void checkMatch() {
    if (selectedEnglish == null || selectedFrench == null) return;

    if (words[selectedEnglish] == selectedFrench) {
      setState(() {
        matchedEnglish.add(selectedEnglish!);
        matchedFrench.add(selectedFrench!);

        recentlyMatched.add(selectedEnglish!);
        recentlyMatched.add(selectedFrench!);

        score++;
        totalScore++;
        correctMatches++;
        xp += 10;

        selectedEnglish = null;
        selectedFrench = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Correct Match!"),
          backgroundColor: Color(0xFF0055A4),
          duration: Duration(milliseconds: 700),
        ),
      );

      Future.delayed(const Duration(milliseconds: 300), () {
        if (!mounted) return;

        setState(() {
          recentlyMatched.removeWhere(
            (e) => matchedEnglish.contains(e) || matchedFrench.contains(e),
          );
        });

        checkRoundCompletion();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("❎ Wrong Match"),
          backgroundColor: Color(0xFFEF4135),
          duration: Duration(milliseconds: 800),
        ),
      );

      setState(() {
        wrongMatches++;
        roundWrongMatches++;

        eliminatedEnglish.add(selectedEnglish!);

        eliminatedFrench.add(words[selectedEnglish!]!);

        selectedEnglish = null;
        selectedFrench = null;
      });

      checkRoundCompletion();
    }
  }

  double get accuracy {
    int totalAttempts = correctMatches + wrongMatches;

    if (totalAttempts == 0) return 100;

    return (correctMatches / totalAttempts) * 100;
  }

  String getStars() {
    if (accuracy >= 90) return "⭐⭐⭐⭐⭐";
    if (accuracy >= 80) return "⭐⭐⭐⭐";
    if (accuracy >= 70) return "⭐⭐⭐";
    if (accuracy >= 60) return "⭐⭐";
    return "⭐";
  }

  void checkRoundCompletion() {
    if (score + roundWrongMatches == words.length) {
      Future.delayed(const Duration(milliseconds: 800), () {
        _confettiController.play();

        if (currentStartIndex + wordsPerRound >= allWords.length) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text(
                "🏆 Congratulations!\n${getStars()}",
                textAlign: TextAlign.center,
              ),

              content: Text(
                "🎨 Colours Challenge Complete!\n\n"
                    "${getStars()}\n\n"
                    "📊 Final Score: $totalScore/${allWords.length}\n\n"
                    "⭐ XP Earned: $xp\n\n"
                    "✅ Correct Matches: $correctMatches\n"
                    "❌ Wrong Matches: $wrongMatches\n\n"
                    "🎯 Accuracy: ${accuracy.toStringAsFixed(0)}%\n\n"
                    "${accuracy >= 90
                    ? "🔥 Amazing Performance!"
                    : accuracy >= 70
                    ? "👏 Great Job!"
                    : "💪 Keep Practicing!"}",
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
              title: Text("🎉 Round $currentRound Complete"),
              content: Text(
                  "✅ Correct: $score\n"
                      "❌ Wrong: $roundWrongMatches\n\n"
                      "⭐ Total XP: $xp\n"
                      "🎯 Accuracy: ${accuracy.toStringAsFixed(0)}%\n\n"
                      "Continue to next round?"
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    showFinalSummary();
                  },
                  child: const Text("Quit"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    nextRound();
                  },
                  child: const Text("Continue"),
                ),
              ],
            ),
          );
        }
      });
    }
  }

  void showFinalSummary() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("🏆 Session Summary"),
        content: Text(
          "Rounds Played: $currentRound\n\n"
              "⭐ XP: $xp\n"
              "✅ Correct: $correctMatches\n"
              "❌ Wrong: $wrongMatches\n"
              "🎯 Accuracy: ${accuracy.toStringAsFixed(0)}%",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void nextRound() {
    setState(() {
      currentStartIndex += wordsPerRound;

      if (currentStartIndex >= allWords.length) {
        gameFinished = true;
      } else {
        currentRound++;
        loadRound();
      }
    });
  }

  void restartGame() {
    setState(() {
      score = 0;
      totalScore = 0;
      xp = 0;
      correctMatches = 0;
      wrongMatches = 0;

      currentRound = 1;
      currentStartIndex = 0;

      selectedEnglish = null;
      selectedFrench = null;

      matchedEnglish.clear();
      matchedFrench.clear();

      eliminatedEnglish.clear();
      eliminatedFrench.clear();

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
      onTap:
          (matched ||
              eliminatedEnglish.contains(text) ||
              eliminatedFrench.contains(text))
          ? null
          : onTap,
      child: AnimatedScale(
        scale: recentlyMatched.contains(text) ? 1.15 : 1.0,
        duration: const Duration(milliseconds: 250),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: matched
                ? flagBlue
                : (eliminatedEnglish.contains(text) ||
                      eliminatedFrench.contains(text))
                ? Colors.black45
                : flagRed, // if word match change color red to blue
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
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                decoration:
                (eliminatedEnglish.contains(text) ||
                    eliminatedFrench.contains(text))
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                decorationColor: Color(0xFFEF4135),
                decorationThickness: 2,
              ),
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
      appBar: AppBar(title: const Text("Word Match")),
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
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
