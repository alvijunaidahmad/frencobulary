import 'package:flutter/material.dart';

class CustomVocabScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Vocabulary')),
      body: Center(
        child: Text(
          'Add your own vocabulary here...',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
