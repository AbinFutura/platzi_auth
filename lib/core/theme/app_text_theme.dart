import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {

  static TextTheme lightTextTheme =
      TextTheme(

    headlineLarge:
        GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),

    bodyMedium:
        GoogleFonts.poppins(
      fontSize: 14,
    ),
  );
}