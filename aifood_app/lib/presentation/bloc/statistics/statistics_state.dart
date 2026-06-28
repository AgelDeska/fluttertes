import 'package:equatable/equatable.dart';

abstract class StatisticsState extends Equatable {
  const StatisticsState();

  @override
  List<Object?> get props => [];
}

class StatisticsInitial extends StatisticsState {
  const StatisticsInitial();
}

class StatisticsLoading extends StatisticsState {
  const StatisticsLoading();
}

class StatisticsLoaded extends StatisticsState {
  final Map<String, dynamic> stats;
  const StatisticsLoaded(this.stats);

  @override
  List<Object?> get props => [stats];
}

class StatisticsError extends StatisticsState {
  final String message;
  const StatisticsError(this.message);

  @override
  List<Object?> get props => [message];
}
