import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarun_portfolio/components/color.dart';

// Simple
TextStyle headlineTextStyle = GoogleFonts.montserrat(
  textStyle: const TextStyle(
    fontSize: 26,
    color: textPrimary,
    letterSpacing: 1.5,
    fontWeight: FontWeight.w300,
  ),
);

TextStyle headlineSecondaryTextStyle = GoogleFonts.montserrat(
  textStyle: const TextStyle(
    fontSize: 20,
    color: textPrimary,
    fontWeight: FontWeight.w300,
  ),
);

TextStyle subtitleTextStyle = GoogleFonts.openSans(
  textStyle: const TextStyle(
    fontSize: 14,
    color: textSecondary,
    letterSpacing: 1,
  ),
);

TextStyle bodyTextStyle = GoogleFonts.openSans(
  textStyle: const TextStyle(fontSize: 14, color: textPrimary),
);

TextStyle buttonTextStyle = GoogleFonts.montserrat(
  textStyle: const TextStyle(
    fontSize: 14,
    color: textPrimary,
    letterSpacing: 1,
  ),
);

TextStyle logoTextStyle = GoogleFonts.montserrat(
  textStyle: const TextStyle(
    fontSize: 30,
    color: textPrimary,
    letterSpacing: 3,
    fontWeight: FontWeight.w500,
  ),
);

TextStyle tagTextStyle = GoogleFonts.openSans(
  textStyle: const TextStyle(fontSize: 14, color: Colors.white),
);

/// Loads the bundled fonts before the first frame, so text is never laid out
/// with a fallback font. Reading each style is what starts its font loading.
Future<void> loadFonts() async {
  try {
    await GoogleFonts.pendingFonts([
      headlineTextStyle,
      headlineSecondaryTextStyle,
      subtitleTextStyle,
      bodyTextStyle,
      buttonTextStyle,
      logoTextStyle,
      tagTextStyle,
      GoogleFonts.fraunces(fontWeight: FontWeight.w900),
      GoogleFonts.fraunces(fontWeight: FontWeight.w500),
    ]).timeout(const Duration(seconds: 5));
  } catch (_) {
    // Start anyway; the fallback font is better than a blank page.
  }
}
