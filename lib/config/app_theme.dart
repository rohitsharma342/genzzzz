import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Enhanced Dark Color Palette with Red Theme
  static const Color primaryColor = Color(0xFF000000);
  static const Color secondaryColor = Color(0xFFFF1744); // Vibrant red
  static const Color accentColor = Color(0xFFD32F2F); // Material red
  static const Color tertiaryColor = Color(0xFFB71C1C); // Dark red accent
  static const Color backgroundColor = Color(0xFF0A0A0A); // Deeper black
  static const Color surfaceColor = Color(0xFF1A1A1A); // Darker surface
  static const Color cardColor = Color(0xFF2A2A2A); // Elevated card color
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color errorColor = Color(0xFFFF4444);
  static const Color successColor = Color(0xFFFF1744);
  static const Color warningColor = Color(0xFFFF5722);
  
  // Red Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFFFF1744),
    Color(0xFFD32F2F),
    Color(0xFFB71C1C),
  ];
  
  static const List<Color> backgroundGradient = [
    Color(0xFF0A0A0A),
    Color(0xFF1A1A1A),
    Color(0xFF0F0F0F),
  ];
  
  static const List<Color> cardGradient = [
    Color(0xFF2A2A2A),
    Color(0xFF1F1F1F),
  ];

  // Red accent gradients
  static const List<Color> redAccentGradient = [
    Color(0xFFFF1744),
    Color(0xFFD32F2F),
  ];

  static const List<Color> lightRedGradient = [
    Color(0xFFEF5350),
    Color(0xFFD32F2F),
  ];

  // Dark red gradients
  static const List<Color> darkRedGradient = [
    Color(0xFFB71C1C),
    Color(0xFF8E0000),
  ];

  static const List<Color> crimsonGradient = [
    Color(0xFFDC143C),
    Color(0xFFB71C1C),
  ];

  // Legacy yellow gradients (preserved for backward compatibility)
  static const List<Color> yellowAccentGradient = [
    Color(0xFFFFD600),
    Color(0xFFFFAB00),
  ];

  static const List<Color> lightYellowGradient = [
    Color(0xFFFFF176),
    Color(0xFFFFC107),
  ];

  // Legacy green gradients (preserved for backward compatibility)
  static const List<Color> greenAccentGradient = [
    Color(0xFF00E676),
    Color(0xFF00C853),
  ];

  static const List<Color> lightGreenGradient = [
    Color(0xFF81C784),
    Color(0xFF4CAF50),
  ];

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: const ColorScheme.dark(
        primary: secondaryColor,
        secondary: accentColor,
        tertiary: tertiaryColor,
        surface: surfaceColor,
        error: errorColor,
        background: backgroundColor,
        onPrimary: primaryColor,
        onSecondary: primaryColor,
        onSurface: textPrimary,
        onBackground: textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            color: textPrimary,
            fontSize: 36,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
          ),
          displayMedium: TextStyle(
            color: textPrimary,
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
          ),
          displaySmall: TextStyle(
            color: textPrimary,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          headlineMedium: TextStyle(
            color: textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
          headlineSmall: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
          ),
          titleLarge: TextStyle(
            color: textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
          ),
          titleMedium: TextStyle(
            color: textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
          ),
          bodyLarge: TextStyle(
            color: textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
          bodyMedium: TextStyle(
            color: textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.25,
          ),
          bodySmall: TextStyle(
            color: textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.4,
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: textPrimary),
        titleTextStyle: GoogleFonts.inter(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.15,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        margin: const EdgeInsets.all(8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: cardColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: secondaryColor,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: errorColor,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: errorColor,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        hintStyle: const TextStyle(
          color: textSecondary,
          fontWeight: FontWeight.w400,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: secondaryColor,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: cardColor,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(
        color: textSecondary,
        size: 24,
      ),
      primaryIconTheme: const IconThemeData(
        color: secondaryColor,
        size: 24,
      ),
    );
  }
  
  // Gradient Decorations
  static BoxDecoration get primaryGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: primaryGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );
  
  static BoxDecoration get backgroundGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: backgroundGradient,
    ),
  );
  
  static BoxDecoration get cardGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: cardGradient,
    ),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(
      color: cardColor.withOpacity(0.3),
      width: 1,
    ),
  );

  // Red-themed gradient decorations
  static BoxDecoration get redAccentGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: redAccentGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  static BoxDecoration get lightRedGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: lightRedGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  static BoxDecoration get darkRedGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: darkRedGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  static BoxDecoration get crimsonGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: crimsonGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  // Legacy yellow-themed gradient decorations (preserved)
  static BoxDecoration get yellowAccentGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: yellowAccentGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  static BoxDecoration get lightYellowGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: lightYellowGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  // Legacy green-themed gradient decorations (preserved)
  static BoxDecoration get greenAccentGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: greenAccentGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );

  static BoxDecoration get lightGreenGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: lightGreenGradient,
    ),
    borderRadius: BorderRadius.circular(20),
  );
  
  // Glass Morphism Effect with red tint
  static BoxDecoration get glassMorphismDecoration => BoxDecoration(
    color: surfaceColor.withOpacity(0.1),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(
      color: secondaryColor.withOpacity(0.1),
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  );
  
  // Neumorphism Effect
  static BoxDecoration get neumorphismDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.5),
        offset: const Offset(8, 8),
        blurRadius: 16,
      ),
      BoxShadow(
        color: secondaryColor.withOpacity(0.05),
        offset: const Offset(-8, -8),
        blurRadius: 16,
      ),
    ],
  );

  // Red-themed neumorphism
  static BoxDecoration get redNeumorphismDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.5),
        offset: const Offset(8, 8),
        blurRadius: 16,
      ),
      BoxShadow(
        color: secondaryColor.withOpacity(0.1),
        offset: const Offset(-8, -8),
        blurRadius: 16,
      ),
    ],
  );

  // Red glow effect
  static BoxDecoration get redGlowDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: secondaryColor.withOpacity(0.3),
        blurRadius: 20,
        spreadRadius: 2,
        offset: const Offset(0, 0),
      ),
    ],
  );

  // Dark red glow effect
  static BoxDecoration get darkRedGlowDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: tertiaryColor.withOpacity(0.4),
        blurRadius: 25,
        spreadRadius: 3,
        offset: const Offset(0, 0),
      ),
    ],
  );

  // Crimson glow effect
  static BoxDecoration get crimsonGlowDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Color(0xFFDC143C).withOpacity(0.35),
        blurRadius: 22,
        spreadRadius: 2,
        offset: const Offset(0, 0),
      ),
    ],
  );

  // Legacy yellow-themed neumorphism (preserved)
  static BoxDecoration get yellowNeumorphismDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.5),
        offset: const Offset(8, 8),
        blurRadius: 16,
      ),
      BoxShadow(
        color: Color(0xFFFFD600).withOpacity(0.1),
        offset: const Offset(-8, -8),
        blurRadius: 16,
      ),
    ],
  );

  // Legacy yellow glow effect (preserved)
  static BoxDecoration get yellowGlowDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Color(0xFFFFD600).withOpacity(0.3),
        blurRadius: 20,
        spreadRadius: 2,
        offset: const Offset(0, 0),
      ),
    ],
  );

  // Legacy green-themed neumorphism (preserved)
  static BoxDecoration get greenNeumorphismDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.5),
        offset: const Offset(8, 8),
        blurRadius: 16,
      ),
      BoxShadow(
        color: Color(0xFF00E676).withOpacity(0.1),
        offset: const Offset(-8, -8),
        blurRadius: 16,
      ),
    ],
  );

  // Legacy green glow effect (preserved)
  static BoxDecoration get greenGlowDecoration => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Color(0xFF00E676).withOpacity(0.3),
        blurRadius: 20,
        spreadRadius: 2,
        offset: const Offset(0, 0),
      ),
    ],
  );
}