import 'package:flutter/material.dart';
import 'alphabet_flashcards.dart';


class VocabularyMenuScreen extends StatelessWidget {
  final Color flagBlue = const Color(0xFF0055A4); // flag blue

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Vocabulary Learn / Practice")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AlphabetFlashcardsScreen()),
                ),
                child: Text("Alphabets (L'alphabet)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Weekdays (Les jours de la semaine)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Months (Les mois de l'année)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Colours (Les couleurs)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Numbers (Les nombres)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Seasons (Les saisons)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Coming Soon"),
                    ),
                  );
                },
                child: Text("Vocabulary (Le vocabulaire)",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
            ],
          ),
        ),
      ),
    );
  }
}
