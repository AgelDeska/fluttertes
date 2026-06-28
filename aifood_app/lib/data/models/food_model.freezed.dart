// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FoodModel _$FoodModelFromJson(Map<String, dynamic> json) {
  return _FoodModel.fromJson(json);
}

/// @nodoc
mixin _$FoodModel {
  @JsonKey(fromJson: _intFromJson)
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_makanan')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
  double get caloriesPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
  double get proteinPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
  double get fatPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
  double get carbsPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
  double get fiberPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_ml')
  String? get labelMl => throw _privateConstructorUsedError;

  /// Serializes this FoodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodModelCopyWith<FoodModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodModelCopyWith<$Res> {
  factory $FoodModelCopyWith(FoodModel value, $Res Function(FoodModel) then) =
      _$FoodModelCopyWithImpl<$Res, FoodModel>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _intFromJson) int id,
    @JsonKey(name: 'nama_makanan') String name,
    @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
    double caloriesPer100g,
    @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
    double proteinPer100g,
    @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
    double fatPer100g,
    @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
    double carbsPer100g,
    @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
    double fiberPer100g,
    @JsonKey(name: 'label_ml') String? labelMl,
  });
}

/// @nodoc
class _$FoodModelCopyWithImpl<$Res, $Val extends FoodModel>
    implements $FoodModelCopyWith<$Res> {
  _$FoodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? caloriesPer100g = null,
    Object? proteinPer100g = null,
    Object? fatPer100g = null,
    Object? carbsPer100g = null,
    Object? fiberPer100g = null,
    Object? labelMl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            caloriesPer100g: null == caloriesPer100g
                ? _value.caloriesPer100g
                : caloriesPer100g // ignore: cast_nullable_to_non_nullable
                      as double,
            proteinPer100g: null == proteinPer100g
                ? _value.proteinPer100g
                : proteinPer100g // ignore: cast_nullable_to_non_nullable
                      as double,
            fatPer100g: null == fatPer100g
                ? _value.fatPer100g
                : fatPer100g // ignore: cast_nullable_to_non_nullable
                      as double,
            carbsPer100g: null == carbsPer100g
                ? _value.carbsPer100g
                : carbsPer100g // ignore: cast_nullable_to_non_nullable
                      as double,
            fiberPer100g: null == fiberPer100g
                ? _value.fiberPer100g
                : fiberPer100g // ignore: cast_nullable_to_non_nullable
                      as double,
            labelMl: freezed == labelMl
                ? _value.labelMl
                : labelMl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodModelImplCopyWith<$Res>
    implements $FoodModelCopyWith<$Res> {
  factory _$$FoodModelImplCopyWith(
    _$FoodModelImpl value,
    $Res Function(_$FoodModelImpl) then,
  ) = __$$FoodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _intFromJson) int id,
    @JsonKey(name: 'nama_makanan') String name,
    @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
    double caloriesPer100g,
    @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
    double proteinPer100g,
    @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
    double fatPer100g,
    @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
    double carbsPer100g,
    @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
    double fiberPer100g,
    @JsonKey(name: 'label_ml') String? labelMl,
  });
}

/// @nodoc
class __$$FoodModelImplCopyWithImpl<$Res>
    extends _$FoodModelCopyWithImpl<$Res, _$FoodModelImpl>
    implements _$$FoodModelImplCopyWith<$Res> {
  __$$FoodModelImplCopyWithImpl(
    _$FoodModelImpl _value,
    $Res Function(_$FoodModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? caloriesPer100g = null,
    Object? proteinPer100g = null,
    Object? fatPer100g = null,
    Object? carbsPer100g = null,
    Object? fiberPer100g = null,
    Object? labelMl = freezed,
  }) {
    return _then(
      _$FoodModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        caloriesPer100g: null == caloriesPer100g
            ? _value.caloriesPer100g
            : caloriesPer100g // ignore: cast_nullable_to_non_nullable
                  as double,
        proteinPer100g: null == proteinPer100g
            ? _value.proteinPer100g
            : proteinPer100g // ignore: cast_nullable_to_non_nullable
                  as double,
        fatPer100g: null == fatPer100g
            ? _value.fatPer100g
            : fatPer100g // ignore: cast_nullable_to_non_nullable
                  as double,
        carbsPer100g: null == carbsPer100g
            ? _value.carbsPer100g
            : carbsPer100g // ignore: cast_nullable_to_non_nullable
                  as double,
        fiberPer100g: null == fiberPer100g
            ? _value.fiberPer100g
            : fiberPer100g // ignore: cast_nullable_to_non_nullable
                  as double,
        labelMl: freezed == labelMl
            ? _value.labelMl
            : labelMl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodModelImpl implements _FoodModel {
  const _$FoodModelImpl({
    @JsonKey(fromJson: _intFromJson) required this.id,
    @JsonKey(name: 'nama_makanan') required this.name,
    @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
    required this.caloriesPer100g,
    @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
    required this.proteinPer100g,
    @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
    required this.fatPer100g,
    @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
    required this.carbsPer100g,
    @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
    required this.fiberPer100g,
    @JsonKey(name: 'label_ml') this.labelMl,
  });

  factory _$FoodModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodModelImplFromJson(json);

  @override
  @JsonKey(fromJson: _intFromJson)
  final int id;
  @override
  @JsonKey(name: 'nama_makanan')
  final String name;
  @override
  @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
  final double caloriesPer100g;
  @override
  @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
  final double proteinPer100g;
  @override
  @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
  final double fatPer100g;
  @override
  @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
  final double carbsPer100g;
  @override
  @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
  final double fiberPer100g;
  @override
  @JsonKey(name: 'label_ml')
  final String? labelMl;

  @override
  String toString() {
    return 'FoodModel(id: $id, name: $name, caloriesPer100g: $caloriesPer100g, proteinPer100g: $proteinPer100g, fatPer100g: $fatPer100g, carbsPer100g: $carbsPer100g, fiberPer100g: $fiberPer100g, labelMl: $labelMl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.caloriesPer100g, caloriesPer100g) ||
                other.caloriesPer100g == caloriesPer100g) &&
            (identical(other.proteinPer100g, proteinPer100g) ||
                other.proteinPer100g == proteinPer100g) &&
            (identical(other.fatPer100g, fatPer100g) ||
                other.fatPer100g == fatPer100g) &&
            (identical(other.carbsPer100g, carbsPer100g) ||
                other.carbsPer100g == carbsPer100g) &&
            (identical(other.fiberPer100g, fiberPer100g) ||
                other.fiberPer100g == fiberPer100g) &&
            (identical(other.labelMl, labelMl) || other.labelMl == labelMl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    caloriesPer100g,
    proteinPer100g,
    fatPer100g,
    carbsPer100g,
    fiberPer100g,
    labelMl,
  );

  /// Create a copy of FoodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodModelImplCopyWith<_$FoodModelImpl> get copyWith =>
      __$$FoodModelImplCopyWithImpl<_$FoodModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodModelImplToJson(this);
  }
}

abstract class _FoodModel implements FoodModel {
  const factory _FoodModel({
    @JsonKey(fromJson: _intFromJson) required final int id,
    @JsonKey(name: 'nama_makanan') required final String name,
    @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
    required final double caloriesPer100g,
    @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
    required final double proteinPer100g,
    @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
    required final double fatPer100g,
    @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
    required final double carbsPer100g,
    @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
    required final double fiberPer100g,
    @JsonKey(name: 'label_ml') final String? labelMl,
  }) = _$FoodModelImpl;

  factory _FoodModel.fromJson(Map<String, dynamic> json) =
      _$FoodModelImpl.fromJson;

  @override
  @JsonKey(fromJson: _intFromJson)
  int get id;
  @override
  @JsonKey(name: 'nama_makanan')
  String get name;
  @override
  @JsonKey(name: 'kalori_per_100g', fromJson: _doubleFromJson)
  double get caloriesPer100g;
  @override
  @JsonKey(name: 'protein_per_100g', fromJson: _doubleFromJson)
  double get proteinPer100g;
  @override
  @JsonKey(name: 'lemak_per_100g', fromJson: _doubleFromJson)
  double get fatPer100g;
  @override
  @JsonKey(name: 'karbohidrat_per_100g', fromJson: _doubleFromJson)
  double get carbsPer100g;
  @override
  @JsonKey(name: 'serat_per_100g', fromJson: _doubleFromJson)
  double get fiberPer100g;
  @override
  @JsonKey(name: 'label_ml')
  String? get labelMl;

  /// Create a copy of FoodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodModelImplCopyWith<_$FoodModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
