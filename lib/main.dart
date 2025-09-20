import 'dart:async';
import 'package:flutter/material.dart';
import 'core/initialize_app.dart';

Future<void> main() async {
  runZonedGuarded(() async {
      WidgetsFlutterBinding.ensureInitialized();
      WidgetsFlutterBinding.ensureInitialized();
      await initializeApp();
    },
    handleCrashErrors,
  );
}
