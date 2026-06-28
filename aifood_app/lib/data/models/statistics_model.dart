// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistics_model.freezed.dart';
part 'statistics_model.g.dart';

@freezed
class StatisticsModel with _$StatisticsModel {
  const factory StatisticsModel({
    @JsonKey(fromJson: _doubleFromJson) required double averageCalories,
    @JsonKey(fromJson: _doubleFromJson) required double totalCalories,
    @JsonKey(fromJson: _doubleMapFromJson)
        required Map<String, double> nutritionDistribution,
    required List<String> favoriteFood,
    @JsonKey(fromJson: _doubleMapFromJson)
        required Map<String, double> mealTimeDistribution,
  }) = _StatisticsModel;

  factory StatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticsModelFromJson(json);
}

double _doubleFromJson(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

Map<String, double> _doubleMapFromJson(dynamic value) {
  if (value is Map) {
    return value.map((key, entryValue) => MapEntry(
          key.toString(),
          _doubleFromJson(entryValue),
        ));
  }
  return <String, double>{};
}
