import 'package:flutter/material.dart';
import 'alphabet_flashcards.dart';
import 'custom_vocab.dart';

class VocabularyMenuScreen extends StatelessWidget {
  final Color flagBlue = const Color(0xFF0055A4); // flag blue

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Vocabulary Section")),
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
                child: Text("Learn / Practice Alphabets",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CustomVocabScreen()),
                ),
                child: Text("Vocabulary",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
            ],
          ),
        ),
      ),
    );
  }
}
