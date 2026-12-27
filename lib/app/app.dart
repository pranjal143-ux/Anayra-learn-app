import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class AnayraApp extends StatelessWidget {
  const AnayraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: "Anayra's Grade 1 Adventure",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
    home: const HomeScreen(),
  );
}
