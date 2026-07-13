import 'package:flutter/material.dart';

// Catatan: Sesuaikan 'aifood' dengan nama package aplikasi Anda jika berbeda
import '../../core/theme/app_colors.dart';

class ConfidenceChip extends StatelessWidget {
  final double confidence;

  const ConfidenceChip({super.key, required this.confidence});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Logika penentuan warna & icon berdasarkan tingkat keyakinan AI
    final Color baseColor;
    final IconData iconData;
    final String statusText;

    if (confidence >= 0.75) {
      baseColor = AppColors.successGreen;
      iconData = Icons.check_circle_rounded;
      statusText = 'Akurat';
    } else if (confidence >= 0.5) {
      baseColor = AppColors.warningAmber;
      iconData = Icons.error_rounded;
      statusText = 'Kurang Yakin';
    } else {
      baseColor = AppColors.dangerRose;
      iconData = Icons.cancel_rounded;
      statusText = 'Rendah';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        // Menggunakan withOpacity agar aman di semua versi Flutter
        color: baseColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20), // Bentuk kapsul estetik
        border: Border.all(
          color: baseColor.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            size: 16,
            color: baseColor,
          ),
          const SizedBox(width: 6),
          Text(
            '${(confidence * 100).toStringAsFixed(0)}% $statusText',
            style: textTheme.bodyMedium?.copyWith(
              color: baseColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}