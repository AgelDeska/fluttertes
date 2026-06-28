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
    final percentage = value / maxValue;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percentage.clamp(0, 1),
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 4),
        Text('${value.toStringAsFixed(1)} / ${maxValue.toStringAsFixed(0)}g', style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
