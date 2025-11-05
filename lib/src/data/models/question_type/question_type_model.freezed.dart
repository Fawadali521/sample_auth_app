// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_type_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuestionTypeModel _$QuestionTypeModelFromJson(Map<String, dynamic> json) {
  return _QuestionTypeModel.fromJson(json);
}

/// @nodoc
mixin _$QuestionTypeModel {
  int get id => throw _privateConstructorUsedError;
  String get questionTypeText => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this QuestionTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionTypeModelCopyWith<QuestionTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionTypeModelCopyWith<$Res> {
  factory $QuestionTypeModelCopyWith(
          QuestionTypeModel value, $Res Function(QuestionTypeModel) then) =
      _$QuestionTypeModelCopyWithImpl<$Res, QuestionTypeModel>;
  @useResult
  $Res call({int id, String questionTypeText, bool isSelected});
}

/// @nodoc
class _$QuestionTypeModelCopyWithImpl<$Res, $Val extends QuestionTypeModel>
    implements $QuestionTypeModelCopyWith<$Res> {
  _$QuestionTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionTypeText = null,
    Object? isSelected = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      questionTypeText: null == questionTypeText
          ? _value.questionTypeText
          : questionTypeText // ignore: cast_nullable_to_non_nullable
              as String,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionTypeModelImplCopyWith<$Res>
    implements $QuestionTypeModelCopyWith<$Res> {
  factory _$$QuestionTypeModelImplCopyWith(_$QuestionTypeModelImpl value,
          $Res Function(_$QuestionTypeModelImpl) then) =
      __$$QuestionTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String questionTypeText, bool isSelected});
}

/// @nodoc
class __$$QuestionTypeModelImplCopyWithImpl<$Res>
    extends _$QuestionTypeModelCopyWithImpl<$Res, _$QuestionTypeModelImpl>
    implements _$$QuestionTypeModelImplCopyWith<$Res> {
  __$$QuestionTypeModelImplCopyWithImpl(_$QuestionTypeModelImpl _value,
      $Res Function(_$QuestionTypeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? questionTypeText = null,
    Object? isSelected = null,
  }) {
    return _then(_$QuestionTypeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      questionTypeText: null == questionTypeText
          ? _value.questionTypeText
          : questionTypeText // ignore: cast_nullable_to_non_nullable
              as String,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionTypeModelImpl implements _QuestionTypeModel {
  const _$QuestionTypeModelImpl(
      {required this.id,
      required this.questionTypeText,
      required this.isSelected});

  factory _$QuestionTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionTypeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String questionTypeText;
  @override
  final bool isSelected;

  @override
  String toString() {
    return 'QuestionTypeModel(id: $id, questionTypeText: $questionTypeText, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.questionTypeText, questionTypeText) ||
                other.questionTypeText == questionTypeText) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, questionTypeText, isSelected);

  /// Create a copy of QuestionTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionTypeModelImplCopyWith<_$QuestionTypeModelImpl> get copyWith =>
      __$$QuestionTypeModelImplCopyWithImpl<_$QuestionTypeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionTypeModelImplToJson(
      this,
    );
  }
}

abstract class _QuestionTypeModel implements QuestionTypeModel {
  const factory _QuestionTypeModel(
      {required final int id,
      required final String questionTypeText,
      required final bool isSelected}) = _$QuestionTypeModelImpl;

  factory _QuestionTypeModel.fromJson(Map<String, dynamic> json) =
      _$QuestionTypeModelImpl.fromJson;

  @override
  int get id;
  @override
  String get questionTypeText;
  @override
  bool get isSelected;

  /// Create a copy of QuestionTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionTypeModelImplCopyWith<_$QuestionTypeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
