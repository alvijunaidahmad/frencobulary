import 'package:flutter/material.dart';

class FlagAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const FlagAppBar({required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: Color(0xFF0055A4), // flag blue
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.white, // white background
      iconTheme: IconThemeData(color: Color(0xFF0055A4)), // flag blue icons
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(2.0),
        child: Container(
          color: Color(0xFFEF4135), // flag red underline
          height: 2.0,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
