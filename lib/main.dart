import 'package:flutter/material.dart';
import 'features/authentication/login_screen.dart';

void main() {

  runApp(const ApneDoctorsApp());
}

class ApneDoctorsApp extends StatelessWidget {
  const ApneDoctorsApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'ApneDoctors',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: const LoginScreen(),
    );
  }
}