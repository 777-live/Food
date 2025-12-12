import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:food/colors/app_colors.dart';
import 'package:food/gen/assets.gen.dart';
import 'package:food/screens/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((v) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          SizedBox(height: 284),
          Padding(
            padding: const EdgeInsets.only(left: 67, right: 77),
            child: BounceInDown(child: Image.asset(Assets.icons.splash.logo.path)),
          ),
          Spacer(),
          FadeIn(
            delay: Duration(seconds: 1),
            duration: Duration(seconds: 2),
           child: SizedBox(),
          ),
          
        ],
      ),
    );
  }
}