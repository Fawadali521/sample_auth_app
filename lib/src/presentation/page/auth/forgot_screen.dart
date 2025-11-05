// ignore_for_file: use_build_context_synchronously

import 'package:lingoacademy/src/common/index.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  final _formKey = GlobalKey<FormState>();
  final log = CustomLogger(className: 'ForgotScreen');
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInFormBloc, SignInFormState>(
      listener: (context, state) {
        if (state.state == RequestState.loaded) {
          log.w('User Created: ${state.message}');
          if (state.message == "successful") {
            customSnackBar(
                message:
                    "If the account exists, a link to rest password will be sent");
            GoRouter.of(context).go(AppRoutes.LOGIN_ROUTE_PATH);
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
                      children: [
                        SignUpHeader(title: forgotrecoverytext),
                        SPACE30.h.ph,
                        InkWell(
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.soft);
                            GoRouter.of(context).go(AppRoutes.LOGIN_ROUTE_PATH);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: SPACE16.w, vertical: SPACE8.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(RADIUS30),
                              border: Border.all(
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                            child: Text(
                              Backto,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              top: SPACE60.h, bottom: SPACE16.h),
                          child: Text(
                            descriptionforgot,
                            style: Theme.of(context).textTheme.titleMedium,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        CustomTextFormField(
                          labelText: "Email",
                          hintText: 'Enter email address',
                          textFieldType: TextFieldType.email,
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
                        SizedBox(height: SPACE60.h),
                        CustomElevatedButton(
                          onTap: () async {
                            await Haptics.vibrate(HapticsType.success);

                            if (_formKey.currentState!.validate()) {
                              context
                                  .read<SignInFormBloc>()
                                  .add(const SignInFormEvent.resetPassword());
                            }
                          },
                          label: SendRecoveryLink,
                        ),
                        SizedBox(height: SPACE20.h),
                        _buildRegisterButton(context),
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

  Widget _buildRegisterButton(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.headlineSmall,
        children: [
          TextSpan(
            text: forgotyouremail,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).primaryColorDark,
                ),
          ),
          TextSpan(
            text: ContactUs,
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                await Haptics.vibrate(HapticsType.selection);
                // GoRouter.of(context).replace(AppRoutes.SIGNUP_ROUTE_PATH);
              },
          )
        ],
      ),
    );
  }
}
