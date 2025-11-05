import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:lingoacademy/src/presentation/bloc/speaking_dashboard/speaking_dashboard_bloc.dart';

class SpeakingDashboardRepository {
  final SpeakingDashboardBloc bloc;

  SpeakingDashboardRepository(this.bloc);

  Future<void> vibrateAndToggleTimedMode(bool value) async {
    await Haptics.vibrate(HapticsType.medium);
    bloc.add(ToggleTimedMode(value));
  }

  Future<void> vibrateAndToggleTutorMode(bool value) async {
    await Haptics.vibrate(HapticsType.medium);
    bloc.add(ToggleTutorMode(value));
  }

  Future<void> vibrateAndUpdateSlider(double value) async {
    await Haptics.vibrate(HapticsType.heavy);
    bloc.add(UpdateSliderValue(value));
  }

  Future<void> vibrateLightly() async {
    await Haptics.vibrate(HapticsType.light);
  }

  Future<void> vibrateSuccess() async {
    await Haptics.vibrate(HapticsType.success);
  }

  Future<void> selectSectionPart(int value) async {
    await Haptics.vibrate(HapticsType.soft);
    bloc.add(SelectPart(value));
  }

  Future<void> selectionQuestionTypeReading(int value) async {
    await Haptics.vibrate(HapticsType.light);
    bloc.add(ToggleQuestionTypeSelection(value));
  }

  Future<void> changeAcadamicGenral(int value) async {
    await Haptics.vibrate(HapticsType.light);
    bloc.add(IsActiveIndexAcadamicGenral(value));
  }
}
