import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/history/get_history_usecase.dart';
import '../../../domain/usecases/history/delete_history_usecase.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final GetHistoryUseCase _getHistoryUseCase;
  final DeleteHistoryUseCase _deleteHistoryUseCase;

  HistoryCubit(
    this._getHistoryUseCase,
    this._deleteHistoryUseCase,
  ) : super(const HistoryInitial());

  Future<void> getHistory({String? period}) async {
    emit(const HistoryLoading());
    final result = await _getHistoryUseCase(period: period);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (history) => emit(HistoryLoaded(history)),
    );
  }

  Future<void> deleteHistory(int id) async {
    emit(const HistoryLoading());
    final result = await _deleteHistoryUseCase(id);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (_) => getHistory(),
    );
  }
}
