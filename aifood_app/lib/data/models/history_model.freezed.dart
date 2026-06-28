// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HistoryModel _$HistoryModelFromJson(Map<String, dynamic> json) {
  return _HistoryModel.fromJson(json);
}

/// @nodoc
mixin _$HistoryModel {
  @JsonKey(fromJson: _intFromJson)
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _intFromJson)
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'food_id', fromJson: _intFromJson)
  int get foodId => throw _privateConstructorUsedError;
  @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
  double get portionGrams => throw _privateConstructorUsedError;
  @JsonKey(name: 'kalori', fromJson: _doubleFromJson)
  double get calories => throw _privateConstructorUsedError;
  @JsonKey(name: 'protein', fromJson: _doubleFromJson)
  double get protein => throw _privateConstructorUsedError;
  @JsonKey(name: 'lemak', fromJson: _doubleFromJson)
  double get fat => throw _privateConstructorUsedError;
  @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson)
  double get carbs => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
  double? get confidenceScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
  DateTime get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'food', fromJson: _foodNameFromJson)
  String get foodName => throw _privateConstructorUsedError;

  /// Serializes this HistoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoryModelCopyWith<HistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryModelCopyWith<$Res> {
  factory $HistoryModelCopyWith(
    HistoryModel value,
    $Res Function(HistoryModel) then,
  ) = _$HistoryModelCopyWithImpl<$Res, HistoryModel>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _intFromJson) int id,
    @JsonKey(name: 'user_id', fromJson: _intFromJson) int userId,
    @JsonKey(name: 'food_id', fromJson: _intFromJson) int foodId,
    @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson) double portionGrams,
    @JsonKey(name: 'kalori', fromJson: _doubleFromJson) double calories,
    @JsonKey(name: 'protein', fromJson: _doubleFromJson) double protein,
    @JsonKey(name: 'lemak', fromJson: _doubleFromJson) double fat,
    @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson) double carbs,
    @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
    double? confidenceScore,
    @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
    DateTime timestamp,
    @JsonKey(name: 'food', fromJson: _foodNameFromJson) String foodName,
  });
}

/// @nodoc
class _$HistoryModelCopyWithImpl<$Res, $Val extends HistoryModel>
    implements $HistoryModelCopyWith<$Res> {
  _$HistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? foodId = null,
    Object? portionGrams = null,
    Object? calories = null,
    Object? protein = null,
    Object? fat = null,
    Object? carbs = null,
    Object? confidenceScore = freezed,
    Object? timestamp = null,
    Object? foodName = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            foodId: null == foodId
                ? _value.foodId
                : foodId // ignore: cast_nullable_to_non_nullable
                      as int,
            portionGrams: null == portionGrams
                ? _value.portionGrams
                : portionGrams // ignore: cast_nullable_to_non_nullable
                      as double,
            calories: null == calories
                ? _value.calories
                : calories // ignore: cast_nullable_to_non_nullable
                      as double,
            protein: null == protein
                ? _value.protein
                : protein // ignore: cast_nullable_to_non_nullable
                      as double,
            fat: null == fat
                ? _value.fat
                : fat // ignore: cast_nullable_to_non_nullable
                      as double,
            carbs: null == carbs
                ? _value.carbs
                : carbs // ignore: cast_nullable_to_non_nullable
                      as double,
            confidenceScore: freezed == confidenceScore
                ? _value.confidenceScore
                : confidenceScore // ignore: cast_nullable_to_non_nullable
                      as double?,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            foodName: null == foodName
                ? _value.foodName
                : foodName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HistoryModelImplCopyWith<$Res>
    implements $HistoryModelCopyWith<$Res> {
  factory _$$HistoryModelImplCopyWith(
    _$HistoryModelImpl value,
    $Res Function(_$HistoryModelImpl) then,
  ) = __$$HistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _intFromJson) int id,
    @JsonKey(name: 'user_id', fromJson: _intFromJson) int userId,
    @JsonKey(name: 'food_id', fromJson: _intFromJson) int foodId,
    @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson) double portionGrams,
    @JsonKey(name: 'kalori', fromJson: _doubleFromJson) double calories,
    @JsonKey(name: 'protein', fromJson: _doubleFromJson) double protein,
    @JsonKey(name: 'lemak', fromJson: _doubleFromJson) double fat,
    @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson) double carbs,
    @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
    double? confidenceScore,
    @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
    DateTime timestamp,
    @JsonKey(name: 'food', fromJson: _foodNameFromJson) String foodName,
  });
}

/// @nodoc
class __$$HistoryModelImplCopyWithImpl<$Res>
    extends _$HistoryModelCopyWithImpl<$Res, _$HistoryModelImpl>
    implements _$$HistoryModelImplCopyWith<$Res> {
  __$$HistoryModelImplCopyWithImpl(
    _$HistoryModelImpl _value,
    $Res Function(_$HistoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? foodId = null,
    Object? portionGrams = null,
    Object? calories = null,
    Object? protein = null,
    Object? fat = null,
    Object? carbs = null,
    Object? confidenceScore = freezed,
    Object? timestamp = null,
    Object? foodName = null,
  }) {
    return _then(
      _$HistoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        foodId: null == foodId
            ? _value.foodId
            : foodId // ignore: cast_nullable_to_non_nullable
                  as int,
        portionGrams: null == portionGrams
            ? _value.portionGrams
            : portionGrams // ignore: cast_nullable_to_non_nullable
                  as double,
        calories: null == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as double,
        protein: null == protein
            ? _value.protein
            : protein // ignore: cast_nullable_to_non_nullable
                  as double,
        fat: null == fat
            ? _value.fat
            : fat // ignore: cast_nullable_to_non_nullable
                  as double,
        carbs: null == carbs
            ? _value.carbs
            : carbs // ignore: cast_nullable_to_non_nullable
                  as double,
        confidenceScore: freezed == confidenceScore
            ? _value.confidenceScore
            : confidenceScore // ignore: cast_nullable_to_non_nullable
                  as double?,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        foodName: null == foodName
            ? _value.foodName
            : foodName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoryModelImpl implements _HistoryModel {
  const _$HistoryModelImpl({
    @JsonKey(fromJson: _intFromJson) required this.id,
    @JsonKey(name: 'user_id', fromJson: _intFromJson) required this.userId,
    @JsonKey(name: 'food_id', fromJson: _intFromJson) required this.foodId,
    @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
    required this.portionGrams,
    @JsonKey(name: 'kalori', fromJson: _doubleFromJson) required this.calories,
    @JsonKey(name: 'protein', fromJson: _doubleFromJson) required this.protein,
    @JsonKey(name: 'lemak', fromJson: _doubleFromJson) required this.fat,
    @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson)
    required this.carbs,
    @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
    this.confidenceScore,
    @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
    required this.timestamp,
    @JsonKey(name: 'food', fromJson: _foodNameFromJson) required this.foodName,
  });

  factory _$HistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoryModelImplFromJson(json);

  @override
  @JsonKey(fromJson: _intFromJson)
  final int id;
  @override
  @JsonKey(name: 'user_id', fromJson: _intFromJson)
  final int userId;
  @override
  @JsonKey(name: 'food_id', fromJson: _intFromJson)
  final int foodId;
  @override
  @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
  final double portionGrams;
  @override
  @JsonKey(name: 'kalori', fromJson: _doubleFromJson)
  final double calories;
  @override
  @JsonKey(name: 'protein', fromJson: _doubleFromJson)
  final double protein;
  @override
  @JsonKey(name: 'lemak', fromJson: _doubleFromJson)
  final double fat;
  @override
  @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson)
  final double carbs;
  @override
  @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
  final double? confidenceScore;
  @override
  @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
  final DateTime timestamp;
  @override
  @JsonKey(name: 'food', fromJson: _foodNameFromJson)
  final String foodName;

  @override
  String toString() {
    return 'HistoryModel(id: $id, userId: $userId, foodId: $foodId, portionGrams: $portionGrams, calories: $calories, protein: $protein, fat: $fat, carbs: $carbs, confidenceScore: $confidenceScore, timestamp: $timestamp, foodName: $foodName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.foodId, foodId) || other.foodId == foodId) &&
            (identical(other.portionGrams, portionGrams) ||
                other.portionGrams == portionGrams) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.fat, fat) || other.fat == fat) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.foodName, foodName) ||
                other.foodName == foodName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    foodId,
    portionGrams,
    calories,
    protein,
    fat,
    carbs,
    confidenceScore,
    timestamp,
    foodName,
  );

  /// Create a copy of HistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoryModelImplCopyWith<_$HistoryModelImpl> get copyWith =>
      __$$HistoryModelImplCopyWithImpl<_$HistoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoryModelImplToJson(this);
  }
}

abstract class _HistoryModel implements HistoryModel {
  const factory _HistoryModel({
    @JsonKey(fromJson: _intFromJson) required final int id,
    @JsonKey(name: 'user_id', fromJson: _intFromJson) required final int userId,
    @JsonKey(name: 'food_id', fromJson: _intFromJson) required final int foodId,
    @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
    required final double portionGrams,
    @JsonKey(name: 'kalori', fromJson: _doubleFromJson)
    required final double calories,
    @JsonKey(name: 'protein', fromJson: _doubleFromJson)
    required final double protein,
    @JsonKey(name: 'lemak', fromJson: _doubleFromJson)
    required final double fat,
    @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson)
    required final double carbs,
    @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
    final double? confidenceScore,
    @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
    required final DateTime timestamp,
    @JsonKey(name: 'food', fromJson: _foodNameFromJson)
    required final String foodName,
  }) = _$HistoryModelImpl;

  factory _HistoryModel.fromJson(Map<String, dynamic> json) =
      _$HistoryModelImpl.fromJson;

  @override
  @JsonKey(fromJson: _intFromJson)
  int get id;
  @override
  @JsonKey(name: 'user_id', fromJson: _intFromJson)
  int get userId;
  @override
  @JsonKey(name: 'food_id', fromJson: _intFromJson)
  int get foodId;
  @override
  @JsonKey(name: 'porsi_gram', fromJson: _doubleFromJson)
  double get portionGrams;
  @override
  @JsonKey(name: 'kalori', fromJson: _doubleFromJson)
  double get calories;
  @override
  @JsonKey(name: 'protein', fromJson: _doubleFromJson)
  double get protein;
  @override
  @JsonKey(name: 'lemak', fromJson: _doubleFromJson)
  double get fat;
  @override
  @JsonKey(name: 'karbohidrat', fromJson: _doubleFromJson)
  double get carbs;
  @override
  @JsonKey(name: 'confidence_score', fromJson: _nullableDoubleFromJson)
  double? get confidenceScore;
  @override
  @JsonKey(name: 'waktu_konsumsi', fromJson: _dateTimeFromJson)
  DateTime get timestamp;
  @override
  @JsonKey(name: 'food', fromJson: _foodNameFromJson)
  String get foodName;

  /// Create a copy of HistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoryModelImplCopyWith<_$HistoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
