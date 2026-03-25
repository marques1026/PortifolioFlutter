
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class Cores {
  static const fundo = Color(0xFF0A0E1A);

  // Fundo dos cards 
  static const fundoCard = Color(0xFF111827);

  static const fundoSecundario = Color(0xFF0F172A);

  static const roxo = Color(0xFF7C3AED);
  static const roxoClaro = Color(0xFF9D5CF6);

  static const ciano = Color(0xFF06B6D4);
  static const cianoClaro = Color(0xFF22D3EE);

  static const branco = Color(0xFFF1F5F9);
  static const brancoOpaco = Color(0xFFCBD5E1);

  static const borda = Color(0xFF1E293B);

  static const gradientePrincipal = LinearGradient(
    colors: [roxo, ciano],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradienteFundo = LinearGradient(
    colors: [Color(0xFF1E1B4B), Color(0xFF0A0E1A), Color(0xFF0C1A2E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const gradienteCard = LinearGradient(
    colors: [Color(0xFF1E1040), Color(0xFF0F1628)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}


ThemeData get temaDoApp {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Cores.fundo,

    textTheme: GoogleFonts.soraTextTheme().copyWith(
      displayLarge: GoogleFonts.sora(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: Cores.branco,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.sora(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Cores.branco,
        letterSpacing: -0.3,
      ),
      bodyLarge: GoogleFonts.sora(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: Cores.brancoOpaco,
        height: 1.6,
      ),
      bodyMedium: GoogleFonts.sora(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Cores.brancoOpaco,
      ),
      labelLarge: GoogleFonts.sora(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Cores.ciano,
        letterSpacing: 1.2,
      ),
    ),

    colorScheme: const ColorScheme.dark(
      primary: Cores.roxo,
      secondary: Cores.ciano,
      surface: Cores.fundoCard,
    ),

    // Barra de navegação inferior
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Cores.fundoCard,
      indicatorColor: Cores.roxo.withOpacity(0.2),
      labelTextStyle: WidgetStateProperty.all(
        GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w500),
      ),
    ),
  );
}