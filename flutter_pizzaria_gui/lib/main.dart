import 'package:flutter/material.dart';
import 'view/login_page.dart';

void main() {
  runApp(MaterialApp(
    home: LoginPage(), 
    debugShowCheckedModeBanner: false,
    title: "Pizzarias Premiadas",
    theme: ThemeData(
      primaryColor: const Color(0xFFCD212A), 
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: const Color(0xFFCD212A),
        secondary: const Color(0xFF008C45), 
      ),
      scaffoldBackgroundColor: const Color(0xFFF4F8F1), 
    ),
  ));
}