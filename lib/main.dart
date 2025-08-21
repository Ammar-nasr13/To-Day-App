import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'Screens/Sign_in_up_pages/signup_page.dart';
import 'Screens/Tasks_Screen/tasks_screen.dart';
import 'Screens/welcome_screen.dart';
import 'Screens/Sign_in_up_pages/sinin_page.dart';
import 'Models/task_data.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(TodayDoApp());
}

class TodayDoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // All elements can access the data from the TaskData class
      create: (context) => TaskData(), // list<Task> is a list of tasks
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'To-day-Do',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: WelcomeScreen.screenRoute,
        routes: {
          WelcomeScreen.screenRoute: (context) => WelcomeScreen(),
          Signinpage.screenRoute: (context) => Signinpage(),
          Signuppage.screenRoute: (context) => Signuppage(),
          Tasksscreen.screenRoute: (context) => Tasksscreen(),
        },
      ),
    );
  }
}
