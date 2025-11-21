import 'package:flutter/material.dart';
import 'package:f_test/home.dart';
import 'package:f_test/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 🚫 Debug 배너 제거
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const PandaSplashPage(),
        '/home': (context) => const Home(),
      },
      title: 'Panda App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
    );
  }
}
