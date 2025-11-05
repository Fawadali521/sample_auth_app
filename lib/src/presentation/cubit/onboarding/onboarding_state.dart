abstract class OnboardingState {}

final class OnboardingInitinalState extends OnboardingState {}

final class OnboardingNextState extends OnboardingState {
  OnboardingNextState();
}

final class OnboardingBackState extends OnboardingState {
  OnboardingBackState();
}
