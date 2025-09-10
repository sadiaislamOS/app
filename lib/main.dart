import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/signin_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/todos_screen.dart';
import 'screens/profile_screen.dart';  
import 'package:supabase_flutter/supabase_flutter.dart';

void main()async {

  await Supabase.initialize(
    anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Impvc29scXZ6cWZ6ZXpvYmhlZW12Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcxNzY3MjgsImV4cCI6MjA3Mjc1MjcyOH0.TSOv0pRMoKX67Z1Pmn7VoBIh8EKa9iKrQJ9IZXJL8Tc" ,
    url:"https://josolqvzqfzezobheemv.supabase.co" ,
    );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/todos': (context) => const TodosScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
