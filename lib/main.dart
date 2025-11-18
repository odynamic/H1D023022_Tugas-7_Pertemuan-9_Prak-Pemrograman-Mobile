import 'package:flutter/material.dart';
import 'splash_page.dart';
import 'login_page.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'about_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color primaryRuby = Color(0xFFE0115F);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'H1D023022_BudgetTracker',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: primaryRuby,
        hintColor: primaryRuby,
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryRuby,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        colorScheme: ColorScheme.light(
          primary: primaryRuby,
          secondary: primaryRuby.withOpacity(0.8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryRuby,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      
      initialRoute: '/splash', 
      routes: {
        '/splash': (context) => const SplashPage(),
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}