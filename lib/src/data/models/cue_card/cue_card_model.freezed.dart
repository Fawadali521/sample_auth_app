// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cue_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CueCardModel _$CueCardModelFromJson(Map<String, dynamic> json) {
  return _CueCardModel.fromJson(json);
}

/// @nodoc
mixin _$CueCardModel {
  String? get mainTask => throw _privateConstructorUsedError;
  String? get question1 => throw _privateConstructorUsedError;
  String? get question2 => throw _privateConstructorUsedError;
  String? get question3 => throw _privateConstructorUsedError;
  String? get question4 => throw _privateConstructorUsedError;

  /// Serializes this CueCardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CueCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CueCardModelCopyWith<CueCardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CueCardModelCopyWith<$Res> {
  factory $CueCardModelCopyWith(
          CueCardModel value, $Res Function(CueCardModel) then) =
      _$CueCardModelCopyWithImpl<$Res, CueCardModel>;
  @useResult
  $Res call(
      {String? mainTask,
      String? question1,
      String? question2,
      String? question3,
      String? question4});
}

/// @nodoc
class _$CueCardModelCopyWithImpl<$Res, $Val extends CueCardModel>
    implements $CueCardModelCopyWith<$Res> {
  _$CueCardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CueCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mainTask = freezed,
    Object? question1 = freezed,
    Object? question2 = freezed,
    Object? question3 = freezed,
    Object? question4 = freezed,
  }) {
    return _then(_value.copyWith(
      mainTask: freezed == mainTask
          ? _value.mainTask
          : mainTask // ignore: cast_nullable_to_non_nullable
              as String?,
      question1: freezed == question1
          ? _value.question1
          : question1 // ignore: cast_nullable_to_non_nullable
              as String?,
      question2: freezed == question2
          ? _value.question2
          : question2 // ignore: cast_nullable_to_non_nullable
              as String?,
      question3: freezed == question3
          ? _value.question3
          : question3 // ignore: cast_nullable_to_non_nullable
              as String?,
      question4: freezed == question4
          ? _value.question4
          : question4 // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CueCardModelImplCopyWith<$Res>
    implements $CueCardModelCopyWith<$Res> {
  factory _$$CueCardModelImplCopyWith(
          _$CueCardModelImpl value, $Res Function(_$CueCardModelImpl) then) =
      __$$CueCardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? mainTask,
      String? question1,
      String? question2,
      String? question3,
      String? question4});
}

/// @nodoc
class __$$CueCardModelImplCopyWithImpl<$Res>
    extends _$CueCardModelCopyWithImpl<$Res, _$CueCardModelImpl>
    implements _$$CueCardModelImplCopyWith<$Res> {
  __$$CueCardModelImplCopyWithImpl(
      _$CueCardModelImpl _value, $Res Function(_$CueCardModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CueCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mainTask = freezed,
    Object? question1 = freezed,
    Object? question2 = freezed,
    Object? question3 = freezed,
    Object? question4 = freezed,
  }) {
    return _then(_$CueCardModelImpl(
      mainTask: freezed == mainTask
          ? _value.mainTask
          : mainTask // ignore: cast_nullable_to_non_nullable
              as String?,
      question1: freezed == question1
          ? _value.question1
          : question1 // ignore: cast_nullable_to_non_nullable
              as String?,
      question2: freezed == question2
          ? _value.question2
          : question2 // ignore: cast_nullable_to_non_nullable
              as String?,
      question3: freezed == question3
          ? _value.question3
          : question3 // ignore: cast_nullable_to_non_nullable
              as String?,
      question4: freezed == question4
          ? _value.question4
          : question4 // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CueCardModelImpl implements _CueCardModel {
  const _$CueCardModelImpl(
      {this.mainTask = "",
      this.question1 = "",
      this.question2 = "",
      this.question3 = "",
      this.question4 = ""});

  factory _$CueCardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CueCardModelImplFromJson(json);

  @override
  @JsonKey()
  final String? mainTask;
  @override
  @JsonKey()
  final String? question1;
  @override
  @JsonKey()
  final String? question2;
  @override
  @JsonKey()
  final String? question3;
  @override
  @JsonKey()
  final String? question4;

  @override
  String toString() {
    return 'CueCardModel(mainTask: $mainTask, question1: $question1, question2: $question2, question3: $question3, question4: $question4)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CueCardModelImpl &&
            (identical(other.mainTask, mainTask) ||
                other.mainTask == mainTask) &&
            (identical(other.question1, question1) ||
                other.question1 == question1) &&
            (identical(other.question2, question2) ||
                other.question2 == question2) &&
            (identical(other.question3, question3) ||
                other.question3 == question3) &&
            (identical(other.question4, question4) ||
                other.question4 == question4));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, mainTask, question1, question2, question3, question4);

  /// Create a copy of CueCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CueCardModelImplCopyWith<_$CueCardModelImpl> get copyWith =>
      __$$CueCardModelImplCopyWithImpl<_$CueCardModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CueCardModelImplToJson(
      this,
    );
  }
}

abstract class _CueCardModel implements CueCardModel {
  const factory _CueCardModel(
      {final String? mainTask,
      final String? question1,
      final String? question2,
      final String? question3,
      final String? question4}) = _$CueCardModelImpl;

  factory _CueCardModel.fromJson(Map<String, dynamic> json) =
      _$CueCardModelImpl.fromJson;

  @override
  String? get mainTask;
  @override
  String? get question1;
  @override
  String? get question2;
  @override
  String? get question3;
  @override
  String? get question4;

  /// Create a copy of CueCardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CueCardModelImplCopyWith<_$CueCardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
