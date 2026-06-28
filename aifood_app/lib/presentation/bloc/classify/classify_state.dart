import 'package:equatable/equatable.dart';

abstract class ClassifyState extends Equatable {
  const ClassifyState();

  @override
  List<Object?> get props => [];
}

class ClassifyInitial extends ClassifyState {
  const ClassifyInitial();
}

class ClassifyLoading extends ClassifyState {
  const ClassifyLoading();
}

class ClassifySuccess extends ClassifyState {
  final String className;
  final double confidence;
  final List<Map<String, dynamic>> topPredictions;
  
  const ClassifySuccess({
    required this.className,
    required this.confidence,
    required this.topPredictions,
  });

  @override
  List<Object?> get props => [className, confidence, topPredictions];
}

class ClassifyError extends ClassifyState {
  final String message;
  const ClassifyError(this.message);

  @override
  List<Object?> get props => [message];
}
