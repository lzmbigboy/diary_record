import 'package:flutter/material.dart';
import 'pages/year_page.dart';
import 'pages/month_page.dart';
import 'pages/week_page.dart';
import 'pages/day_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Diary App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      initialRoute: '/year',
      routes: {
        '/year': (context) => const YearPage(),
        '/month': (context) => const MonthPage(),
        '/week': (context) => const WeekPage(),
        '/day': (context) => const DayPage(),
      },
    );
  }
}
