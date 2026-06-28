import 'package:flutter_test/flutter_test.dart';
import 'package:aifood_app/data/models/food_model.dart';
import 'package:aifood_app/data/models/history_model.dart';
import 'package:aifood_app/data/models/statistics_model.dart';

void main() {
  group('dashboard and history models', () {
    test('HistoryModel parses string-backed numeric values', () {
      final model = HistoryModel.fromJson({
        'id': '10',
        'user_id': '1',
        'food_id': '2',
        'porsi_gram': '250',
        'kalori': '320.5',
        'protein': '20.2',
        'lemak': '12.1',
        'karbohidrat': '35.0',
        'confidence_score': '0.95',
        'waktu_konsumsi': '2024-01-01T12:00:00.000Z',
        'food': {'nama_makanan': 'Nasi Goreng'},
      });

      expect(model.id, 10);
      expect(model.userId, 1);
      expect(model.foodId, 2);
      expect(model.portionGrams, 250.0);
      expect(model.calories, 320.5);
      expect(model.protein, 20.2);
      expect(model.fat, 12.1);
      expect(model.carbs, 35.0);
      expect(model.confidenceScore, 0.95);
      expect(model.foodName, 'Nasi Goreng');
    });

    test('FoodModel parses string-backed numeric values', () {
      final model = FoodModel.fromJson({
        'id': '7',
        'nama_makanan': 'Ayam Bakar',
        'kalori_per_100g': '180.5',
        'protein_per_100g': '25.0',
        'lemak_per_100g': '8.0',
        'karbohidrat_per_100g': '10.5',
        'serat_per_100g': '2.5',
        'label_ml': 'healthy',
      });

      expect(model.id, 7);
      expect(model.caloriesPer100g, 180.5);
      expect(model.proteinPer100g, 25.0);
      expect(model.fatPer100g, 8.0);
      expect(model.carbsPer100g, 10.5);
      expect(model.fiberPer100g, 2.5);
      expect(model.labelMl, 'healthy');
    });

    test('StatisticsModel parses string-backed numeric values', () {
      final model = StatisticsModel.fromJson({
        'averageCalories': '1800.25',
        'totalCalories': '5400.75',
        'nutritionDistribution': {
          'protein': '25.0',
          'fat': '30.0',
          'carbs': '45.0',
        },
        'favoriteFood': ['Nasi', 'Ayam'],
        'mealTimeDistribution': {
          'breakfast': '20.0',
          'lunch': '50.0',
          'dinner': '30.0',
        },
      });

      expect(model.averageCalories, 1800.25);
      expect(model.totalCalories, 5400.75);
      expect(model.nutritionDistribution['protein'], 25.0);
      expect(model.mealTimeDistribution['lunch'], 50.0);
      expect(model.favoriteFood, ['Nasi', 'Ayam']);
    });
  });
}
