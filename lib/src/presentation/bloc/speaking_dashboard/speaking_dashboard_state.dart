part of 'speaking_dashboard_bloc.dart';

@freezed
class SpeakingDashboardState with _$SpeakingDashboardState {
  const factory SpeakingDashboardState({
    @Default(false) bool isSwitchedTutor,
    @Default(false) bool isSwitchedTimed,
    @Default(1.0) double sliderValue,
    @Default(1) int selectedPart,
    @Default(0) int isActiveIndexAcadamicGenral,
    @Default([
      QuestionTypeModel(id: 0, questionTypeText: 'Multiple Choice', isSelected: false),
      QuestionTypeModel(id: 1, questionTypeText: 'Yes / No / Not Given', isSelected: false),
      QuestionTypeModel(id: 2, questionTypeText: 'Matching Information', isSelected: false),
      QuestionTypeModel(id: 3, questionTypeText: 'Matching Headings', isSelected: false),
      QuestionTypeModel(id: 4, questionTypeText: 'True / False / Not Given', isSelected: false),
      QuestionTypeModel(id: 5, questionTypeText: 'Matching Features', isSelected: false),
      QuestionTypeModel(id: 6, questionTypeText: 'Matching Sentence Endings', isSelected: false),
      QuestionTypeModel(id: 7, questionTypeText: 'Sentence Completion', isSelected: false),
      QuestionTypeModel(id: 8, questionTypeText: 'Summary Completion', isSelected: false),
      QuestionTypeModel(id: 9, questionTypeText: 'Note Completion', isSelected: false),
      QuestionTypeModel(id: 10, questionTypeText: 'Table Completion', isSelected: false),
      QuestionTypeModel(id: 11, questionTypeText: 'Flow-Chart Completion', isSelected: false),
      QuestionTypeModel(id: 12, questionTypeText: 'Diagram Labelling', isSelected: false),
      QuestionTypeModel(id: 13, questionTypeText: 'Short-Answer Questions', isSelected: false),
    ])
    List<QuestionTypeModel> questionTypes,
  }) = _SpeakingDashboardState;
}
