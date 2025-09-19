import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:picksapart/core/constant/util.dart';

// Light Theme with custom text styles
ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: mintGreen,
  brightness: Brightness.light,
  primarySwatch: Colors.blue,
  textTheme: TextTheme(
    bodyLarge: GoogleFonts.rubik(
        fontWeight: FontWeight.w400, fontSize: 24, color: white, height: 0),
    bodyMedium: GoogleFonts.rubik(
        fontWeight: FontWeight.w400, fontSize: 14, color: white, height: 0),
    bodySmall: GoogleFonts.rubik(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: appTheme,
    ),
    titleMedium: GoogleFonts.roboto(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: primaryColor,
    ),
    titleLarge: GoogleFonts.rubik(
        fontWeight: FontWeight.w400,
        fontSize: 32,
        color: primaryColor,
        height: 1),
    titleSmall: GoogleFonts.rubik(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: primaryColor,
    ),
    labelMedium: GoogleFonts.rubik(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: white,
    ),
    labelLarge: GoogleFonts.montserrat(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: primaryColor,
    ),
    labelSmall: GoogleFonts.rubik(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: primaryColor,
    ),
    displayLarge: GoogleFonts.rubik(
      fontWeight: FontWeight.w500,
      fontSize: 32,
      color: primaryColor,
    ),
    displayMedium: GoogleFonts.rubik(
      fontWeight: FontWeight.w500,
      fontSize: 20,
      color: appTheme,
    ),
    displaySmall: GoogleFonts.rubik(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: blackTextColor,
    ),
    headlineMedium: GoogleFonts.montserrat(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: primaryColor,
    ),
  ),
);

// Dark Theme
ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.blueGrey,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
  ),
);
