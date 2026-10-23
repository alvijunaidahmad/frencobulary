import 'package:flutter/material.dart';
import 'word_match_game.dart';



class GameMenuScreen extends StatelessWidget {
  final Color flagBlue = const Color(0xFF0055A4); // flag blue

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Learning Games")),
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
                  MaterialPageRoute(builder: (_) => const WordMatchGame()),
                ),
                child: Text("Word Match",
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
                child: Text("Memory Cards",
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
                child: Text("Guess the French Word",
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
                child: Text("French Spelling Challenge",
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
                child: Text("Speed Quiz",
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
                child: Text("to be named",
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
                child: Text("to be named",
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
            ],
          ),
        ),
      ),
    );
  }
}
