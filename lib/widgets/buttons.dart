import 'package:flutter/material.dart';

// sign in and sing up buttons

class Buttons extends StatelessWidget {
  const Buttons({
    super.key,
    required this.color,
    required this.title,
    required this.onPressed,
  });
  final Color color;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      //vertical space between buttons
      padding: const EdgeInsets.symmetric(vertical: 5),

      //shape of button
      child: Material(
        elevation: 3,
        color: color,
        borderRadius: BorderRadius.circular(10),
        //button
        child: MaterialButton(
          onPressed: onPressed,
          minWidth: 180,
          height: 42,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
