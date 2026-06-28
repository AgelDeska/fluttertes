import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/ml/classify_food_usecase.dart';
import 'classify_event.dart';
import 'classify_state.dart';

class ClassifyBloc extends Bloc<ClassifyEvent, ClassifyState> {
  final ClassifyFoodUseCase _classifyFoodUseCase;

  ClassifyBloc(this._classifyFoodUseCase) : super(const ClassifyInitial()) {
    on<ClassifyImageEvent>(_onClassifyImage);
    on<ClassifyFromCameraEvent>(_onClassifyFromCamera);
    on<ResetClassificationEvent>(_onResetClassification);
  }

  Future<void> _onClassifyImage(
    ClassifyImageEvent event,
    Emitter<ClassifyState> emit,
  ) async {
    emit(const ClassifyLoading());
    final result = await _classifyFoodUseCase(event.imagePath);

    result.fold(
      (failure) => emit(ClassifyError(failure.message)),
      (data) {
        final predictions = (data['predictions'] as List<dynamic>?) ?? [];
        final topPredictions = predictions.map<Map<String, dynamic>>((item) {
          return {
            'class': item['class'] ?? 'Unknown',
            'confidence': (item['confidence'] as num?)?.toDouble() ?? 0.0,
          };
        }).toList();

        emit(ClassifySuccess(
          className: data['topClass'] as String? ?? 'Unknown',
          confidence: (data['topConfidence'] as num?)?.toDouble() ?? 0.0,
          topPredictions: topPredictions,
        ));
      },
    );
  }

  Future<void> _onClassifyFromCamera(
    ClassifyFromCameraEvent event,
    Emitter<ClassifyState> emit,
  ) async {
    emit(const ClassifyLoading());
    emit(const ClassifyError('Camera classification is handled through selected file input.'));
  }

  Future<void> _onResetClassification(
    ResetClassificationEvent event,
    Emitter<ClassifyState> emit,
  ) async {
    emit(const ClassifyInitial());
  }
}
