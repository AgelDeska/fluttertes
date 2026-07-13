import 'package:flutter/material.dart';

class CameraPreviewWidget extends StatelessWidget {
  final bool isCameraInitialized;
  final Widget? cameraPreviewWidget; // Masukkan CameraPreview(controller) dari package camera ke sini
  final VoidCallback onCapturePressed;
  final VoidCallback? onSwitchCameraPressed;

  const CameraPreviewWidget({
    super.key,
    required this.isCameraInitialized,
    this.cameraPreviewWidget,
    required this.onCapturePressed,
    this.onSwitchCameraPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: 380, // Tinggi ideal untuk area preview kamera di handphone
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.black,
        borderRadius: BorderRadius.circular(24), // Melengkung modern
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Kondisi Tampilan Kamera (Aktif / Placeholder)
            isCameraInitialized && cameraPreviewWidget != null
                ? cameraPreviewWidget!
                : const _CameraPlaceholder(),

            // 2. Overlay Bingkai Scanner (Viewfinder AI)
            const _ScannerOverlay(),

            // 3. Tombol Aksi Kontrol Kamera di Atas Layar (Ganti Kamera/Flash)
            if (onSwitchCameraPressed != null)
              Positioned(
                top: 16,
                right: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  child: IconButton(
                    icon: const Icon(Icons.flip_camera_ios_rounded, color: Colors.white),
                    onPressed: onSwitchCameraPressed,
                  ),
                ),
              ),

            // 4. Tombol Utama Capture (Shutter Button)
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: onCapturePressed,
                  child: Container(
                    height: 72,
                    width: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      color: Colors.transparent,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tampilan ketika kamera belum siap / sedang loading
class _CameraPlaceholder extends StatelessWidget {
  const _CameraPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.photo_camera_front_rounded,
          size: 48,
          color: Colors.white.withOpacity(0.4),
        ),
        const SizedBox(height: 12),
        Text(
          'Menyiapkan Kamera AI...',
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// Bingkai pemindai makanan Indonesia
class _ScannerOverlay extends StatelessWidget {
  const _ScannerOverlay();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 220,
        height: 220,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFF14B8A6).withOpacity(0.6), // Warna Teal utama
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // Pojok Kiri Atas
            _buildCorner(top: 0, left: 0),
            // Pojok Kanan Atas
            _buildCorner(top: 0, right: 0),
            // Pojok Kiri Bawah
            _buildCorner(bottom: 0, left: 0),
            // Pojok Kanan Bawah
            _buildCorner(bottom: 0, right: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildCorner({double? top, double? bottom, double? left, double? right}) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: const Color(0xFF14B8A6), // Sudut aksen teal solid
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}