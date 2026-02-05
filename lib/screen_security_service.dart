import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:security_screen_app/main.dart';

class ScreenSecurityService {
  static const _channel = MethodChannel('screen.security');
  static bool _isShowingRecordingDialog = false;

  static void listenerScreenShotsEvents() {
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case "onScreenshot":
          log("📸 Screenshot detected", name: "Screenshot");
          rootScaffoldMessengerKey.currentState?.showSnackBar(
            const SnackBar(
              content: Text("📸 Screenshot detected"),
              duration: Duration(seconds: 2),
            ),
          );
          final context = rootNavigatorKey.currentContext;
          if (context == null) return;

          showDialog(
            context: context,
            barrierDismissible: true,
            builder: (_) => const AlertDialog(
              title: Text("PrintScreen  Detected"),
              content: Text("You take a screenshot."),
            ),
          );

          break;

        case "onScreenRecording":
          final bool isRecording = call.arguments;
          log("🎥 Screen recording: $isRecording", name: "Screen Recording");

          final context = rootNavigatorKey.currentContext;
          if (context == null) return;

          if (isRecording && !_isShowingRecordingDialog) {
            _isShowingRecordingDialog = true;

            showDialog(
              context: context,
              barrierDismissible: true,
              builder: (_) => const AlertDialog(
                title: Text("Screen Recording Detected"),
                content: Text("Your screen is being recorded."),
              ),
            );
          }

          if (!isRecording && _isShowingRecordingDialog) {
            _isShowingRecordingDialog = false;
          }

          break;
      }
    });
  }

  static Future<void> secureModeOn() async {
    if (Platform.isAndroid) {
      try {
        await _channel.invokeMethod('secureModeOn');
      } catch (e) {
        rethrow;
      }
    }
  }

  static Future<void> secureModeOff() async {
    if (Platform.isAndroid) {
      try {
        await _channel.invokeMethod('secureModeOff');
      } catch (e) {
        rethrow;
      }
    }
  }
}
