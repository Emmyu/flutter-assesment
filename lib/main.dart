import 'package:flutter/material.dart';
import 'package:medcare_hub/screens/dashboard_screen.dart';

void main() {
  runApp(const MedCareApp());
}

class MedCareApp extends StatelessWidget {
  const MedCareApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedCare Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        fontFamily: 'PublicSans',
        scaffoldBackgroundColor: const Color(0xff0A61B4),
      ),
      home: const DashboardScreen(),
    );
  }
}
