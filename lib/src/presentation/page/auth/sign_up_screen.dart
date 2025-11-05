import 'package:lingoacademy/src/common/index.dart';
import 'package:lingoacademy/src/presentation/page/auth/components/password_suggestion.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;
  final log = CustomLogger(className: 'SignUpScreen');
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInFormBloc, SignInFormState>(
      listener: (context, state) {
        if (state.state == RequestState.loaded) {
          log.w('User Created: ${state.message}');
          if (state.message == "successful") {
            customSnackBar(message: "Successfully created account");
            GoRouter.of(context).push(AppRoutes.SUBSCRIPTION_ROUTE_PATH);
          } else {
            final errorMsg =
                AuthExceptionHandler.generateMessage(state.message);
            customSnackBar(message: errorMsg);
          }
        }
        if (state.state == RequestState.error) {
          log.e('Error: ${state.message}');
          customSnackBar(message: state.message);
        }
      },
      builder: (context, state) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Theme.of(context).scaffoldBackgroundColor,
            statusBarIconBrightness: Theme.of(context).brightness,
          ),
          child: SafeArea(
            child: ModalProgressHUD(
              inAsyncCall: state.state == RequestState.loading,
              progressIndicator: const CustomLoader(),
              child: Scaffold(
                resizeToAvoidBottomInset: false,
                body: Padding(
                  padding: EdgeInsets.symmetric(horizontal: SCREENPADDING18.w),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SignUpHeader(),
                        Spacer(flex: 2),
                        CustomTextFormField(
                          labelText: "Name",
                          hintText: 'Enter full name',
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(top: SPACE20),
                            child: Image.asset(
                              IconsAssets.EYE,
                              color: Theme.of(context).dividerColor,
                              height: ICONSIZE,
                              width: ICONSIZE,
                            ),
                          ),
                          onChanged: (v) {
                            context
                                .read<SignInFormBloc>()
                                .add(SignInFormEvent.nameOnChanged(v));
                          },
                        ),
                        SizedBox(height: SPACE10.h),
                        CustomTextFormField(
                          labelText: "Email",
                          hintText: 'Enter email address',
                          textInputType: TextInputType.emailAddress,
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(top: SPACE20),
                            child: Image.asset(
                              IconsAssets.EYE,
                              color: Theme.of(context).dividerColor,
                              height: ICONSIZE,
                              width: ICONSIZE,
                            ),
                          ),
                          onChanged: (v) {
                            context
                                .read<SignInFormBloc>()
                                .add(SignInFormEvent.emailOnChanged(v));
                          },
                        ),
                        SizedBox(height: SPACE10.h),
                        CustomTextFormField(
                          labelText: "Password",
                          obscureText: _obscureText,
                          hintText: 'Enter password',
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              await Haptics.vibrate(HapticsType.soft);
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            child: Padding(
                              padding: EdgeInsets.only(top: SPACE20),
                              child: Image.asset(
                                _obscureText
                                    ? IconsAssets.EYECLOSE
                                    : IconsAssets.EYE,
                                color: Theme.of(context).highlightColor,
                                height: ICONSIZE,
                                width: ICONSIZE,
                              ),
                            ),
                          ),
                          onChanged: (v) {
                            context
                                .read<SignInFormBloc>()
                                .add(SignInFormEvent.passwordOnChanged(v));
                          },
                        ),
                        SPACE12.h.ph,
                        PasswordSuggestion(),
                        Platform.isIOS ? SPACE12.h.ph : Spacer(flex: 1),
                        CustomElevatedButton(
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.success);
                            if (_formKey.currentState!.validate()) {
                              // ignore: use_build_context_synchronously
                              context
                                  .read<SignInFormBloc>()
                                  .add(const SignInFormEvent.signUpWithEmail());
                            }
                          },
                          label: SignUp,
                        ),
                        SizedBox(height: SPACE20.h),
                        RegisterButton(),
                        SizedBox(height: SPACE20.h),
                        DividerOr(),
                        SizedBox(height: SPACE14.h),
                        CustomOutlinedButton(
                          label: "Continue with Google",
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.success);
                          },
                          icon: FontAwesomeIcons.google,
                        ),
                        SizedBox(height: SPACE8.h),
                        Platform.isIOS
                            ? CustomOutlinedButton(
                                label: "Continue with Apple",
                                onTap: () async {
                                  await Haptics.vibrate(HapticsType.success);
                                },
                                icon: FontAwesomeIcons.apple,
                              )
                            : SizedBox(),
                        SizedBox(height: SPACE25.h),
                        TermsAndPolicyText(),
                        SizedBox(height: SPACE33.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
