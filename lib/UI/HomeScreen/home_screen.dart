import 'package:flutter/material.dart';
import 'package:islamy/UI/Tabs/HadeethTab/hadeith_tab.dart';
import 'package:islamy/UI/Tabs/QuranTab/qurqn_tab.dart';
import 'package:islamy/UI/Tabs/radio_tab.dart';
import 'package:islamy/UI/Tabs/Sebha/sebha_tab.dart';
import 'package:islamy/UI/Tabs/time_tab.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> backgroundImage = [
    AppAssets.qurqnBG,
    AppAssets.hadithBG,
    AppAssets.sebhaBG,
    AppAssets.radioBG,
    AppAssets.timeBG,
  ];
  List<Widget> tabs = [
    QurqnTab(),
    HadeithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Image.asset(
          backgroundImage[selectedIndex],
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Scaffold(
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(canvasColor: AppColors.gold),
            child: BottomNavigationBar(
              currentIndex: selectedIndex,
              showUnselectedLabels: true,
              onTap: (index) {
                selectedIndex = index;
                setState(() {});
              },
              items: [
                BottomNavigationBarItem(
                  icon: buildBottomNavigationBar(
                    index: 0,
                    imageName: AppAssets.quranIcon,
                  ),
                  label: " Qurqn",
                ),
                BottomNavigationBarItem(
                  icon: buildBottomNavigationBar(
                    index: 1,
                    imageName: AppAssets.hadithIcon,
                  ),
                  label: " Hadeith",
                ),
                BottomNavigationBarItem(
                  icon: buildBottomNavigationBar(
                    index: 2,
                    imageName: AppAssets.sabhaIcon,
                  ),
                  label: " Sebha",
                ),
                BottomNavigationBarItem(
                  icon: buildBottomNavigationBar(
                    index: 3,
                    imageName: AppAssets.radioIcon,
                  ),
                  label: " Radio",
                ),
                BottomNavigationBarItem(
                  icon: buildBottomNavigationBar(
                    index: 4,
                    imageName: AppAssets.timeIcon,
                  ),
                  label: " Time",
                ),
              ],
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppAssets.logo, width: 200),
              Expanded(child: tabs[selectedIndex]),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildBottomNavigationBar({required index, required imageName}) {
    return selectedIndex == index
        ? Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.blackBG,
              borderRadius: BorderRadius.circular(66),
            ),

            child: ImageIcon(AssetImage(imageName)),
          )
        : Image.asset(imageName);
  }
}
