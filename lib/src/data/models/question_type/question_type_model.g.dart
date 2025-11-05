// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionTypeModelImpl _$$QuestionTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuestionTypeModelImpl(
      id: (json['id'] as num).toInt(),
      questionTypeText: json['questionTypeText'] as String,
      isSelected: json['isSelected'] as bool,
    );

Map<String, dynamic> _$$QuestionTypeModelImplToJson(
        _$QuestionTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questionTypeText': instance.questionTypeText,
      'isSelected': instance.isSelected,
    };
