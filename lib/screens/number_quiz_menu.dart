import 'package:flutter/material.dart';
import 'numbers_quiz_screen.dart';

class NumberQuizMenuScreen extends StatelessWidget {
  final Color flagBlue = const Color(0xFF0055A4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Quiz"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NumbersQuizScreen(),
                ),
              ),
              child: const Text(
                "Numbers 1 - 10",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Numbers 11-20 Quiz Coming Soon'),
                  ),
                );
              },
              child: const Text(
                "Numbers 11 - 20",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Numbers 21-69 Quiz Coming Soon'),
                  ),
                );
              },
              child: const Text(
                "Numbers 21 - 69",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Numbers 70-79 Quiz Coming Soon'),
                  ),
                );
              },
              child: const Text(
                "Numbers 70 - 79",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Numbers 80-99 Quiz Coming Soon'),
                  ),
                );
              },
              child: const Text(
                "Numbers 80 - 99",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: flagBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Mixed Numbers Quiz Coming Soon'),
                  ),
                );
              },
              child: const Text(
                "Mixed Number Quiz",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}