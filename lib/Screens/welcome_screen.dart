import 'package:flutter/material.dart';
import '../widgets/buttons.dart';
import 'Sign_in_up_pages/signup_page.dart';
import 'Sign_in_up_pages/sinin_page.dart';

class WelcomeScreen extends StatefulWidget {
  static const String screenRoute = 'welcome_screen';
  const WelcomeScreen({super.key});
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(
                  height: 145,
                  child: Image.asset('Core/images/to-do-list.png'),
                ),
                Text(
                  "TO Day DO",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            // Sign in button
            SizedBox(height: 25),
            Buttons(
              color: Colors.teal[400]!,
              title: "Sign in",
              onPressed: () {
                Navigator.pushNamed(context, Signinpage.screenRoute);
              },
            ),

            // Sign Up button
            SizedBox(height: 25),
            Buttons(
              color: Colors.teal[400]!,
              title: "Sign Up",
              onPressed: () {
                Navigator.pushNamed(context, Signuppage.screenRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
