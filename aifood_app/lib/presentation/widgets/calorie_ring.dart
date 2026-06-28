import 'package:flutter/material.dart';

class CalorieRing extends StatelessWidget {
  final double calories;
  final double dailyGoal;

  const CalorieRing({
    super.key,
    required this.calories,
    required this.dailyGoal,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = calories / dailyGoal;
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: CircularProgressIndicator(
            value: percentage.clamp(0, 1),
            strokeWidth: 8,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              percentage > 1 ? Colors.red : Colors.green,
            ),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(calories.toStringAsFixed(0), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('kcal', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}
