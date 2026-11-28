import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await GoogleFonts.pendingFonts([
      GoogleFonts.montserrat(fontWeight: FontWeight.w400),
      GoogleFonts.montserrat(fontWeight: FontWeight.w600),
      GoogleFonts.montserrat(fontWeight: FontWeight.w700),
      GoogleFonts.montserrat(fontWeight: FontWeight.w800),
      GoogleFonts.montserrat(fontWeight: FontWeight.w900),
      GoogleFonts.inter(fontWeight: FontWeight.w400),
      GoogleFonts.inter(fontWeight: FontWeight.w500),
      GoogleFonts.inter(fontWeight: FontWeight.w600),
      GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
      ),
      GoogleFonts.inter(fontWeight: FontWeight.w700),
      GoogleFonts.inter(fontWeight: FontWeight.w800),
    ]).timeout(const Duration(seconds: 5));
  } catch (_) {
    // Continue app startup if fonts fail to load.
  }
}
