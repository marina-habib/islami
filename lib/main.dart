import 'package:flutter/material.dart';
import 'package:islamy/UI/HomeScreen/home_screen.dart';
import 'package:islamy/UI/IntroductionScreen/intro_Screen.dart';
import 'package:islamy/UI/SuraDetailsScreen/suraDetailsScreen.dart';
import 'package:islamy/uitils/app_theme.dart';

void main(List<String> args) {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:IntroductionAppScreen.routeName,
      routes: {
        SuraDetailsScreen.routeName:(context)=>SuraDetailsScreen(),
        IntroductionAppScreen.routeName:(context)=> IntroductionAppScreen(),
        HomeScreen.routeName: (context) => HomeScreen()},
      theme: AppTheme.darkmode,
      themeMode: ThemeMode.dark,
    );
  }
}
