// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodModelImpl _$$FoodModelImplFromJson(Map<String, dynamic> json) =>
    _$FoodModelImpl(
      id: _intFromJson(json['id']),
      name: json['nama_makanan'] as String,
      caloriesPer100g: _doubleFromJson(json['kalori_per_100g']),
      proteinPer100g: _doubleFromJson(json['protein_per_100g']),
      fatPer100g: _doubleFromJson(json['lemak_per_100g']),
      carbsPer100g: _doubleFromJson(json['karbohidrat_per_100g']),
      fiberPer100g: _doubleFromJson(json['serat_per_100g']),
      labelMl: json['label_ml'] as String?,
    );

Map<String, dynamic> _$$FoodModelImplToJson(_$FoodModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_makanan': instance.name,
      'kalori_per_100g': instance.caloriesPer100g,
      'protein_per_100g': instance.proteinPer100g,
      'lemak_per_100g': instance.fatPer100g,
      'karbohidrat_per_100g': instance.carbsPer100g,
      'serat_per_100g': instance.fiberPer100g,
      'label_ml': instance.labelMl,
    };
