// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StatisticsModelImpl _$$StatisticsModelImplFromJson(
  Map<String, dynamic> json,
) => _$StatisticsModelImpl(
  averageCalories: _doubleFromJson(json['averageCalories']),
  totalCalories: _doubleFromJson(json['totalCalories']),
  nutritionDistribution: _doubleMapFromJson(json['nutritionDistribution']),
  favoriteFood: (json['favoriteFood'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  mealTimeDistribution: _doubleMapFromJson(json['mealTimeDistribution']),
);

Map<String, dynamic> _$$StatisticsModelImplToJson(
  _$StatisticsModelImpl instance,
) => <String, dynamic>{
  'averageCalories': instance.averageCalories,
  'totalCalories': instance.totalCalories,
  'nutritionDistribution': instance.nutritionDistribution,
  'favoriteFood': instance.favoriteFood,
  'mealTimeDistribution': instance.mealTimeDistribution,
};
