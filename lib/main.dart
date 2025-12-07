import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swati Portfolio',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        // ------------------------ COLOR SCHEME ------------------------
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3F51B5),
          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor: const Color(0xFFF8FAFF),

        // ------------------------ TEXT THEME ------------------------
        textTheme: GoogleFonts.poppinsTextTheme().copyWith(
          titleLarge: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E2E48),
          ),
          headlineMedium: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
          ),
          bodyMedium: const TextStyle(
            fontSize: 14,
            height: 1.5,
            color: Color(0xFF4A4A68),
          ),
          bodySmall: const TextStyle(
            fontSize: 13,
            color: Color(0xFF3F51B5),
            fontWeight: FontWeight.w500,
          ),
        ),

        // ------------------------ CARD THEME (UNCHANGED) ------------------------
        cardTheme: CardThemeData(
          elevation: 8,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        // ------------------------ APPBAR THEME ------------------------
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white.withValues(alpha: 0.95),
          foregroundColor: Colors.indigo,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.indigo,
          ),
          surfaceTintColor: Colors.transparent,
        ),

        // ------------------------ BUTTON THEME ------------------------
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo.shade600,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            elevation: 6,
            shadowColor: Colors.indigoAccent.withValues(alpha: 0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              letterSpacing: 0.5,
            ),
          ),
        ),

        // ------------------------ FLOATING ACTION BUTTON ------------------------
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.indigo.shade500.withValues(alpha: 0.95),
          elevation: 6,
          highlightElevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      // ------------------------ RESPONSIVE FRAMEWORK ------------------------
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: ClampingScrollWrapper.builder(context, child!),
        breakpoints: const [
          Breakpoint(start: 0, end: 450, name: MOBILE),
          Breakpoint(start: 451, end: 800, name: TABLET),
          Breakpoint(start: 801, end: 1920, name: DESKTOP),
          Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
      ),

      home: const HomeScreen(),
    );
  }
}
