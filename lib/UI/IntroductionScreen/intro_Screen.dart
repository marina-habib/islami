import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islamy/Caching/cashing.dart';
import 'package:islamy/Caching/cashing_keys.dart';
import 'package:islamy/UI/HomeScreen/home_screen.dart';

import '../../uitils/app_colors.dart';

class IntroductionAppScreen extends StatelessWidget {
  static const String routeName = "IntroductionScreen";

  const IntroductionAppScreen({super.key});

  Widget _buildImage(String assetName, [double width = 310]) {
    return Image.asset('assets/images/$assetName', width: width);
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.gold,
    );

    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
        color: AppColors.gold,
      ),
      bodyTextStyle: bodyStyle,
      pageColor: AppColors.black,
      imageFlex: 3,
    );
    return IntroductionScreen(
      done: Text("Done", style: TextStyle(color: AppColors.gold)),
      onDone: () {
        Cashing.sharedPreferences.setBool(CashingKeys.showintro, false);
        Navigator.pushReplacementNamed(context, HomeScreen.routeName);
      },
      showSkipButton: true,
      showNextButton: true,
      showDoneButton: true,
      showBackButton: true,
      back: Text("Back", style: TextStyle(color: AppColors.gold)),
      next: Text("Next", style: TextStyle(color: AppColors.gold)),
      skip: Text("Skip", style: TextStyle(color: AppColors.gold)),
      onSkip: () {},
      globalHeader: Align(
        alignment: Alignment.center,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: _buildImage('Logo.png', 250),
          ),
        ),
      ),
      pages: [
        PageViewModel(
          title: "Welcome To Islmi App",
          bodyWidget: SizedBox(height: 10),
          image: _buildImage("onboardingScreen1.png"),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Welcome To Islami",
          body: "We Are Very Excited To Have You In Our Community",
          image: _buildImage('onboardingScreen2.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Reading the Quran",
          body: "Read, and your Lord is the Most Generous",
          image: _buildImage('onboardingScreen3.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Bearish",
          body: "Praise the name of your Lord, the Most High",
          image: _buildImage('onboardingScreen4.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Holy Quran Radio",
          body:
              "You can listen to the Holy Quran Radio through the application for free and easily",
          image: _buildImage('onboardingScreen5.png'),
          decoration: pageDecoration,
        ),
      ],
      dotsDecorator: const DotsDecorator(
        size: Size(6.0, 6.0),
        color: AppColors.gold,
        activeColor: AppColors.gold,
        activeSize: Size(14.0, 6.0),
        spacing: EdgeInsets.symmetric(horizontal: 3.0),
        // تقليل المسافة بين النقاط
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        color: AppColors.black,
        shape: RoundedRectangleBorder(),
      ),
    );
  }
}
