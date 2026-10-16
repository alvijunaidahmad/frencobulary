import 'package:flutter/material.dart';
import 'dart:math';

class WeekdaysScreen extends StatefulWidget {
  @override
  _WeekdaysScreenState createState() => _WeekdaysScreenState();
}

class _WeekdaysScreenState extends State<WeekdaysScreen> {
  final Map<String, String> weekDays = {
    "Monday": "lundi",
    "Tuesday": "mardi",
    "Wednesday": "mercredi",
    "Thursday": "jeudi",
    "Friday": "vendredi",
    "Saturday": "samedi",
    "Sunday": "dimanche"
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
    questions = weekDays.entries.toList()..shuffle(Random());
  }

  void checkAnswer() {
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
              onPressed: () => Navigator.pop(context), // continue
              child: Text("Continue"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to submenu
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
        showNextButton = true; // wait for Next
      });
    } else {
      attempts++;
      if (attempts < 3) {
        setState(() {
          feedback = "❌ Incorrect. Try again (${3 - attempts} attempts left).";
        });
      } else {
        setState(() {
          feedback = "❌ Incorrect.\nCorrect answer: $correctAnswer";
          showNextButton = true; // wait for Next
        });
      }
    }
  }

  void nextQuestion() {
    attempts = 0;
    showNextButton = false;
    feedback = "";
    answerController.clear(); // clear only when moving to next question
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
                  : "Your score: $score/${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to submenu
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
      appBar: AppBar(title: Text("French Weekdays Quiz")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Q${currentIndex + 1}: What is the French word for '${questions[currentIndex].key}'?",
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
                    onPressed: showNextButton ? null : checkAnswer, // disable when Next is showing
                    child: Text("Submit"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // quit directly
                    },
                    child: Text("Quit"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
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
                  /* SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // quit directly
                      },
                      child: Text("Quit"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    ),
                  ),*/
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

