// Formula: nilai_hasil = (nilai_per_100g × porsi_gram) / 100
class CalorieCalculator {
  static double calculateCalories(double valuePerHundred, double portionGrams) {
    return (valuePerHundred * portionGrams) / 100;
  }
}
