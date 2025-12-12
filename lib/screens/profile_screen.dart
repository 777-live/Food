import 'package:flutter/material.dart';
import 'package:food/colors/app_colors.dart';
import 'package:food/gen/assets.gen.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {},
          child: Image.asset(Assets.icons.profile.back.path, scale: 3),
        ),
        title: Text(
          "Profile",
          style: GoogleFonts.sen(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            color: AppColors.blue,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: Image.asset(Assets.icons.profile.more.path, scale: 3),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: AppColors.lightOrange, radius: 40,backgroundImage:AssetImage(Assets.images.cooker) ,),
                SizedBox(width: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Vishal Khadok",
                      style: GoogleFonts.sen(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "I love fast food",
                      style: GoogleFonts.sen(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 32),
            Container(
              height: 126,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.grey,
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.person.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Personal Info",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.map.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Adresses",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 230,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.grey,
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.cart.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Cart",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.favourite.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Favourite",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.bell.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Notifications",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.payment.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Payment Method",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.grey,
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.faqs.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "FAQs",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.reviews.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          "User Reviews",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.settings.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        SizedBox(width: 20),
                        Text(
                          "Settings",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 75,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.grey,
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 15,
                          child: ClipOval(
                            child: Image.asset(
                              Assets.icons.profile.logout.path,
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        SizedBox(width: 20),
                        Text(
                          "Log Out",
                          style: GoogleFonts.sen(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        Spacer(),
                        Image.asset(Assets.icons.profile.right.path, scale: 3),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
