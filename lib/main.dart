import 'package:flutter/material.dart';

import 'screens/Homescreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  bool darkMode = false;

  String currency = "€";

  void toggleTheme(bool value) {
    setState(() {
      darkMode = value;
    });
  }

  void changeCurrency(String value) {
    setState(() {
      currency = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData.light(),

      darkTheme: ThemeData.dark(),

      home: HomeScreen(
        currency: currency,
        darkMode: darkMode,
        toggleTheme: toggleTheme,
        changeCurrency: changeCurrency,
      ),
    );
  }
}