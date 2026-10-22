import 'package:flutter/material.dart';
import 'dart:math';

class AlphabetScreen extends StatefulWidget {
  @override
  _AlphabetScreenState createState() => _AlphabetScreenState();
}

class _AlphabetScreenState extends State<AlphabetScreen> {
  final Map<String, String> alphabets = {
    "A": "a",
    "B": "bé",
    "C": "cé",
    "D": "dé",
    "E": "e",
    "F": "effe",
    "G": "gé",
    "H": "ache",
    "I": "i",
    "J": "ji",
    "K": "ka",
    "L": "elle",
    "M": "emme",
    "N": "enne",
    "O": "o",
    "P": "pé",
    "Q": "ku",
    "R": "erre",
    "S": "esse",
    "T": "té",
    "U": "u",
    "V": "vé",
    "W": "double vé",
    "X": "ix",
    "Y": "i grec",
    "Z": "zède"
  };

  late List<MapEntry<String, String>> questions;
  int currentIndex = 0;
  int attempts = 0;
  int score = 0;
  String feedback = "";
  bool showNextButton = false;
  TextEditingController answerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    questions = alphabets.entries.toList()..shuffle(Random());
  }

  void checkAnswer() {
    if (answerController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.warning, color: Colors.white),
              SizedBox(width: 8),
              Text(
                "Input should not be empty!",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          backgroundColor: Color(0xFFEF4135),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(12),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    String userAnswer = answerController.text.trim().toLowerCase();
    String correctAnswer = questions[currentIndex].value;

    if (userAnswer == "quit") {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Quit Quiz"),
          content: Text("Really want to quit?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Continue"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Text("Quit"),
            ),
          ],
        ),
      );
      return;
    }

    if (userAnswer == correctAnswer) {
      setState(() {
        feedback = "✅ Correct!";
        score++;
        showNextButton = true;
      });
    } else {
      attempts++;
      if (attempts < 3) {
        setState(() {
          feedback = "❌ Incorrect. Try again (${3 - attempts} attempts left).";
          answerController.clear();
        });
      } else {
        setState(() {
          feedback = "❌ Incorrect.\nCorrect answer: $correctAnswer";
          showNextButton = true;
          answerController.clear();
        });
      }
    }
  }

  void nextQuestion() {
    attempts = 0;
    showNextButton = false;
    feedback = "";
    answerController.clear();
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Quiz Complete"),
          content: Text(
            score == questions.length
                ? "🎉 Congratulations! You got all answers correct!"
                : "Your score: $score/${questions.length}",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text("French Alphabets Quiz")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Q${currentIndex + 1}: What is the French pronunciation for '${questions[currentIndex].key}'?",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            TextField(
              controller: answerController,
              decoration: InputDecoration(labelText: "Type your answer"),
              onSubmitted: (_) => checkAnswer(),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: showNextButton ? null : checkAnswer,
                    child: Text("Submit"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text("Confirm Quit"),
                            content: Text("Do you really want to quit?"),
                            actions: [
                              TextButton(
                                child: Text("Cancel"),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                              TextButton(
                                child: Text("Quit"),
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text("Quit"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEF4135),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              feedback,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            if (showNextButton) ...[
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: nextQuestion,
                      child: Text("Next"),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
