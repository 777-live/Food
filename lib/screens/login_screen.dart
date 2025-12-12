import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food/colors/app_colors.dart';
import 'package:food/cubit/sign_up_cubit.dart';
import 'package:food/cubit/sign_up_state.dart';
import 'package:food/gen/assets.gen.dart';
import 'package:food/screens/sign_up_screen.dart';
import 'package:food/widgets/custom_snak_bar.dart';
import 'package:food/widgets/eleveted_widget.dart';
import 'package:food/widgets/text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isChecked = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.only(left: 70, top: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Login in",
                        style: GoogleFonts.sen(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Please sign in to your existing account",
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
            child: BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthErrorState) {
                  CustomSnackBar.showErrorSnackBar(context);
                } else if (state is AuthSuccessState) {
                  CustomSnackBar.showSuccessSnackBar(context);
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 56),

                    Text(
                      'Email',
                      style: GoogleFonts.poppins(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    SizedBox(height: 12),

                    TextFiled(
                      text: 'Text your email',
                      controller: emailController,
                    ),

                    SizedBox(height: 12),
                    Text(
                      'Password',
                      style: GoogleFonts.poppins(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    SizedBox(height: 12),

                    TextFiled(
                      text: 'Text your password',
                      controller: passwordController,
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                            activeColor: AppColors.lightgreen,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                        Text(
                          'Remember me',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.black,
                          ),
                        ),

                        Spacer(),

                        Text(
                          'Forgot password?',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.orange,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 40),

                    Elevated_button(
                      text: 'Log IN',
                      onPresed: () {
                        context.read<AuthCubit>().logIn(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      },
                    ),
                    SizedBox(height: 38),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Dont't have an account ?",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: AppColors.black,
                          ),
                        ),
                        SizedBox(width: 5),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "SIGN UP",
                            style: GoogleFonts.sen(
                              fontSize: 12,
                              color: AppColors.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 27),
                    Center(
                      child: Text(
                        "Or",
                        style: GoogleFonts.sen(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkGrey,
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Assets.icons.login.facebook.path, scale: 4),
                        SizedBox(width: 30),
                        Image.asset(Assets.icons.login.twiter.path, scale: 4),
                        SizedBox(width: 30),
                        Image.asset(Assets.icons.login.apple.path, scale: 4),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
