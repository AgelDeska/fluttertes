import 'package:equatable/equatable.dart';

abstract class NutritionState extends Equatable {
  const NutritionState();

  @override
  List<Object?> get props => [];
}

class NutritionInitial extends NutritionState {
  const NutritionInitial();
}

class NutritionLoading extends NutritionState {
  const NutritionLoading();
}

class NutritionSuccess extends NutritionState {
  final Map<String, dynamic> nutritionData;
  const NutritionSuccess(this.nutritionData);

  @override
  List<Object?> get props => [nutritionData];
}

class NutritionError extends NutritionState {
  final String message;
  const NutritionError(this.message);

  @override
  List<Object?> get props => [message];
}
