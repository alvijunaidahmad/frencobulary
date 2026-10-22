import 'package:flutter/material.dart';

class AlphabetFlashcardsScreen extends StatefulWidget {
  @override
  _AlphabetFlashcardsScreenState createState() =>
      _AlphabetFlashcardsScreenState();
}

class _AlphabetFlashcardsScreenState extends State<AlphabetFlashcardsScreen> {
  final List<Map<String, String>> alphabets = [
    {"letter": "A", "french": "a", "english": "(ah)"},
    {"letter": "B", "french": "bé", "english": "(bay)"},
    {"letter": "C", "french": "cé", "english": "(say)"},
    {"letter": "D", "french": "dé", "english": "(day)"},
    {"letter": "E", "french": "e", "english": "(uh)"},
    {"letter": "F", "french": "effe", "english": "(ef)"},
    {"letter": "G", "french": "gé", "english": "(zhay)"},
    {"letter": "H", "french": "ache", "english": "(ahsh)"},
    {"letter": "I", "french": "i", "english": "(ee)"},
    {"letter": "J", "french": "ji", "english": "(zhee)"},
    {"letter": "K", "french": "ka", "english": "(kah)"},
    {"letter": "L", "french": "elle", "english": "(el)"},
    {"letter": "M", "french": "emme", "english": "(em)"},
    {"letter": "N", "french": "enne", "english": "(en)"},
    {"letter": "O", "french": "o", "english": "(oh)"},
    {"letter": "P", "french": "pé", "english": "(pay)"},
    {"letter": "Q", "french": "ku", "english": "(koo)"},
    {"letter": "R", "french": "erre", "english": "(air)"},
    {"letter": "S", "french": "esse", "english": "(es)"},
    {"letter": "T", "french": "té", "english": "(tay)"},
    {"letter": "U", "french": "u", "english": "(oo)"},
    {"letter": "V", "french": "vé", "english": "(vay)"},
    {"letter": "W", "french": "double vé", "english": "(doo‑bluh vay)"}, // ✅ split neatly
    {"letter": "X", "french": "ix", "english": "(eeks)"},
    {"letter": "Y", "french": "i grec", "english": "(ee grek)"},
    {"letter": "Z", "french": "zède", "english": "(zed)"},
  ];

  int currentIndex = 0;

  void nextCard() {
    setState(() {
      currentIndex = (currentIndex + 1) % alphabets.length;
    });
  }

  void previousCard() {
    setState(() {
      currentIndex = currentIndex > 0 ? currentIndex - 1 : alphabets.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentCard = alphabets[currentIndex];
    final Color flagBlue = const Color(0xFF0055A4);
    final Color flagRed = const Color(0xFFEF4135);

    return Scaffold(
      appBar: AppBar(title: Text("Practice French Alphabet", style: TextStyle(fontSize: 18))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentCard["letter"]!,
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: flagBlue,
                ),
              ),
              SizedBox(height: 20),
              Text(
                currentCard["french"]!,
                style: TextStyle(
                  fontSize: 28,
                  color: flagRed,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                currentCard["english"]!,
                style: TextStyle(
                  fontSize: 24,
                  color: flagRed,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: previousCard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: flagBlue,
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text("Previous", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: nextCard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: flagBlue,
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text("Next", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
