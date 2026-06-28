// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HistoryModelImpl _$$HistoryModelImplFromJson(Map<String, dynamic> json) =>
    _$HistoryModelImpl(
      id: _intFromJson(json['id']),
      userId: _intFromJson(json['user_id']),
      foodId: _intFromJson(json['food_id']),
      portionGrams: _doubleFromJson(json['porsi_gram']),
      calories: _doubleFromJson(json['kalori']),
      protein: _doubleFromJson(json['protein']),
      fat: _doubleFromJson(json['lemak']),
      carbs: _doubleFromJson(json['karbohidrat']),
      confidenceScore: _nullableDoubleFromJson(json['confidence_score']),
      timestamp: _dateTimeFromJson(json['waktu_konsumsi']),
      foodName: _foodNameFromJson(json['food']),
    );

Map<String, dynamic> _$$HistoryModelImplToJson(_$HistoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'food_id': instance.foodId,
      'porsi_gram': instance.portionGrams,
      'kalori': instance.calories,
      'protein': instance.protein,
      'lemak': instance.fat,
      'karbohidrat': instance.carbs,
      'confidence_score': instance.confidenceScore,
      'waktu_konsumsi': instance.timestamp.toIso8601String(),
      'food': instance.foodName,
    };
