import 'dart:math';
import 'package:flutter/material.dart';

class WeekdaysQuizPage extends StatefulWidget {
  @override
  _WeekdaysQuizPageState createState() => _WeekdaysQuizPageState();
}

class _WeekdaysQuizPageState extends State<WeekdaysQuizPage> {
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
                Navigator.pop(context);
                Navigator.pop(context); // exit quiz page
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
        nextQuestion();
      });
    } else {
      attempts++;
      if (attempts < 3) {
        setState(() {
          feedback = "❌ Incorrect. Try again (${3 - attempts} attempts left).";
        });
      } else {
        setState(() {
          feedback = "❌ Incorrect. Correct answer: $correctAnswer";
          nextQuestion();
        });
      }
    }
    answerController.clear();
  }

  void nextQuestion() {
    attempts = 0;
    if (currentIndex < questions.length - 1) {
      currentIndex++;
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Quiz Complete"),
          content: Text("Your score: $score/${questions.length}"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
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
      appBar: AppBar(title: Text("French Weekdays Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Q${currentIndex + 1}: What is the French word for '${questions[currentIndex].key}'?",
              style: TextStyle(fontSize: 18),
            ),
            TextField(
              controller: answerController,
              decoration: InputDecoration(labelText: "Type your answer"),
              onSubmitted: (_) => checkAnswer(),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: checkAnswer,
              child: Text("Submit"),
            ),
            SizedBox(height: 20),
            Text(feedback, style: TextStyle(fontSize: 16)),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                answerController.text = "quit";
                checkAnswer();
              },
              child: Text("Quit"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
