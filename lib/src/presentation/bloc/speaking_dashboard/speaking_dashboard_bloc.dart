import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lingoacademy/src/common/index.dart';

part 'speaking_dashboard_bloc.freezed.dart';
part 'speaking_dashboard_event.dart';
part 'speaking_dashboard_state.dart';

class SpeakingDashboardBloc
    extends Bloc<SpeakingDashboardEvent, SpeakingDashboardState> {
  SpeakingDashboardBloc() : super(const SpeakingDashboardState()) {
    on<ToggleTutorMode>((event, emit) {
      emit(state.copyWith(isSwitchedTutor: event.isSwitchedTutor));
    });

    on<ToggleTimedMode>((event, emit) {
      emit(state.copyWith(isSwitchedTimed: event.isSwitchedTimed));
    });

    on<UpdateSliderValue>((event, emit) {
      emit(state.copyWith(sliderValue: event.sliderValue));
    });

    on<SelectPart>((event, emit) {
      emit(state.copyWith(selectedPart: event.partNumber));
    });

    on<IsActiveIndexAcadamicGenral>((event, emit) {
      emit(state.copyWith(isActiveIndexAcadamicGenral: event.index));
    });

    on<ToggleQuestionTypeSelection>((event, emit) {
      final selectedCount =
          state.questionTypes.where((q) => q.isSelected).length;
      final selectedItem =
          state.questionTypes.firstWhere((q) => q.id == event.id);

      if (!selectedItem.isSelected && selectedCount >= 3) {
        customSnackBar(message: "You have already selected up to 3 types");
        return;
      }
      final updatedList = state.questionTypes.map((questionType) {
        if (questionType.id == event.id) {
          return questionType.copyWith(isSelected: !questionType.isSelected);
        }
        return questionType;
      }).toList();
      emit(state.copyWith(questionTypes: updatedList));
    });
  }
}
