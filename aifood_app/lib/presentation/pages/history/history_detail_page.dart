import 'package:flutter/material.dart';
import '../../../domain/entities/consumption_entry.dart';

class HistoryDetailPage extends StatelessWidget {
  final ConsumptionEntry? entry;
  
  const HistoryDetailPage({super.key, this.entry});

  @override
  Widget build(BuildContext context) {
    if (entry == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('History Detail')),
        body: const Center(child: Text('No history details available')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('History Detail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.fastfood, size: 80),
            ),
            const SizedBox(height: 24),
            Text(entry!.foodName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              'Consumed ${entry!.portionGrams.toStringAsFixed(0)} g',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            const Text('Nutrition Info', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _NutritionItem(label: 'Calories', value: '${entry!.calories.toStringAsFixed(0)} kcal'),
            _NutritionItem(label: 'Protein', value: '${entry!.protein.toStringAsFixed(1)} g'),
            _NutritionItem(label: 'Fat', value: '${entry!.fat.toStringAsFixed(1)} g'),
            _NutritionItem(label: 'Carbs', value: '${entry!.carbs.toStringAsFixed(1)} g'),
            const SizedBox(height: 24),
            Text('Logged at ${entry!.timestamp.toLocal()}', style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _NutritionItem extends StatelessWidget {
  final String label;
  final String value;

  const _NutritionItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
