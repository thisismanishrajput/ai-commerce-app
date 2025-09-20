import 'package:flutter/material.dart';

class ColorConst {
  ColorConst._();

  // Primary Colors - Modern Purple/Blue gradient theme
  static const Color colorPrimary = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF5A4FCF);
  static const Color primaryLight = Color(0xFF8B7EE8);
  static const Color primaryAccent = Color(0xFF74B9FF);

  // Secondary Colors
  static const Color secondary = Color(0xFF00CEC9);
  static const Color secondaryLight = Color(0xFF55EAE6);
  static const Color secondaryDark = Color(0xFF00B894);

  // Background Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color surfaceColor = Color(0xFFF1F3F4);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textLight = Color(0xFF9B9B9B);
  static const Color textHint = Color(0xFFB2BEC3);

  // Accent Colors
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFDAB3D);
  static const Color error = Color(0xFFE17055);
  static const Color info = Color(0xFF74B9FF);

  // Price and Shopping Colors
  static const Color priceColor = Color(0xFF00B894);
  static const Color discountColor = Color(0xFFE17055);
  static const Color originalPriceColor = Color(0xFF9B9B9B);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF6C5CE7);
  static const Color buttonSecondary = Color(0xFF74B9FF);
  static const Color buttonDisabled = Color(0xFFDDD6FE);

  // Border and Divider Colors
  static const Color borderColor = Color(0xFFE1E5E9);
  static const Color dividerColor = Color(0xFFEEEEEE);

  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);

  // Gradient Colors
  static const Gradient primaryGradient = LinearGradient(
    colors: [colorPrimary, primaryAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const Gradient shimmerGradient = LinearGradient(
    colors: [
      Color(0xFFEEEEEE),
      Color(0xFFF5F5F5),
      Color(0xFFEEEEEE),
    ],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
  );
}