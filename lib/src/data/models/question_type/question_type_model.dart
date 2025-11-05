import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_type_model.freezed.dart';
part 'question_type_model.g.dart';

@freezed
class QuestionTypeModel with _$QuestionTypeModel {
  const factory QuestionTypeModel({
    required int id,
    required String questionTypeText,
    required bool isSelected,
  }) = _QuestionTypeModel;

  factory QuestionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionTypeModelFromJson(json);
}
