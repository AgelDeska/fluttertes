import 'package:equatable/equatable.dart';
import '../../../domain/entities/consumption_entry.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final double totalCalories;
  final Map<String, double> nutrition;
  final List<ConsumptionEntry> recentMeals;
  
  const DashboardLoaded({
    required this.totalCalories,
    required this.nutrition,
    required this.recentMeals,
  });

  @override
  List<Object?> get props => [totalCalories, nutrition, recentMeals];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
