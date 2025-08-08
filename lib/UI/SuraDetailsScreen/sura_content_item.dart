import 'package:flutter/material.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/uitils/app_textStyle.dart';

class SuraContentItem extends StatelessWidget {
  int index;
  String suraContent;

  SuraContentItem({super.key, required this.suraContent,required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold, width: 1),
      ),
      child: Text("$suraContent ${index+1} ",style: AppStyle.bold20gold,
        textDirection: TextDirection.rtl,
      ),
    );
  }
}
