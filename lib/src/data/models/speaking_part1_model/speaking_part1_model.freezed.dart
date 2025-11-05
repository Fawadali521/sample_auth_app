// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speaking_part1_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SpeakingPart1Model _$SpeakingPart1ModelFromJson(Map<String, dynamic> json) {
  return _SpeakingPart1Model.fromJson(json);
}

/// @nodoc
mixin _$SpeakingPart1Model {
  int? get id => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  List<double>? get waveData => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;

  /// Serializes this SpeakingPart1Model to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpeakingPart1Model
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpeakingPart1ModelCopyWith<SpeakingPart1Model> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpeakingPart1ModelCopyWith<$Res> {
  factory $SpeakingPart1ModelCopyWith(
          SpeakingPart1Model value, $Res Function(SpeakingPart1Model) then) =
      _$SpeakingPart1ModelCopyWithImpl<$Res, SpeakingPart1Model>;
  @useResult
  $Res call(
      {int? id,
      String? text,
      String? role,
      List<double>? waveData,
      String? path});
}

/// @nodoc
class _$SpeakingPart1ModelCopyWithImpl<$Res, $Val extends SpeakingPart1Model>
    implements $SpeakingPart1ModelCopyWith<$Res> {
  _$SpeakingPart1ModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpeakingPart1Model
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? role = freezed,
    Object? waveData = freezed,
    Object? path = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      waveData: freezed == waveData
          ? _value.waveData
          : waveData // ignore: cast_nullable_to_non_nullable
              as List<double>?,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SpeakingPart1ModelImplCopyWith<$Res>
    implements $SpeakingPart1ModelCopyWith<$Res> {
  factory _$$SpeakingPart1ModelImplCopyWith(_$SpeakingPart1ModelImpl value,
          $Res Function(_$SpeakingPart1ModelImpl) then) =
      __$$SpeakingPart1ModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String? text,
      String? role,
      List<double>? waveData,
      String? path});
}

/// @nodoc
class __$$SpeakingPart1ModelImplCopyWithImpl<$Res>
    extends _$SpeakingPart1ModelCopyWithImpl<$Res, _$SpeakingPart1ModelImpl>
    implements _$$SpeakingPart1ModelImplCopyWith<$Res> {
  __$$SpeakingPart1ModelImplCopyWithImpl(_$SpeakingPart1ModelImpl _value,
      $Res Function(_$SpeakingPart1ModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingPart1Model
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? role = freezed,
    Object? waveData = freezed,
    Object? path = freezed,
  }) {
    return _then(_$SpeakingPart1ModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      waveData: freezed == waveData
          ? _value._waveData
          : waveData // ignore: cast_nullable_to_non_nullable
              as List<double>?,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpeakingPart1ModelImpl implements _SpeakingPart1Model {
  const _$SpeakingPart1ModelImpl(
      {this.id,
      this.text,
      this.role,
      final List<double>? waveData,
      this.path = ""})
      : _waveData = waveData;

  factory _$SpeakingPart1ModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpeakingPart1ModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? text;
  @override
  final String? role;
  final List<double>? _waveData;
  @override
  List<double>? get waveData {
    final value = _waveData;
    if (value == null) return null;
    if (_waveData is EqualUnmodifiableListView) return _waveData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final String? path;

  @override
  String toString() {
    return 'SpeakingPart1Model(id: $id, text: $text, role: $role, waveData: $waveData, path: $path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpeakingPart1ModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other._waveData, _waveData) &&
            (identical(other.path, path) || other.path == path));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, text, role,
      const DeepCollectionEquality().hash(_waveData), path);

  /// Create a copy of SpeakingPart1Model
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpeakingPart1ModelImplCopyWith<_$SpeakingPart1ModelImpl> get copyWith =>
      __$$SpeakingPart1ModelImplCopyWithImpl<_$SpeakingPart1ModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpeakingPart1ModelImplToJson(
      this,
    );
  }
}

abstract class _SpeakingPart1Model implements SpeakingPart1Model {
  const factory _SpeakingPart1Model(
      {final int? id,
      final String? text,
      final String? role,
      final List<double>? waveData,
      final String? path}) = _$SpeakingPart1ModelImpl;

  factory _SpeakingPart1Model.fromJson(Map<String, dynamic> json) =
      _$SpeakingPart1ModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get text;
  @override
  String? get role;
  @override
  List<double>? get waveData;
  @override
  String? get path;

  /// Create a copy of SpeakingPart1Model
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpeakingPart1ModelImplCopyWith<_$SpeakingPart1ModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
