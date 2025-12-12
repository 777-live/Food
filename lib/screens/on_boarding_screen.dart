import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food/colors/app_colors.dart';
import 'package:food/screens/login_screen.dart';
import 'package:food/widgets/app_widget.dart';
import 'package:food/widgets/eleveted_widget.dart';
import 'package:google_fonts/google_fonts.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemCount: onboardingData.length,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 292,
                      width: 240,
                      decoration: BoxDecoration(
                        color: AppColors.grey,
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage(onboardingData[index]["image"]!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 32),
                    Text(
                      onboardingData[index]["title"]!,
                      style: GoogleFonts.sen(
                        fontSize: 24,
                        color: AppColors.black,
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16),
                    Text(
                      onboardingData[index]["description"]!,
                      style: GoogleFonts.sen(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.lightGrey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: 16),
          _buildIndicator(),
          SizedBox(height: 30),
          Elevated_button(
            text: "Next",
            color: AppColors.orange,
            onPresed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
          SizedBox(height: kToolbarHeight),
        ],
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        4,
        (index) => AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color:
                _currentIndex == index
                    ? const Color(0xFFFF7A00)
                    : Colors.orange.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
