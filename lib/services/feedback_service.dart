import 'dart:io';

import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

class FeedbackService {
  const FeedbackService._();

  static Future<void> contactSaved() async {
    if (Platform.isAndroid) {
      try {
        final hasVibrator = await Vibration.hasVibrator();
        if (hasVibrator) {
          final hasAmplitudeControl = await Vibration.hasAmplitudeControl();
          await Vibration.vibrate(
            duration: 55,
            amplitude: hasAmplitudeControl ? 160 : -1,
          );
          return;
        }
      } catch (_) {
        // Fall through to Flutter haptics.
      }
    }

    await HapticFeedback.mediumImpact();
  }
}
