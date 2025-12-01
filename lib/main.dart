import 'package:flutter/material.dart';
import 'package:budgetin_app/screen/features/splash.dart';
import 'package:budgetin_app/screen/features/navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BudgetIn App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      // Halaman pertama adalah Splash Screen
      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/main': (context) => const Navbar(),
        '/home': (context) => const Navbar(), // Tambahkan route ini
      },
    );
  }
}