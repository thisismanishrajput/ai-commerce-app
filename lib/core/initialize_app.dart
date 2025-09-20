import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_ecommerce/core/app.dart';
import '../services/service_locator.dart' as service_locator;

Future<void> initializeApp() async {
  setOrientation();
  await service_locator.init();
  runApp(const MyApp());
}
void handleCrashErrors(Object error, StackTrace stack) {
  debugPrint('error Title:- $error');
  debugPrintStack(stackTrace: stack);
  if (!kIsWeb) {
    // FirebaseCrashlytics.instance.recordError(
    //   error,
    //   stack,
    //   fatal: true,
    // );
  }
}
void setOrientation() {
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
}


