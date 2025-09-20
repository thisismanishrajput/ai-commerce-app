import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../core/router/router.dart';
import 'common_widgets/toast_widget.dart';
import 'constants/color_constants.dart';
import 'constants/string_constants.dart';

enum ToastLevel { success, error }

class UtilityFunction {
  static UtilityFunction instance = UtilityFunction();
  final List<OverlayEntry?> _overlayList = [];
  static const _kDefaultDuration = Duration(milliseconds: 1500);
  static const _kDefaultGravity = ToastGravity.TOP;

  void showToast(
    String message, {
    Duration? duration,
    String? actionText,
    VoidCallback? action,
    ToastGravity? gravity,
    required ToastLevel level,
  }) {
    // Check for keyboard open. If open will ignore the gravity bottom and change it to top
    if (gravity == ToastGravity.BOTTOM &&
        MediaQuery.of(navigatorKey.currentContext!).viewInsets.bottom != 0) {
      // ignore: parameter_assignments
      gravity = ToastGravity.TOP;
    }

    late Color color;
    late Color textColor;
    late Icon toastIcon;

    switch (level) {
      case ToastLevel.success:
        color = ColorConst.colorPrimary;
        textColor = ColorConst.white;
        toastIcon = const Icon(
          Icons.check_circle,
          color: Colors.white,
          size: 30,
        );
        break;
      case ToastLevel.error:
        color = ColorConst.error;
        textColor = ColorConst.white;
        toastIcon = const Icon(
          Icons.error,
          color: Colors.white,
          size: 30,
        );
        break;
      default:
        throw Exception(
            'Unknown Level passed in the toast inside NotifyUserService class');
    }

    // default gravity is top & default duration is 3 seconds
    final elementIndex = _overlayList.length;
    final overlayEntry = OverlayEntry(
      builder: (context) => ToastWidget(
        message: message,
        duration: duration ?? _kDefaultDuration,
        gravity: gravity ?? _kDefaultGravity,
        onDismissed: () => _onToastDismiss(elementIndex),
        color: color,
        textColor: textColor,
        actionText: actionText,
        action: action,
        toastIcon: toastIcon,
      ),
    );
    _overlayList.add(overlayEntry);
    navigatorKey.currentState?.overlay?.insert(overlayEntry);
  }

  void _onToastDismiss(int index) {
    // remove from queue & make it null, so as to don't disturb the order
    _overlayList[index]!.remove();
    _overlayList[index] = null;
    final len = _overlayList.length - 1;
    // clear the null elements from reverse of _overlayList, until it finds a valid OverlayEntry
    for (int i = len; i >= 0; i--) {
      if (_overlayList[i] == null) {
        _overlayList.removeLast();
      } else {
        break;
      }
    }
  }

  void showIndicator(BuildContext context, String text) {
    showDialog(
      context: context,
      barrierDismissible: false,
      routeSettings: const RouteSettings(name: "Loader"),
      builder: (context) => Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: CircularProgressIndicator(
                  strokeWidth: 4.0,
                  color: ColorConst.colorPrimary,
                ),
              ),
              (text.isNotEmpty)
                  ? Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        '$text...',

                      ),
                    )
                  : Container()
            ],
          ),
        ),
      ),
    );
  }







}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this; // Return empty string if input is empty
    return this[0].toUpperCase() + substring(1);
  }
}
