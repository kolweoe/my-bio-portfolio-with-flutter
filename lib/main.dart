import 'package:flutter/material.dart';
import 'screens/portfolio_page.dart';

void main() {
  runApp(const YusufPortfolioApp());
}

class YusufPortfolioApp extends StatelessWidget {
  const YusufPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF17243A);
    const cream = Color(0xFFF7F4ED);
    const orange = Color(0xFFE58B48);

    return MaterialApp(
      title: 'Yusuf | Personal Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: orange,
          brightness: Brightness.light,
          primary: navy,
          secondary: orange,
          surface: cream,
        ),
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: navy, height: 1.55),
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}
