// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_model.freezed.dart';
part 'history_model.g.dart';

@freezed
class HistoryModel with _$HistoryModel {
  const factory HistoryModel({
    @JsonKey(fromJson: _intFromJson) required int id,
    @JsonKey(name: 'user_id', fromJson: _intFromJson) required int userId,
    @JsonKey(name: 'food_id', fromJson: _intFromJson) required int foodId,
    @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
        required double portionGrams,
    @JsonKey(name: 'kalori', fromJson: _doubleFromJson) required double calories,
    @JsonKey(name: 'protein', fromJson: _doubleFromJson) required double protein,
    @JsonKey(name: 'lemak', fromJson: _doubleFromJson) required double fat,
    @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson) required double carbs,
    @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
        double? confidenceScore,
    @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
        required DateTime timestamp,
    @JsonKey(name: 'food', fromJson: _foodNameFromJson) required String foodName,
  }) = _HistoryModel;

  factory HistoryModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryModelFromJson(json);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

double _doubleFromJson(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

double? _nullableDoubleFromJson(dynamic value) {
  if (value == null) return null;
  return _doubleFromJson(value);
}

DateTime _dateTimeFromJson(dynamic value) {
  if (value is DateTime) return value;
  if (value is String) {
    try {
      return DateTime.parse(value);
    } catch (_) {
      return DateTime.now();
    }
  }
  if (value is int) {
    return DateTime.fromMillisecondsSinceEpoch(value);
  }
  return DateTime.now();
}

String _foodNameFromJson(dynamic foodJson) {
  if (foodJson == null) return 'Unknown Food';

  if (foodJson is Map<String, dynamic>) {
    return foodJson['nama_makanan']?.toString() ??
        foodJson['food_name']?.toString() ??
        foodJson['name']?.toString() ??
        'Unknown Food';
  }

  if (foodJson is Map) {
    final map = Map<String, dynamic>.from(foodJson);
    return map['nama_makanan']?.toString() ??
        map['food_name']?.toString() ??
        map['name']?.toString() ??
        'Unknown Food';
  }

  if (foodJson is String) {
    return foodJson;
  }

  if (foodJson is List && foodJson.isNotEmpty) {
    final first = foodJson.first;
    if (first is Map<String, dynamic>) {
      return first['nama_makanan']?.toString() ??
          first['food_name']?.toString() ??
          first['name']?.toString() ??
          'Unknown Food';
    }
    if (first is Map) {
      final map = Map<String, dynamic>.from(first);
      return map['nama_makanan']?.toString() ??
          map['food_name']?.toString() ??
          map['name']?.toString() ??
          'Unknown Food';
    }
    if (first != null) {
      return first.toString();
    }
  }

  return foodJson.toString();
}
