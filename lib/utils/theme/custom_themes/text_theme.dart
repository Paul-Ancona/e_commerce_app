import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TTextTheme {
  TTextTheme._();

  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: GoogleFonts.inter(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.black),
    headlineMedium: GoogleFonts.inter(fontSize: 24.0, fontWeight: FontWeight.w700, color: Colors.black),
    headlineSmall: GoogleFonts.inter(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.black),

    titleLarge: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.black),
    titleMedium: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w500, color: Colors.black),
    titleSmall: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w400, color: Colors.black),

    bodyLarge: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black),
    bodyMedium: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.normal, color: Colors.black),
    bodySmall: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black.withValues(alpha: 0.5)),

    labelLarge: GoogleFonts.inter(fontSize: 12.0, fontWeight: FontWeight.normal, color: Colors.black),
    labelMedium: GoogleFonts.inter(fontSize: 12.0, fontWeight: FontWeight.normal, color: Colors.black.withValues(alpha: 0.5)),
  );

  static TextTheme darkTextTheme = TextTheme(
    headlineLarge: GoogleFonts.inter(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white),
    headlineMedium: GoogleFonts.inter(fontSize: 24.0, fontWeight: FontWeight.w700, color: Colors.white),
    headlineSmall: GoogleFonts.inter(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.white),

    titleLarge: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.white),
    titleMedium: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w500, color: Colors.white),
    titleSmall: GoogleFonts.inter(fontSize: 16.0, fontWeight: FontWeight.w400, color: Colors.white),

    bodyLarge: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white),
    bodyMedium: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.normal, color: Colors.white),
    bodySmall: GoogleFonts.inter(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.5)),

    labelLarge: GoogleFonts.inter(fontSize: 12.0, fontWeight: FontWeight.normal, color: Colors.white),
    labelMedium: GoogleFonts.inter(fontSize: 12.0, fontWeight: FontWeight.normal, color: Colors.white.withValues(alpha: 0.5)),
  );
}
