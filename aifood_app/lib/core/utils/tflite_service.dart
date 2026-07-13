import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class TFLiteService {
  Interpreter? _interpreter;
  List<String>? _labels;

  bool get isLoaded => _interpreter != null && _labels != null;

  Future<bool> loadModel(String modelPath, String labelsPath) async {
    try {
      _interpreter = await Interpreter.fromAsset(modelPath);

      final labelsContent = await rootBundle.loadString(labelsPath);
      _labels = labelsContent
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .toList();

      return isLoaded;
    } catch (e) {
      debugPrint('Failed to load model: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> classifyImage(
    List<List<List<List<double>>>> imageData,
  ) async {
    if (!isLoaded || _interpreter == null || _labels == null) {
      throw Exception('TFLite model not loaded. Call loadModel() first.');
    }

    final outputTensor = _interpreter!.getOutputTensor(0);
    final outputShape = outputTensor.shape;
    final outputLength = outputShape.isNotEmpty ? outputShape.last : 1001;
    final output = List.generate(1, (_) => List.filled(outputLength, 0.0));

    try {
      _interpreter!.run(imageData, output);

      final scores = output.first.map((value) => (value as num).toDouble()).toList();
      final predictions = List.generate(scores.length, (index) {
        final label = index < _labels!.length ? _labels![index] : 'label_$index';
        return {
          'class': label,
          'confidence': scores[index],
        };
      });

      predictions.sort(
        (a, b) => (b['confidence'] as double).compareTo(a['confidence'] as double),
      );

      final topPredictions = predictions.take(3).toList();
      final topClass = topPredictions.first['class'] as String;
      final topConfidence = topPredictions.first['confidence'] as double;

      return {
        'predictions': topPredictions,
        'topClass': topClass,
        'topConfidence': topConfidence,
      };
    } catch (e) {
      throw Exception('Classification failed: $e');
    }
  }

  Future<void> unloadModel() async {
    try {
      _interpreter?.close();
      _interpreter = null;
      _labels = null;
      debugPrint('TFLite model unloaded successfully');
    } catch (e) {
      debugPrint('Failed to unload model: $e');
    }
  }
}

// Example of top-3 predictions output structure
class ClassificationResult {
  final List<Prediction> predictions;
  final String topClass;
  final double topConfidence;

  ClassificationResult({
    required this.predictions,
    required this.topClass,
    required this.topConfidence,
  });

  List<Prediction> get topThree => predictions.take(3).toList();
}

class Prediction {
  final String className;
  final double confidence;

  Prediction({required this.className, required this.confidence});
}
