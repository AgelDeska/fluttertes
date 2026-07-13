import 'package:flutter/material.dart';

class NutritionBar extends StatelessWidget {
  final String label;
  final double value;
  final double maxValue;
  final Color color;

  const NutritionBar({
    super.key,
    required this.label,
    required this.value,
    required this.maxValue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Mencegah pembagian dengan angka 0 dan membatasi persentase maksimal 1.0
    final percentage = maxValue > 0 ? (value / maxValue).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Baris Atas: Label Makronutrisi di kiri, Angka di kanan
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey[800]
                    : Colors.grey[300],
              ),
            ),
            Text(
              '${value.toStringAsFixed(1)} / ${maxValue.toStringAsFixed(0)}g',
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey[600]
                    : Colors.grey[400],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        
        // Bar Indikator Nutrisi yang Modern & Tebal
        ClipRRect(
          borderRadius: BorderRadius.circular(20), // Sudut bulat penuh yang estetik
          child: LinearProgressIndicator(
            value: percentage,
            backgroundColor: Theme.of(context).brightness == Brightness.light
                ? Colors.grey[200]
                : Colors.grey[800],
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 10, // Sedikit dipertebal agar visualnya nyaman dilihat
          ),
        ),
      ],
    );
  }
}