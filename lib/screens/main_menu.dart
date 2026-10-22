import 'package:flutter/material.dart';
import 'numbers_quiz_screen.dart';
import 'months_screen.dart';
import 'colors_quiz_screen.dart';
import 'number_quiz_menu.dart';
import '../widgets/flag_appbar.dart'; // import the custom AppBar
import 'weekdays_screen.dart';
import 'seasons_quiz_screen.dart';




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
                  MaterialPageRoute(builder: (_) => ColorsQuizScreen()),
                ),
                child: Text('Colours (Les couleurs)', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NumberQuizMenuScreen()),
                ),
                child: Text('Numbers (Les nombres)', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
              ),
              SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: flagBlue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SeasonsQuizScreen()),
                ),
                child: Text('Seasons (Les saisons)', // to be used later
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
