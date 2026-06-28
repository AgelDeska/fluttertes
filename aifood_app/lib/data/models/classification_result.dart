// Hasil inferensi MobileNetV2 (lokal)
class ClassificationResult {
  final List<String> topClasses;
  final List<double> confidenceScores;
  
  ClassificationResult({
    required this.topClasses,
    required this.confidenceScores,
  });
}
