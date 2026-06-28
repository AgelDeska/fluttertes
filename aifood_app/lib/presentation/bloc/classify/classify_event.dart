import 'package:equatable/equatable.dart';

abstract class ClassifyEvent extends Equatable {
  const ClassifyEvent();

  @override
  List<Object?> get props => [];
}

class ClassifyImageEvent extends ClassifyEvent {
  final String imagePath;
  const ClassifyImageEvent(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

class ClassifyFromCameraEvent extends ClassifyEvent {
  const ClassifyFromCameraEvent();
}

class ResetClassificationEvent extends ClassifyEvent {
  const ResetClassificationEvent();
}
