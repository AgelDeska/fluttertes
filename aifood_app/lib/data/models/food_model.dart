// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_model.freezed.dart';
part 'food_model.g.dart';

@freezed
class FoodModel with _$FoodModel {
  const factory FoodModel({
    @JsonKey(fromJson: _intFromJson) required int id,
    @JsonKey(name: 'nama_makanan') required String name,
    @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
        required double caloriesPer100g,
    @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
        required double proteinPer100g,
    @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
        required double fatPer100g,
    @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
        required double carbsPer100g,
    @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
        required double fiberPer100g,
    @JsonKey(name: 'label_ml') String? labelMl,
  }) = _FoodModel;

  factory FoodModel.fromJson(Map<String, dynamic> json) =>
      _$FoodModelFromJson(json);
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
