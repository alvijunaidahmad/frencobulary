import 'package:flutter/material.dart';
import 'weekdays_screen.dart';
import 'months_screen.dart';
import 'alphabet_screen.dart';
import 'numbers_menu.dart';
import 'custom_vocab.dart'; // to be used later use for to be used button
import '../widgets/flag_appbar.dart'; // import the custom AppBar
/* import 'screens/weekdays_quiz_page.dart';*/



class MainMenuScreen extends StatelessWidget {
  final Color flagBlue = const Color(0xFF0055A4); // flag blue text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FlagAppBar(title: 'French Learning Quiz'), // ✅ use custom AppBar
      body: Center(   // centers the whole column vertically
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // shrink to fit content
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Banner text
              Text(
                'A Project by Alvi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: flagBlue,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),

              // Buttons



              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => WeekdaysScreen()),
                ),
                child: Text('Weekdays (Les jours de la semaine)',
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
                  MaterialPageRoute(builder: (_) => MonthsScreen()),
                ),
                child: Text("Months (Les mois de l'année)",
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
                child: Text('to be used', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NumbersMenu()),
                ),
                child: Text('Numbers', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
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
                child: Text('to be used', // to be used later
                    style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          'Learn French step by step!',
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            color: Color(0xFFEF4135), // French flag red
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
