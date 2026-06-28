import 'package:flutter/foundation.dart';

// Base URL, thresholds, constants
// For Android emulator, use 10.0.2.2 to reach localhost on the host machine.
// On desktop and iOS simulator, localhost should be used.
const String _localhostBaseUrl = 'http://127.0.0.1:8000/api';
const String _androidEmulatorBaseUrl = 'http://10.0.2.2:8000/api';

String get baseUrl {
  if (kIsWeb) {
    return _localhostBaseUrl;
  }
  if (defaultTargetPlatform == TargetPlatform.android) {
    return _androidEmulatorBaseUrl;
  }
  return _localhostBaseUrl;
}

const double confidenceThreshold = 0.70; // 70%
