// ignore_for_file: use_build_context_synchronously

import '../../../common/index.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;
  final log = CustomLogger(className: 'SignInScreen');
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInFormBloc, SignInFormState>(
      listener: (context, state) {
        if (state.state == RequestState.loaded) {
          log.w('User Created: ${state.message}');
          if (state.message == "successful") {
            customSnackBar(message: "Successfully logged in");
            GoRouter.of(context).push(AppRoutes.ROOT_ROUTE_PATH);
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
                        SignUpHeader(title: letslog),
                        Platform.isIOS
                            ? SizedBox(height: SPACE50.h)
                            : Spacer(flex: 1),
                        CustomTextFormField(
                          labelText: "Email",
                          hintText: 'Enter email address',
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
                            onTap: () {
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
                        GestureDetector(
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.warning);
                            context
                                .read<SignInFormBloc>()
                                .add(const SignInFormEvent.initial());
                            GoRouter.of(context)
                                .go(AppRoutes.FORGOT_ROUTE_PATH);
                          },
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  top: SPACE16.h, bottom: SPACE16.h),
                              child: Text(
                                forgotpassword,
                                style:
                                    Theme.of(context).textTheme.headlineSmall,
                              ),
                            ),
                          ),
                        ),
                        Spacer(flex: 2),
                        CustomElevatedButton(
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.success);
                            if (_formKey.currentState!.validate()) {
                              context
                                  .read<SignInFormBloc>()
                                  .add(const SignInFormEvent.signInWithEmail());
                            }

                            // GoRouter.of(context)
                            //     .push(AppRoutes.SUBSCRIPTION_ROUTE_PATH);
                          },
                          label: login,
                        ),
                        SizedBox(height: SPACE20.h),
                        RegisterButton(title: donotaccount),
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
