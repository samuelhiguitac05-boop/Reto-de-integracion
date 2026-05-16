import 'package:flutter/material.dart';
import 'pages/home_screen.dart';

void main() {
  runApp(const CarTradeApp());
}

class CarTradeApp extends StatelessWidget {
  const CarTradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CarTrade',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        scaffoldBackgroundColor: const Color(0xFFF4F7FA),
      ),
      home: const HomeScreen(),
    );
  }
}
