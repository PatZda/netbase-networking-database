import 'package:flutter/material.dart';

/// Returns either white or dark text color based on background luminance.
/// Uses WCAG-recommended threshold of 0.5 for the luminance value.
Color getContrastColor(Color backgroundColor) {
  final luminance = backgroundColor.computeLuminance();
  return luminance > 0.5 ? Colors.black87 : Colors.white;
}
