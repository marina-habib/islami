import 'package:flutter/material.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_text_style.dart';

class SuraContentItem extends StatelessWidget {
  int index;
  String suraContent;
  bool isSelected;

  SuraContentItem({
    super.key,
    required this.suraContent,
    required this.index,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.03),
      padding: EdgeInsets.symmetric(vertical: height * 0.02),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.gold : AppColors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold, width: 1),
      ),
      child: Text(
        "$suraContent [${index + 1}]",
        style: isSelected
            ? AppStyle.bold20gold.copyWith(color: AppColors.black)
            : AppStyle.bold20gold,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
      ),
    );
  }
}
