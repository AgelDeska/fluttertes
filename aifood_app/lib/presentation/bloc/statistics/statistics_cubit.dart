import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/statistics/get_statistics_usecase.dart';
import 'statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final GetStatisticsUseCase _getStatisticsUseCase;

  StatisticsCubit(this._getStatisticsUseCase) : super(const StatisticsInitial());

  Future<void> getStatistics({String? period}) async {
    emit(const StatisticsLoading());
    final result = await _getStatisticsUseCase(period: period);
    result.fold(
      (failure) => emit(StatisticsError(failure.message)),
      (stats) => emit(StatisticsLoaded(stats)),
    );
  }
}
