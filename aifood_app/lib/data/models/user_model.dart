// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(fromJson: _intFromJson) required int id,
    required String name,
    required String email,
    @JsonKey(name: 'usia', fromJson: _intFromJson) required int age,
    @JsonKey(name: 'jenis_kelamin') required String gender,
    @JsonKey(name: 'berat_badan', fromJson: _doubleFromJson)
        required double weight,
    @JsonKey(name: 'tinggi_badan', fromJson: _doubleFromJson)
        required double height,
    String? token,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  if (value is num) return value.toInt();
  return 0;
}

double _doubleFromJson(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  if (value is num) return value.toDouble();
  return 0.0;
}
