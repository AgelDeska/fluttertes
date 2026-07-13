import 'package:flutter/foundation.dart';

// Base URL, thresholds, constants
//
// PENTING: Ganti nilai return di dalam baseUrl secara manual sesuai device
// yang dipakai untuk testing saat ini.
// - Emulator Android      -> gunakan _androidEmulatorBaseUrl (10.0.2.2)
// - Device fisik Android  -> gunakan _physicalDeviceBaseUrl (IP lokal komputer)
// - iOS Simulator / Web   -> gunakan _localhostBaseUrl (127.0.0.1)
//
// Catatan: IP lokal komputer (_physicalDeviceBaseUrl) bisa berubah setiap
// kali laptop reconnect ke WiFi. Jika app tiba-tiba tidak bisa connect lagi,
// cek ulang `ipconfig` (Windows) dan update angka IP di bawah ini.

const String _localhostBaseUrl = 'http://127.0.0.1:8000/api';
const String _androidEmulatorBaseUrl = 'http://10.0.2.2:8000/api';
const String _physicalDeviceBaseUrl = 'http://192.168.1.23:8000/api';

String get baseUrl {
  if (kIsWeb) {
    return _localhostBaseUrl;
  }
  if (defaultTargetPlatform == TargetPlatform.android) {
    // Aktif untuk device fisik:
    return _physicalDeviceBaseUrl;
    // Aktifkan baris di bawah ini (dan comment baris di atas) jika kembali
    // testing pakai emulator:
    // return _androidEmulatorBaseUrl;
  }
  return _localhostBaseUrl;
}

const double confidenceThreshold = 0.70; // 70%