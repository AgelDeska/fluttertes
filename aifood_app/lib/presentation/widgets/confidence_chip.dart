import 'package:flutter/material.dart';

class ConfidenceChip extends StatelessWidget {
  final double confidence;

  const ConfidenceChip({super.key, required this.confidence});

  @override
  Widget build(BuildContext context) {
    final color = confidence > 0.7 ? Colors.green : confidence > 0.5 ? Colors.orange : Colors.red;
    return Chip(
      label: Text('${(confidence * 100).toStringAsFixed(1)}% confidence'),
      backgroundColor: color.withValues(alpha: 0.2),
      labelStyle: TextStyle(color: color),
    );
  }
}
