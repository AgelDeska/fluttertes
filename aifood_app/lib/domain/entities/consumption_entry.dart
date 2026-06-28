class ConsumptionEntry {
  final int id;
  final int userId;
  final int foodId;
  final String foodName;
  final double portionGrams;
  final double calories;
  final double protein;
  final double fat;
  final double carbs;
  final DateTime timestamp;
  
  ConsumptionEntry({
    required this.id,
    required this.userId,
    required this.foodId,
    required this.foodName,
    required this.portionGrams,
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
    required this.timestamp,
  });
}
