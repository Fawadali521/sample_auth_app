// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speaking_dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SpeakingDashboardEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpeakingDashboardEventCopyWith<$Res> {
  factory $SpeakingDashboardEventCopyWith(SpeakingDashboardEvent value,
          $Res Function(SpeakingDashboardEvent) then) =
      _$SpeakingDashboardEventCopyWithImpl<$Res, SpeakingDashboardEvent>;
}

/// @nodoc
class _$SpeakingDashboardEventCopyWithImpl<$Res,
        $Val extends SpeakingDashboardEvent>
    implements $SpeakingDashboardEventCopyWith<$Res> {
  _$SpeakingDashboardEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ToggleTutorModeImplCopyWith<$Res> {
  factory _$$ToggleTutorModeImplCopyWith(_$ToggleTutorModeImpl value,
          $Res Function(_$ToggleTutorModeImpl) then) =
      __$$ToggleTutorModeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isSwitchedTutor});
}

/// @nodoc
class __$$ToggleTutorModeImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res, _$ToggleTutorModeImpl>
    implements _$$ToggleTutorModeImplCopyWith<$Res> {
  __$$ToggleTutorModeImplCopyWithImpl(
      _$ToggleTutorModeImpl _value, $Res Function(_$ToggleTutorModeImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSwitchedTutor = null,
  }) {
    return _then(_$ToggleTutorModeImpl(
      null == isSwitchedTutor
          ? _value.isSwitchedTutor
          : isSwitchedTutor // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ToggleTutorModeImpl implements ToggleTutorMode {
  const _$ToggleTutorModeImpl(this.isSwitchedTutor);

  @override
  final bool isSwitchedTutor;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.toggleTutorMode(isSwitchedTutor: $isSwitchedTutor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleTutorModeImpl &&
            (identical(other.isSwitchedTutor, isSwitchedTutor) ||
                other.isSwitchedTutor == isSwitchedTutor));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isSwitchedTutor);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleTutorModeImplCopyWith<_$ToggleTutorModeImpl> get copyWith =>
      __$$ToggleTutorModeImplCopyWithImpl<_$ToggleTutorModeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return toggleTutorMode(isSwitchedTutor);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return toggleTutorMode?.call(isSwitchedTutor);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleTutorMode != null) {
      return toggleTutorMode(isSwitchedTutor);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return toggleTutorMode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return toggleTutorMode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleTutorMode != null) {
      return toggleTutorMode(this);
    }
    return orElse();
  }
}

abstract class ToggleTutorMode implements SpeakingDashboardEvent {
  const factory ToggleTutorMode(final bool isSwitchedTutor) =
      _$ToggleTutorModeImpl;

  bool get isSwitchedTutor;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleTutorModeImplCopyWith<_$ToggleTutorModeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleTimedModeImplCopyWith<$Res> {
  factory _$$ToggleTimedModeImplCopyWith(_$ToggleTimedModeImpl value,
          $Res Function(_$ToggleTimedModeImpl) then) =
      __$$ToggleTimedModeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isSwitchedTimed});
}

/// @nodoc
class __$$ToggleTimedModeImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res, _$ToggleTimedModeImpl>
    implements _$$ToggleTimedModeImplCopyWith<$Res> {
  __$$ToggleTimedModeImplCopyWithImpl(
      _$ToggleTimedModeImpl _value, $Res Function(_$ToggleTimedModeImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSwitchedTimed = null,
  }) {
    return _then(_$ToggleTimedModeImpl(
      null == isSwitchedTimed
          ? _value.isSwitchedTimed
          : isSwitchedTimed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ToggleTimedModeImpl implements ToggleTimedMode {
  const _$ToggleTimedModeImpl(this.isSwitchedTimed);

  @override
  final bool isSwitchedTimed;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.toggleTimedMode(isSwitchedTimed: $isSwitchedTimed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleTimedModeImpl &&
            (identical(other.isSwitchedTimed, isSwitchedTimed) ||
                other.isSwitchedTimed == isSwitchedTimed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isSwitchedTimed);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleTimedModeImplCopyWith<_$ToggleTimedModeImpl> get copyWith =>
      __$$ToggleTimedModeImplCopyWithImpl<_$ToggleTimedModeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return toggleTimedMode(isSwitchedTimed);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return toggleTimedMode?.call(isSwitchedTimed);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleTimedMode != null) {
      return toggleTimedMode(isSwitchedTimed);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return toggleTimedMode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return toggleTimedMode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleTimedMode != null) {
      return toggleTimedMode(this);
    }
    return orElse();
  }
}

abstract class ToggleTimedMode implements SpeakingDashboardEvent {
  const factory ToggleTimedMode(final bool isSwitchedTimed) =
      _$ToggleTimedModeImpl;

  bool get isSwitchedTimed;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleTimedModeImplCopyWith<_$ToggleTimedModeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateSliderValueImplCopyWith<$Res> {
  factory _$$UpdateSliderValueImplCopyWith(_$UpdateSliderValueImpl value,
          $Res Function(_$UpdateSliderValueImpl) then) =
      __$$UpdateSliderValueImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double sliderValue});
}

/// @nodoc
class __$$UpdateSliderValueImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res, _$UpdateSliderValueImpl>
    implements _$$UpdateSliderValueImplCopyWith<$Res> {
  __$$UpdateSliderValueImplCopyWithImpl(_$UpdateSliderValueImpl _value,
      $Res Function(_$UpdateSliderValueImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sliderValue = null,
  }) {
    return _then(_$UpdateSliderValueImpl(
      null == sliderValue
          ? _value.sliderValue
          : sliderValue // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$UpdateSliderValueImpl implements UpdateSliderValue {
  const _$UpdateSliderValueImpl(this.sliderValue);

  @override
  final double sliderValue;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.updateSliderValue(sliderValue: $sliderValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSliderValueImpl &&
            (identical(other.sliderValue, sliderValue) ||
                other.sliderValue == sliderValue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, sliderValue);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSliderValueImplCopyWith<_$UpdateSliderValueImpl> get copyWith =>
      __$$UpdateSliderValueImplCopyWithImpl<_$UpdateSliderValueImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return updateSliderValue(sliderValue);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return updateSliderValue?.call(sliderValue);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (updateSliderValue != null) {
      return updateSliderValue(sliderValue);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return updateSliderValue(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return updateSliderValue?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (updateSliderValue != null) {
      return updateSliderValue(this);
    }
    return orElse();
  }
}

abstract class UpdateSliderValue implements SpeakingDashboardEvent {
  const factory UpdateSliderValue(final double sliderValue) =
      _$UpdateSliderValueImpl;

  double get sliderValue;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateSliderValueImplCopyWith<_$UpdateSliderValueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectPartImplCopyWith<$Res> {
  factory _$$SelectPartImplCopyWith(
          _$SelectPartImpl value, $Res Function(_$SelectPartImpl) then) =
      __$$SelectPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int partNumber});
}

/// @nodoc
class __$$SelectPartImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res, _$SelectPartImpl>
    implements _$$SelectPartImplCopyWith<$Res> {
  __$$SelectPartImplCopyWithImpl(
      _$SelectPartImpl _value, $Res Function(_$SelectPartImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partNumber = null,
  }) {
    return _then(_$SelectPartImpl(
      null == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SelectPartImpl implements SelectPart {
  const _$SelectPartImpl(this.partNumber);

  @override
  final int partNumber;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.selectPart(partNumber: $partNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectPartImpl &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, partNumber);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectPartImplCopyWith<_$SelectPartImpl> get copyWith =>
      __$$SelectPartImplCopyWithImpl<_$SelectPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return selectPart(partNumber);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return selectPart?.call(partNumber);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (selectPart != null) {
      return selectPart(partNumber);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return selectPart(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return selectPart?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (selectPart != null) {
      return selectPart(this);
    }
    return orElse();
  }
}

abstract class SelectPart implements SpeakingDashboardEvent {
  const factory SelectPart(final int partNumber) = _$SelectPartImpl;

  int get partNumber;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectPartImplCopyWith<_$SelectPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$IsActiveIndexAcadamicGenralImplCopyWith<$Res> {
  factory _$$IsActiveIndexAcadamicGenralImplCopyWith(
          _$IsActiveIndexAcadamicGenralImpl value,
          $Res Function(_$IsActiveIndexAcadamicGenralImpl) then) =
      __$$IsActiveIndexAcadamicGenralImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$IsActiveIndexAcadamicGenralImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res,
        _$IsActiveIndexAcadamicGenralImpl>
    implements _$$IsActiveIndexAcadamicGenralImplCopyWith<$Res> {
  __$$IsActiveIndexAcadamicGenralImplCopyWithImpl(
      _$IsActiveIndexAcadamicGenralImpl _value,
      $Res Function(_$IsActiveIndexAcadamicGenralImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
  }) {
    return _then(_$IsActiveIndexAcadamicGenralImpl(
      null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$IsActiveIndexAcadamicGenralImpl implements IsActiveIndexAcadamicGenral {
  const _$IsActiveIndexAcadamicGenralImpl(this.index);

  @override
  final int index;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.updateAcadamicGenralValue(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IsActiveIndexAcadamicGenralImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IsActiveIndexAcadamicGenralImplCopyWith<_$IsActiveIndexAcadamicGenralImpl>
      get copyWith => __$$IsActiveIndexAcadamicGenralImplCopyWithImpl<
          _$IsActiveIndexAcadamicGenralImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return updateAcadamicGenralValue(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return updateAcadamicGenralValue?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (updateAcadamicGenralValue != null) {
      return updateAcadamicGenralValue(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return updateAcadamicGenralValue(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return updateAcadamicGenralValue?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (updateAcadamicGenralValue != null) {
      return updateAcadamicGenralValue(this);
    }
    return orElse();
  }
}

abstract class IsActiveIndexAcadamicGenral implements SpeakingDashboardEvent {
  const factory IsActiveIndexAcadamicGenral(final int index) =
      _$IsActiveIndexAcadamicGenralImpl;

  int get index;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IsActiveIndexAcadamicGenralImplCopyWith<_$IsActiveIndexAcadamicGenralImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleQuestionTypeSelectionImplCopyWith<$Res> {
  factory _$$ToggleQuestionTypeSelectionImplCopyWith(
          _$ToggleQuestionTypeSelectionImpl value,
          $Res Function(_$ToggleQuestionTypeSelectionImpl) then) =
      __$$ToggleQuestionTypeSelectionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$ToggleQuestionTypeSelectionImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardEventCopyWithImpl<$Res,
        _$ToggleQuestionTypeSelectionImpl>
    implements _$$ToggleQuestionTypeSelectionImplCopyWith<$Res> {
  __$$ToggleQuestionTypeSelectionImplCopyWithImpl(
      _$ToggleQuestionTypeSelectionImpl _value,
      $Res Function(_$ToggleQuestionTypeSelectionImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$ToggleQuestionTypeSelectionImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ToggleQuestionTypeSelectionImpl implements ToggleQuestionTypeSelection {
  const _$ToggleQuestionTypeSelectionImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'SpeakingDashboardEvent.toggleQuestionTypeSelection(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleQuestionTypeSelectionImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleQuestionTypeSelectionImplCopyWith<_$ToggleQuestionTypeSelectionImpl>
      get copyWith => __$$ToggleQuestionTypeSelectionImplCopyWithImpl<
          _$ToggleQuestionTypeSelectionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isSwitchedTutor) toggleTutorMode,
    required TResult Function(bool isSwitchedTimed) toggleTimedMode,
    required TResult Function(double sliderValue) updateSliderValue,
    required TResult Function(int partNumber) selectPart,
    required TResult Function(int index) updateAcadamicGenralValue,
    required TResult Function(int id) toggleQuestionTypeSelection,
  }) {
    return toggleQuestionTypeSelection(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult? Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult? Function(double sliderValue)? updateSliderValue,
    TResult? Function(int partNumber)? selectPart,
    TResult? Function(int index)? updateAcadamicGenralValue,
    TResult? Function(int id)? toggleQuestionTypeSelection,
  }) {
    return toggleQuestionTypeSelection?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isSwitchedTutor)? toggleTutorMode,
    TResult Function(bool isSwitchedTimed)? toggleTimedMode,
    TResult Function(double sliderValue)? updateSliderValue,
    TResult Function(int partNumber)? selectPart,
    TResult Function(int index)? updateAcadamicGenralValue,
    TResult Function(int id)? toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleQuestionTypeSelection != null) {
      return toggleQuestionTypeSelection(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ToggleTutorMode value) toggleTutorMode,
    required TResult Function(ToggleTimedMode value) toggleTimedMode,
    required TResult Function(UpdateSliderValue value) updateSliderValue,
    required TResult Function(SelectPart value) selectPart,
    required TResult Function(IsActiveIndexAcadamicGenral value)
        updateAcadamicGenralValue,
    required TResult Function(ToggleQuestionTypeSelection value)
        toggleQuestionTypeSelection,
  }) {
    return toggleQuestionTypeSelection(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ToggleTutorMode value)? toggleTutorMode,
    TResult? Function(ToggleTimedMode value)? toggleTimedMode,
    TResult? Function(UpdateSliderValue value)? updateSliderValue,
    TResult? Function(SelectPart value)? selectPart,
    TResult? Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult? Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
  }) {
    return toggleQuestionTypeSelection?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ToggleTutorMode value)? toggleTutorMode,
    TResult Function(ToggleTimedMode value)? toggleTimedMode,
    TResult Function(UpdateSliderValue value)? updateSliderValue,
    TResult Function(SelectPart value)? selectPart,
    TResult Function(IsActiveIndexAcadamicGenral value)?
        updateAcadamicGenralValue,
    TResult Function(ToggleQuestionTypeSelection value)?
        toggleQuestionTypeSelection,
    required TResult orElse(),
  }) {
    if (toggleQuestionTypeSelection != null) {
      return toggleQuestionTypeSelection(this);
    }
    return orElse();
  }
}

abstract class ToggleQuestionTypeSelection implements SpeakingDashboardEvent {
  const factory ToggleQuestionTypeSelection(final int id) =
      _$ToggleQuestionTypeSelectionImpl;

  int get id;

  /// Create a copy of SpeakingDashboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleQuestionTypeSelectionImplCopyWith<_$ToggleQuestionTypeSelectionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SpeakingDashboardState {
  bool get isSwitchedTutor => throw _privateConstructorUsedError;
  bool get isSwitchedTimed => throw _privateConstructorUsedError;
  double get sliderValue => throw _privateConstructorUsedError;
  int get selectedPart => throw _privateConstructorUsedError;
  int get isActiveIndexAcadamicGenral => throw _privateConstructorUsedError;
  List<QuestionTypeModel> get questionTypes =>
      throw _privateConstructorUsedError;

  /// Create a copy of SpeakingDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpeakingDashboardStateCopyWith<SpeakingDashboardState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpeakingDashboardStateCopyWith<$Res> {
  factory $SpeakingDashboardStateCopyWith(SpeakingDashboardState value,
          $Res Function(SpeakingDashboardState) then) =
      _$SpeakingDashboardStateCopyWithImpl<$Res, SpeakingDashboardState>;
  @useResult
  $Res call(
      {bool isSwitchedTutor,
      bool isSwitchedTimed,
      double sliderValue,
      int selectedPart,
      int isActiveIndexAcadamicGenral,
      List<QuestionTypeModel> questionTypes});
}

/// @nodoc
class _$SpeakingDashboardStateCopyWithImpl<$Res,
        $Val extends SpeakingDashboardState>
    implements $SpeakingDashboardStateCopyWith<$Res> {
  _$SpeakingDashboardStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpeakingDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSwitchedTutor = null,
    Object? isSwitchedTimed = null,
    Object? sliderValue = null,
    Object? selectedPart = null,
    Object? isActiveIndexAcadamicGenral = null,
    Object? questionTypes = null,
  }) {
    return _then(_value.copyWith(
      isSwitchedTutor: null == isSwitchedTutor
          ? _value.isSwitchedTutor
          : isSwitchedTutor // ignore: cast_nullable_to_non_nullable
              as bool,
      isSwitchedTimed: null == isSwitchedTimed
          ? _value.isSwitchedTimed
          : isSwitchedTimed // ignore: cast_nullable_to_non_nullable
              as bool,
      sliderValue: null == sliderValue
          ? _value.sliderValue
          : sliderValue // ignore: cast_nullable_to_non_nullable
              as double,
      selectedPart: null == selectedPart
          ? _value.selectedPart
          : selectedPart // ignore: cast_nullable_to_non_nullable
              as int,
      isActiveIndexAcadamicGenral: null == isActiveIndexAcadamicGenral
          ? _value.isActiveIndexAcadamicGenral
          : isActiveIndexAcadamicGenral // ignore: cast_nullable_to_non_nullable
              as int,
      questionTypes: null == questionTypes
          ? _value.questionTypes
          : questionTypes // ignore: cast_nullable_to_non_nullable
              as List<QuestionTypeModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SpeakingDashboardStateImplCopyWith<$Res>
    implements $SpeakingDashboardStateCopyWith<$Res> {
  factory _$$SpeakingDashboardStateImplCopyWith(
          _$SpeakingDashboardStateImpl value,
          $Res Function(_$SpeakingDashboardStateImpl) then) =
      __$$SpeakingDashboardStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isSwitchedTutor,
      bool isSwitchedTimed,
      double sliderValue,
      int selectedPart,
      int isActiveIndexAcadamicGenral,
      List<QuestionTypeModel> questionTypes});
}

/// @nodoc
class __$$SpeakingDashboardStateImplCopyWithImpl<$Res>
    extends _$SpeakingDashboardStateCopyWithImpl<$Res,
        _$SpeakingDashboardStateImpl>
    implements _$$SpeakingDashboardStateImplCopyWith<$Res> {
  __$$SpeakingDashboardStateImplCopyWithImpl(
      _$SpeakingDashboardStateImpl _value,
      $Res Function(_$SpeakingDashboardStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeakingDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSwitchedTutor = null,
    Object? isSwitchedTimed = null,
    Object? sliderValue = null,
    Object? selectedPart = null,
    Object? isActiveIndexAcadamicGenral = null,
    Object? questionTypes = null,
  }) {
    return _then(_$SpeakingDashboardStateImpl(
      isSwitchedTutor: null == isSwitchedTutor
          ? _value.isSwitchedTutor
          : isSwitchedTutor // ignore: cast_nullable_to_non_nullable
              as bool,
      isSwitchedTimed: null == isSwitchedTimed
          ? _value.isSwitchedTimed
          : isSwitchedTimed // ignore: cast_nullable_to_non_nullable
              as bool,
      sliderValue: null == sliderValue
          ? _value.sliderValue
          : sliderValue // ignore: cast_nullable_to_non_nullable
              as double,
      selectedPart: null == selectedPart
          ? _value.selectedPart
          : selectedPart // ignore: cast_nullable_to_non_nullable
              as int,
      isActiveIndexAcadamicGenral: null == isActiveIndexAcadamicGenral
          ? _value.isActiveIndexAcadamicGenral
          : isActiveIndexAcadamicGenral // ignore: cast_nullable_to_non_nullable
              as int,
      questionTypes: null == questionTypes
          ? _value._questionTypes
          : questionTypes // ignore: cast_nullable_to_non_nullable
              as List<QuestionTypeModel>,
    ));
  }
}

/// @nodoc

class _$SpeakingDashboardStateImpl implements _SpeakingDashboardState {
  const _$SpeakingDashboardStateImpl(
      {this.isSwitchedTutor = false,
      this.isSwitchedTimed = false,
      this.sliderValue = 1.0,
      this.selectedPart = 1,
      this.isActiveIndexAcadamicGenral = 0,
      final List<QuestionTypeModel> questionTypes = const [
        QuestionTypeModel(
            id: 0, questionTypeText: 'Multiple Choice', isSelected: false),
        QuestionTypeModel(
            id: 1, questionTypeText: 'Yes / No / Not Given', isSelected: false),
        QuestionTypeModel(
            id: 2, questionTypeText: 'Matching Information', isSelected: false),
        QuestionTypeModel(
            id: 3, questionTypeText: 'Matching Headings', isSelected: false),
        QuestionTypeModel(
            id: 4,
            questionTypeText: 'True / False / Not Given',
            isSelected: false),
        QuestionTypeModel(
            id: 5, questionTypeText: 'Matching Features', isSelected: false),
        QuestionTypeModel(
            id: 6,
            questionTypeText: 'Matching Sentence Endings',
            isSelected: false),
        QuestionTypeModel(
            id: 7, questionTypeText: 'Sentence Completion', isSelected: false),
        QuestionTypeModel(
            id: 8, questionTypeText: 'Summary Completion', isSelected: false),
        QuestionTypeModel(
            id: 9, questionTypeText: 'Note Completion', isSelected: false),
        QuestionTypeModel(
            id: 10, questionTypeText: 'Table Completion', isSelected: false),
        QuestionTypeModel(
            id: 11,
            questionTypeText: 'Flow-Chart Completion',
            isSelected: false),
        QuestionTypeModel(
            id: 12, questionTypeText: 'Diagram Labelling', isSelected: false),
        QuestionTypeModel(
            id: 13,
            questionTypeText: 'Short-Answer Questions',
            isSelected: false)
      ]})
      : _questionTypes = questionTypes;

  @override
  @JsonKey()
  final bool isSwitchedTutor;
  @override
  @JsonKey()
  final bool isSwitchedTimed;
  @override
  @JsonKey()
  final double sliderValue;
  @override
  @JsonKey()
  final int selectedPart;
  @override
  @JsonKey()
  final int isActiveIndexAcadamicGenral;
  final List<QuestionTypeModel> _questionTypes;
  @override
  @JsonKey()
  List<QuestionTypeModel> get questionTypes {
    if (_questionTypes is EqualUnmodifiableListView) return _questionTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questionTypes);
  }

  @override
  String toString() {
    return 'SpeakingDashboardState(isSwitchedTutor: $isSwitchedTutor, isSwitchedTimed: $isSwitchedTimed, sliderValue: $sliderValue, selectedPart: $selectedPart, isActiveIndexAcadamicGenral: $isActiveIndexAcadamicGenral, questionTypes: $questionTypes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpeakingDashboardStateImpl &&
            (identical(other.isSwitchedTutor, isSwitchedTutor) ||
                other.isSwitchedTutor == isSwitchedTutor) &&
            (identical(other.isSwitchedTimed, isSwitchedTimed) ||
                other.isSwitchedTimed == isSwitchedTimed) &&
            (identical(other.sliderValue, sliderValue) ||
                other.sliderValue == sliderValue) &&
            (identical(other.selectedPart, selectedPart) ||
                other.selectedPart == selectedPart) &&
            (identical(other.isActiveIndexAcadamicGenral,
                    isActiveIndexAcadamicGenral) ||
                other.isActiveIndexAcadamicGenral ==
                    isActiveIndexAcadamicGenral) &&
            const DeepCollectionEquality()
                .equals(other._questionTypes, _questionTypes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isSwitchedTutor,
      isSwitchedTimed,
      sliderValue,
      selectedPart,
      isActiveIndexAcadamicGenral,
      const DeepCollectionEquality().hash(_questionTypes));

  /// Create a copy of SpeakingDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpeakingDashboardStateImplCopyWith<_$SpeakingDashboardStateImpl>
      get copyWith => __$$SpeakingDashboardStateImplCopyWithImpl<
          _$SpeakingDashboardStateImpl>(this, _$identity);
}

abstract class _SpeakingDashboardState implements SpeakingDashboardState {
  const factory _SpeakingDashboardState(
          {final bool isSwitchedTutor,
          final bool isSwitchedTimed,
          final double sliderValue,
          final int selectedPart,
          final int isActiveIndexAcadamicGenral,
          final List<QuestionTypeModel> questionTypes}) =
      _$SpeakingDashboardStateImpl;

  @override
  bool get isSwitchedTutor;
  @override
  bool get isSwitchedTimed;
  @override
  double get sliderValue;
  @override
  int get selectedPart;
  @override
  int get isActiveIndexAcadamicGenral;
  @override
  List<QuestionTypeModel> get questionTypes;

  /// Create a copy of SpeakingDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpeakingDashboardStateImplCopyWith<_$SpeakingDashboardStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
