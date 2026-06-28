import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/statistics/get_statistics_usecase.dart';
import 'statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final GetStatisticsUseCase _getStatisticsUseCase;

  StatisticsCubit(this._getStatisticsUseCase) : super(const StatisticsInitial());

  Future<void> getStatistics() async {
    final _ = _getStatisticsUseCase;
    emit(const StatisticsLoading());
    // TODO: Implement with actual use case call
    emit(const StatisticsLoaded({}));
  }
}
