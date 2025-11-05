import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:lingoacademy/src/presentation/cubit/onboarding/onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  int currentIndex = 0;
  OnboardingCubit() : super(OnboardingInitinalState());

  nextpage() async {
    currentIndex++;
    await Haptics.vibrate(HapticsType.medium);
    emit(OnboardingNextState());
  }

  backPage() async {
    await Haptics.vibrate(HapticsType.light);
    if (currentIndex > 0) {
      currentIndex--;
      emit(OnboardingBackState());
    }
  }
}
