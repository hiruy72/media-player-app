import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static const Color bgDeep = Color(0xFF0A0A0A);
  static const Color surfaceGlass = Color(0x1AFFFFFF);
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentMagenta = Color(0xFFE879F9);

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentPurple,
        brightness: Brightness.dark,
        surface: const Color(0xFF121212),
        primary: accentBlue,
        secondary: accentMagenta,
      ),
      scaffoldBackgroundColor: bgDeep,
      splashFactory: InkSparkle.splashFactory,
    );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF161616),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: accentBlue.withValues(alpha: 0.25),
        backgroundColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
      sliderTheme: base.sliderTheme.copyWith(
        activeTrackColor: accentBlue,
        inactiveTrackColor: Colors.white24,
        thumbColor: Colors.white,
        overlayColor: accentBlue.withValues(alpha: 0.2),
      ),
    );
  }

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [accentPurple, accentBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static RadialGradient playerGlow = RadialGradient(
    colors: [
      accentPurple.withValues(alpha: 0.35),
      bgDeep,
    ],
    radius: 0.95,
    center: Alignment.topCenter,
  );
}
