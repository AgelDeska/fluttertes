// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StatisticsModel _$StatisticsModelFromJson(Map<String, dynamic> json) {
  return _StatisticsModel.fromJson(json);
}

/// @nodoc
mixin _$StatisticsModel {
  @JsonKey(fromJson: _doubleFromJson)
  double get averageCalories => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson)
  double get totalCalories => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get nutritionDistribution =>
      throw _privateConstructorUsedError;
  List<String> get favoriteFood => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get mealTimeDistribution =>
      throw _privateConstructorUsedError;

  /// Serializes this StatisticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatisticsModelCopyWith<StatisticsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatisticsModelCopyWith<$Res> {
  factory $StatisticsModelCopyWith(
    StatisticsModel value,
    $Res Function(StatisticsModel) then,
  ) = _$StatisticsModelCopyWithImpl<$Res, StatisticsModel>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson) double averageCalories,
    @JsonKey(fromJson: _doubleFromJson) double totalCalories,
    @JsonKey(fromJson: _doubleMapFromJson)
    Map<String, double> nutritionDistribution,
    List<String> favoriteFood,
    @JsonKey(fromJson: _doubleMapFromJson)
    Map<String, double> mealTimeDistribution,
  });
}

/// @nodoc
class _$StatisticsModelCopyWithImpl<$Res, $Val extends StatisticsModel>
    implements $StatisticsModelCopyWith<$Res> {
  _$StatisticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? averageCalories = null,
    Object? totalCalories = null,
    Object? nutritionDistribution = null,
    Object? favoriteFood = null,
    Object? mealTimeDistribution = null,
  }) {
    return _then(
      _value.copyWith(
            averageCalories: null == averageCalories
                ? _value.averageCalories
                : averageCalories // ignore: cast_nullable_to_non_nullable
                      as double,
            totalCalories: null == totalCalories
                ? _value.totalCalories
                : totalCalories // ignore: cast_nullable_to_non_nullable
                      as double,
            nutritionDistribution: null == nutritionDistribution
                ? _value.nutritionDistribution
                : nutritionDistribution // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
            favoriteFood: null == favoriteFood
                ? _value.favoriteFood
                : favoriteFood // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            mealTimeDistribution: null == mealTimeDistribution
                ? _value.mealTimeDistribution
                : mealTimeDistribution // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatisticsModelImplCopyWith<$Res>
    implements $StatisticsModelCopyWith<$Res> {
  factory _$$StatisticsModelImplCopyWith(
    _$StatisticsModelImpl value,
    $Res Function(_$StatisticsModelImpl) then,
  ) = __$$StatisticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson) double averageCalories,
    @JsonKey(fromJson: _doubleFromJson) double totalCalories,
    @JsonKey(fromJson: _doubleMapFromJson)
    Map<String, double> nutritionDistribution,
    List<String> favoriteFood,
    @JsonKey(fromJson: _doubleMapFromJson)
    Map<String, double> mealTimeDistribution,
  });
}

/// @nodoc
class __$$StatisticsModelImplCopyWithImpl<$Res>
    extends _$StatisticsModelCopyWithImpl<$Res, _$StatisticsModelImpl>
    implements _$$StatisticsModelImplCopyWith<$Res> {
  __$$StatisticsModelImplCopyWithImpl(
    _$StatisticsModelImpl _value,
    $Res Function(_$StatisticsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? averageCalories = null,
    Object? totalCalories = null,
    Object? nutritionDistribution = null,
    Object? favoriteFood = null,
    Object? mealTimeDistribution = null,
  }) {
    return _then(
      _$StatisticsModelImpl(
        averageCalories: null == averageCalories
            ? _value.averageCalories
            : averageCalories // ignore: cast_nullable_to_non_nullable
                  as double,
        totalCalories: null == totalCalories
            ? _value.totalCalories
            : totalCalories // ignore: cast_nullable_to_non_nullable
                  as double,
        nutritionDistribution: null == nutritionDistribution
            ? _value._nutritionDistribution
            : nutritionDistribution // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
        favoriteFood: null == favoriteFood
            ? _value._favoriteFood
            : favoriteFood // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        mealTimeDistribution: null == mealTimeDistribution
            ? _value._mealTimeDistribution
            : mealTimeDistribution // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StatisticsModelImpl implements _StatisticsModel {
  const _$StatisticsModelImpl({
    @JsonKey(fromJson: _doubleFromJson) required this.averageCalories,
    @JsonKey(fromJson: _doubleFromJson) required this.totalCalories,
    @JsonKey(fromJson: _doubleMapFromJson)
    required final Map<String, double> nutritionDistribution,
    required final List<String> favoriteFood,
    @JsonKey(fromJson: _doubleMapFromJson)
    required final Map<String, double> mealTimeDistribution,
  }) : _nutritionDistribution = nutritionDistribution,
       _favoriteFood = favoriteFood,
       _mealTimeDistribution = mealTimeDistribution;

  factory _$StatisticsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatisticsModelImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson)
  final double averageCalories;
  @override
  @JsonKey(fromJson: _doubleFromJson)
  final double totalCalories;
  final Map<String, double> _nutritionDistribution;
  @override
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get nutritionDistribution {
    if (_nutritionDistribution is EqualUnmodifiableMapView)
      return _nutritionDistribution;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_nutritionDistribution);
  }

  final List<String> _favoriteFood;
  @override
  List<String> get favoriteFood {
    if (_favoriteFood is EqualUnmodifiableListView) return _favoriteFood;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteFood);
  }

  final Map<String, double> _mealTimeDistribution;
  @override
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get mealTimeDistribution {
    if (_mealTimeDistribution is EqualUnmodifiableMapView)
      return _mealTimeDistribution;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_mealTimeDistribution);
  }

  @override
  String toString() {
    return 'StatisticsModel(averageCalories: $averageCalories, totalCalories: $totalCalories, nutritionDistribution: $nutritionDistribution, favoriteFood: $favoriteFood, mealTimeDistribution: $mealTimeDistribution)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatisticsModelImpl &&
            (identical(other.averageCalories, averageCalories) ||
                other.averageCalories == averageCalories) &&
            (identical(other.totalCalories, totalCalories) ||
                other.totalCalories == totalCalories) &&
            const DeepCollectionEquality().equals(
              other._nutritionDistribution,
              _nutritionDistribution,
            ) &&
            const DeepCollectionEquality().equals(
              other._favoriteFood,
              _favoriteFood,
            ) &&
            const DeepCollectionEquality().equals(
              other._mealTimeDistribution,
              _mealTimeDistribution,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    averageCalories,
    totalCalories,
    const DeepCollectionEquality().hash(_nutritionDistribution),
    const DeepCollectionEquality().hash(_favoriteFood),
    const DeepCollectionEquality().hash(_mealTimeDistribution),
  );

  /// Create a copy of StatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatisticsModelImplCopyWith<_$StatisticsModelImpl> get copyWith =>
      __$$StatisticsModelImplCopyWithImpl<_$StatisticsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StatisticsModelImplToJson(this);
  }
}

abstract class _StatisticsModel implements StatisticsModel {
  const factory _StatisticsModel({
    @JsonKey(fromJson: _doubleFromJson) required final double averageCalories,
    @JsonKey(fromJson: _doubleFromJson) required final double totalCalories,
    @JsonKey(fromJson: _doubleMapFromJson)
    required final Map<String, double> nutritionDistribution,
    required final List<String> favoriteFood,
    @JsonKey(fromJson: _doubleMapFromJson)
    required final Map<String, double> mealTimeDistribution,
  }) = _$StatisticsModelImpl;

  factory _StatisticsModel.fromJson(Map<String, dynamic> json) =
      _$StatisticsModelImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson)
  double get averageCalories;
  @override
  @JsonKey(fromJson: _doubleFromJson)
  double get totalCalories;
  @override
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get nutritionDistribution;
  @override
  List<String> get favoriteFood;
  @override
  @JsonKey(fromJson: _doubleMapFromJson)
  Map<String, double> get mealTimeDistribution;

  /// Create a copy of StatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatisticsModelImplCopyWith<_$StatisticsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
