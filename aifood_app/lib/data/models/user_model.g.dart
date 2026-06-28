// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: _intFromJson(json['id']),
      name: json['name'] as String,
      email: json['email'] as String,
      age: _intFromJson(json['usia']),
      gender: json['jenis_kelamin'] as String,
      weight: _doubleFromJson(json['berat_badan']),
      height: _doubleFromJson(json['tinggi_badan']),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'usia': instance.age,
      'jenis_kelamin': instance.gender,
      'berat_badan': instance.weight,
      'tinggi_badan': instance.height,
      'token': instance.token,
    };
