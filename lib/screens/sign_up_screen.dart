import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:food/colors/app_colors.dart';
import 'package:food/cubit/sign_up_cubit.dart';
import 'package:food/cubit/sign_up_state.dart';
import 'package:food/gen/assets.gen.dart';
import 'package:food/screens/profile_screen.dart';
import 'package:food/service/auth_validators.dart';
import 'package:food/widgets/custom_snak_bar.dart';
import 'package:food/widgets/eleveted_widget.dart';
import 'package:food/widgets/text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    emailController.addListener(() => setState(() {}));
    passwordController.addListener(() => setState(() {}));
    confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  bool get isButtonActive =>
      passwordController.text.isNotEmpty &&
      confirmPasswordController.text.isNotEmpty &&
      passwordController.text == confirmPasswordController.text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Container(color: AppColors.blue),
                Positioned(
                  left: 0,
                  top: 4,
                  child: Image.asset(
                    Assets.icons.login.ellipse3.path,
                    color: AppColors.black,
                    scale: 3.5,
                    fit: BoxFit.contain,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 110, top: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Sign Up",
                        style: GoogleFonts.sen(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Please sign up to get started",
                        style: GoogleFonts.sen(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 5,
            child: KeyboardVisibilityBuilder(
              builder: (context, isKeyboardVisible) {
                return BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthErrorState) {
                      CustomSnackBar.showErrorSnackBar(context);
                    } else if (state is AuthSuccessState) {
                      CustomSnackBar.showSuccessSnackBar(context);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                        ),
                        (_) => false,
                      );
                    }
                  },
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 56),

                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'EMAIL',
                                  style: GoogleFonts.sen(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 12),

                                TextFiled(
                                  validator: AuthValidators.emailValidator,
                                  textInputType: TextInputType.emailAddress,
                                  text: "Text your email",
                                  controller: emailController,
                                ),
                                SizedBox(height: 12),

                                Text(
                                  "PASSWORD",
                                  style: GoogleFonts.sen(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 12),

                                TextFiled(
                                  validator: AuthValidators.passwordValidator,
                                  textInputType: TextInputType.visiblePassword,
                                  text: "Text your password",
                                  controller: passwordController,
                                ),
                                SizedBox(height: 20),

                                Text(
                                  "RE-TYPE PASSWORD",
                                  style: GoogleFonts.sen(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 12),

                                TextFiled(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Confirm password is required';
                                    }
                                    if (value != passwordController.text) {
                                      return 'Passwords do not match';
                                    }
                                    return null;
                                  },
                                  textInputType: TextInputType.visiblePassword,
                                  text: "Confirm your password",
                                  controller: confirmPasswordController,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 40),

                          if (!isKeyboardVisible)
                            Elevated_button(
                              color:
                                  isButtonActive
                                      ? AppColors.lightgreen
                                      : AppColors.grey,
                              text: 'Sign up',
                              onPresed: () {
                                if (isButtonActive &&
                                    _formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().signUp(
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                                }
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
