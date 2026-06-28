import 'package:dartz/dartz.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/failures.dart';
import '../../core/utils/image_utils.dart';
import '../../core/utils/tflite_service.dart';
import '../../domain/repositories/ml_repository.dart';

class MLRepositoryImpl implements MLRepository {
  final TFLiteService _tfliteService = TFLiteService();

  @override
  Future<Either<Failure, void>> loadModel() async {
    try {
      const modelPath = 'assets/ml/mobilenetv2_food.tflite';
      const labelsPath = 'assets/ml/labels.txt';

      final success = await _tfliteService.loadModel(modelPath, labelsPath);

      if (!success) {
        return Left(MLFailure('Failed to initialize TFLite model'));
      }

      return const Right(null);
    } catch (e) {
      return Left(MLFailure('Model loading failed: $e'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> classifyFood(String imagePath) async {
    try {
      const modelPath = 'assets/ml/mobilenetv2_food.tflite';
      const labelsPath = 'assets/ml/labels.txt';

      if (!_tfliteService.isLoaded) {
        final success = await _tfliteService.loadModel(modelPath, labelsPath);
        if (!success) {
          return Left(MLFailure('Failed to initialize TFLite model'));
        }
      }

      final tensorData = await ImageUtils.preprocessImage(imagePath);
      final result = await _tfliteService.classifyImage(tensorData);
      final predictions = result['predictions'] as List<dynamic>? ?? [];
      final topThree = predictions.take(3).toList();

      return Right({
        'topClass': result['topClass'] ?? 'Unknown',
        'topConfidence': result['topConfidence'] ?? 0.0,
        'predictions': topThree,
        'threshold': confidenceThreshold,
      });
    } catch (e) {
      return Left(MLFailure('Classification failed: $e'));
    }
  }
}

