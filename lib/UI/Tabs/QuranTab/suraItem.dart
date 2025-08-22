import 'package:flutter/material.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_text_style.dart';

class SuraItem extends StatelessWidget {
  int index;
  SuraItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppAssets.vectorImage),
            Text("${index+1}",
              style: AppStyle.bold16Whiteb,
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.01,
          ),
          child: Column(
            children: [
              Text(
                QuranResources.englishQuranList[index],
                style: AppStyle.bold16Whiteb,
              ),
              Text("${QuranResources.ayaNumberList[index]} verses", style: AppStyle.bold16Whiteb),
            ],
          ),
        ),
        Spacer(),
        Text(
          QuranResources.arabicAuranList[index],
          style: AppStyle.bold16Whiteb,
        ),
      ],
    );
  }
}
