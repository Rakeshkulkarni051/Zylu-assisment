import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'views/Splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zylu HR',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/employees': (context) =>
            const Scaffold(body: Center(child: Text('Employees Coming Soon'))),
      },
    );
  }
}
