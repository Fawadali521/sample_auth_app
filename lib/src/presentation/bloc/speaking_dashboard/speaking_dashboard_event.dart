part of 'speaking_dashboard_bloc.dart';

@freezed
class SpeakingDashboardEvent with _$SpeakingDashboardEvent {
  const factory SpeakingDashboardEvent.toggleTutorMode(bool isSwitchedTutor) =
      ToggleTutorMode;
  const factory SpeakingDashboardEvent.toggleTimedMode(bool isSwitchedTimed) =
      ToggleTimedMode;
  const factory SpeakingDashboardEvent.updateSliderValue(double sliderValue) =
      UpdateSliderValue;
  const factory SpeakingDashboardEvent.selectPart(int partNumber) = SelectPart;
  const factory SpeakingDashboardEvent.updateAcadamicGenralValue(int index  ) = IsActiveIndexAcadamicGenral;
  const factory SpeakingDashboardEvent.toggleQuestionTypeSelection(int id) =
      ToggleQuestionTypeSelection;
}
