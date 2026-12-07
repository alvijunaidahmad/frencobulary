import 'dart:async';
import 'package:flutter/material.dart';
import 'screens/main_menu.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/vocabulary_menu.dart';
import 'screens/game_menu.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // ⬅️ use generated options
  );
  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 🔵⚪🔴 Global AppBar theme
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFFFFFFF), // Flag White
          titleTextStyle: TextStyle(
            color: Color(0xFF0055A4), // flag blue text
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(
            color: Color(0xFF0055A4), // flag blue back arrow/icons
          ),
        ),

        // keep your button theme here
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 16),
            elevation: 6,
          ).copyWith(
            elevation: MaterialStateProperty.resolveWith<double>(
                  (states) => states.contains(MaterialState.pressed) ? 2 : 6,
            ),
          ),
        ),
      ),
      home: SplashScreen(),
    );
  }
}


// Splash Screen
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(   // fills the whole screen
        child: Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,   // scales to cover entire screen
        ),
      ),
    );
  }
}

class AnimatedButton extends StatefulWidget {
  final Color color;
  final Widget child;
  final VoidCallback onPressed;

  const AnimatedButton({
    required this.color,
    required this.child,
    required this.onPressed,
  });

  @override
  _AnimatedButtonState createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.95), // shrink slightly
      onTapUp: (_) => setState(() => _scale = 1.0),    // back to normal
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: Duration(milliseconds: 150),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: widget.onPressed,
          child: widget.child,
        ),
      ),
    );
  }
}

// Home Screen with bilingual welcome + buttons
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeEnglish;
  late Animation<double> _fadeFrench;
  late Animation<Offset> _slideEnglish;
  late Animation<Offset> _slideFrench;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),
    );

    _fadeEnglish = CurvedAnimation(
      parent: _controller,
      curve: Interval(0.0, 0.5, curve: Curves.easeIn),
    );
    _slideEnglish = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.0, 0.5, curve: Curves.easeOut),
    ));

    _fadeFrench = CurvedAnimation(
      parent: _controller,
      curve: Interval(0.5, 1.0, curve: Curves.easeIn),
    );
    _slideFrench = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.5, 1.0, curve: Curves.easeOut),
    ));

    // 🔴 Delay the animation start by 1 second
    Future.delayed(Duration(seconds: 2), () {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeTransition(
                opacity: _fadeEnglish,
                child: SlideTransition(
                  position: _slideEnglish,
                  child: Text(
                    'Welcome to Frencobulary',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0055A4), // flag blue text
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 16),
              FadeTransition(
                opacity: _fadeFrench,
                child: SlideTransition(
                  position: _slideFrench,
                  child: Text(
                    'Bienvenue à Frencobulary',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFEF4135), // French flag red
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        //padding: const EdgeInsets.all(12.0),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 40), // ⬅️ increased bottom padding left, top, right, bottom
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Quiz Button
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0055A4), // flag blue text
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainMenuScreen()),
                  ); // route to main menu pags screen
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.quiz, color: Color(0xFFFFFFFF)), // Flag White
                    SizedBox(width: 8),
                    Text('Quiz', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
                  ],
                ),
              ),
            ),
            SizedBox(width: 10),

            // Vocabulary Button
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFFFFF), // Flag White
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => VocabularyMenuScreen()),
                  );
                },
                child: Text(
                  'Vocabulary',
                  style: TextStyle(color: Colors.black),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(width: 10),

            // Settings Button
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFEF4135), // French flag red
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GameMenuScreen()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.sports_esports, color: Color(0xFFFFFFFF)), // Flag White
                    SizedBox(width: 8),
                    Text('Games', style: TextStyle(color: Color(0xFFFFFFFF))), // Flag White
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Dummy Quiz Page
class QuizPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz')),
      body: Center(child: Text('This is the Quiz Page')),
    );
  }
}

// Dummy Vocabulary Page
class VocabularyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Vocabulary')),
      body: Center(child: Text('This is the Vocabulary Page')),
    );
  }
}

// Dummy Settings Page
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Center(child: Text('This is the Settings Page')),
    );
  }
}


