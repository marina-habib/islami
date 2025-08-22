import 'package:flutter/material.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_text_style.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int currentIndex = 0;
  double turn = 0;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final List<String> tasbeehList = [
      "سُبحان الله",
      "الحمد لله",
      "لا الله الا الله ",
      "الله أكبر",
    ];

    void incrementCounter() {
      setState(() {
        counter++;
        if (counter == 30) {
          counter = 0;
          currentIndex = (currentIndex + 1) % tasbeehList.length;
        }
        turn += 1 / 36;
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
          style: AppStyle.bold24black.copyWith(
            color: AppColors.white,
            fontSize: 30,
          ),
        ),
        SizedBox(height: height * 0.01),
        Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: height * 0.47),
              child: Image.asset(AppAssets.sebhaHead, width: width * 0.35),
            ),

            GestureDetector(
              onTap: () {
                incrementCounter();
              },
              child: AnimatedRotation(
                duration: Duration(milliseconds: 300),
                turns: turn,
                child: Image.asset(
                  AppAssets.sebhaBody,
                  width: width * 0.88,
                  height: height * 0.44,
                ),
              ),
            ),

            Column(
              children: [
                Text(
                  tasbeehList[currentIndex],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  " $counter",
                  style: AppStyle.bold24gold.copyWith(
                    color: AppColors.white,
                    fontSize: 36,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    // السبحة
    // GestureDetector(
    //   onTap: _incrementCounter,
    //   child: CustomPaint(
    //     size: Size(250, 250),
    //     child: Center(
    //       child: Column(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           Text(
    //             tasbeehList[currentIndex],
    //             style: TextStyle(
    //               color: Colors.white,
    //               fontSize: 22,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //           SizedBox(height: 10),
    //           Text(
    //             "$counter",
    //             style: TextStyle(
    //               color: Colors.white,
    //               fontSize: 28,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // ),
  }
}
