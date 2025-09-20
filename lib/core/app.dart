import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';

import '../features/orders/presentation/bloc/product_bloc.dart';
import '../utility/constants/color_constants.dart';
import 'router/router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Root Widget
  @override
  Widget build(BuildContext context) {
    // Set system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: ColorConst.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductBloc>(
          create: (BuildContext context) => ProductBloc(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Smart Ecommerce',
        theme: _buildAppTheme(),
        routerConfig: router,
      ),
    );
  }

  ThemeData _buildAppTheme() {
    return ThemeData(
      // Primary Theme
      primarySwatch: _createMaterialColor(ColorConst.colorPrimary),
      primaryColor: ColorConst.colorPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorConst.colorPrimary,
        primary: ColorConst.colorPrimary,
        secondary: ColorConst.secondary,
        surface: ColorConst.cardBackground,
        background: ColorConst.background,
        error: ColorConst.error,
        onPrimary: ColorConst.white,
        onSecondary: ColorConst.white,
        onSurface: ColorConst.textPrimary,
        onBackground: ColorConst.textPrimary,
        onError: ColorConst.white,
        brightness: Brightness.light,
      ),

      // Material 3
      useMaterial3: true,

      // Typography
      fontFamily: "Spartan",
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w300,
        ),
        displayMedium: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w400,
        ),
        displaySmall: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        headlineLarge: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: ColorConst.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: ColorConst.textSecondary,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: TextStyle(
          color: ColorConst.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: TextStyle(
          color: ColorConst.textLight,
          fontWeight: FontWeight.w400,
        ),
      ),

      // Scaffold
      scaffoldBackgroundColor: ColorConst.background,

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: ColorConst.colorPrimary,
        foregroundColor: ColorConst.white,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
        titleTextStyle: TextStyle(
          color: ColorConst.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: "Spartan",
        ),
        iconTheme: IconThemeData(
          color: ColorConst.white,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: ColorConst.cardBackground,
        elevation: 0,
        shadowColor: ColorConst.shadowLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(8),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorConst.buttonPrimary,
          foregroundColor: ColorConst.white,
          elevation: 0,
          shadowColor: ColorConst.shadowLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            fontFamily: "Spartan",
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ColorConst.colorPrimary,
          foregroundColor: ColorConst.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            fontFamily: "Spartan",
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorConst.colorPrimary,
          side: const BorderSide(
            color: ColorConst.colorPrimary,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            fontFamily: "Spartan",
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ColorConst.colorPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            fontFamily: "Spartan",
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorConst.colorPrimary,
        foregroundColor: ColorConst.white,
        elevation: 4,
        shape: CircleBorder(),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorConst.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.borderColor,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.borderColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.colorPrimary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.error,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.error,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: const TextStyle(
          color: ColorConst.textHint,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: const TextStyle(
          color: ColorConst.textSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ColorConst.cardBackground,
        modalBackgroundColor: ColorConst.cardBackground,
        elevation: 8,
        modalElevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: ColorConst.dividerColor,
        thickness: 1,
        space: 1,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: ColorConst.surfaceColor,
        deleteIconColor: ColorConst.textSecondary,
        disabledColor: ColorConst.buttonDisabled,
        selectedColor: ColorConst.colorPrimary,
        secondarySelectedColor: ColorConst.primaryLight,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: const TextStyle(
          color: ColorConst.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(
          color: ColorConst.white,
          fontWeight: FontWeight.w500,
        ),
        brightness: Brightness.light,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // SnackBar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ColorConst.textPrimary,
        contentTextStyle: const TextStyle(
          color: ColorConst.white,
          fontSize: 16,
          fontFamily: "Spartan",
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 4,
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorConst.colorPrimary,
        linearTrackColor: ColorConst.surfaceColor,
        circularTrackColor: ColorConst.surfaceColor,
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: ColorConst.textSecondary,
        size: 24,
      ),

      primaryIconTheme: const IconThemeData(
        color: ColorConst.white,
        size: 24,
      ),
    );
  }

  MaterialColor _createMaterialColor(Color color) {
    List strengths = <double>[.05];
    final swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }

    for (final strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}