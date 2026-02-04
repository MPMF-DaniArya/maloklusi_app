import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:maloklusi_app/navigation_menu.dart';

void main() {
  runApp(const GameFormApp());
}

class GameFormApp extends StatelessWidget {
  const GameFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Prediksi Kesehatan Gigi Anak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFE1F5FE),
        primaryColor: const Color(0xFF29B6F6),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF29B6F6),
          secondary: Color(0xFFFFA726),
          surface: Colors.white,
        ),
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home: const NavigationMenu(),
    );
  }
}
