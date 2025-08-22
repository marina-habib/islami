import 'package:flutter/material.dart';
import 'package:islamy/Caching/app_shared_data.dart';
import 'package:islamy/Caching/cashing.dart';
import 'package:islamy/Provider/most_recent_provider.dart';
import 'package:islamy/UI/HomeScreen/home_screen.dart';
import 'package:islamy/UI/IntroductionScreen/intro_Screen.dart';
import 'package:islamy/UI/SuraDetailsScreen/suraDetailsScreen.dart';
import 'package:islamy/uitils/app_theme.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
    await Cashing.iniApp(); // أو initApp لو عدلت الاسم
  runApp(
    ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: Myapp(),
    ),
  );
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppSharedData.isShowIntro
          ? IntroductionAppScreen.routeName
          : HomeScreen.routeName,
      routes: {
        SuraDetailsScreen.routeName: (context) => SuraDetailsScreen(),
        IntroductionAppScreen.routeName: (context) => IntroductionAppScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
      },
      theme: AppTheme.darkmode,
      themeMode: ThemeMode.dark,
    );
  }
}
