import 'package:flutter/material.dart';
import 'package:islamy/UI/SuraDetailsScreen/suraDetailsScreen.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/UI/Tabs/QuranTab/suraItem.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_textStyle.dart';

class QurqnTab extends StatelessWidget {
  const QurqnTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            cursorColor: AppColors.gold,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.gold),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.gold),
              ),

              prefixIcon: ImageIcon(
                AssetImage(AppAssets.quranTextFeild),
                color: AppColors.gold,
              ),
              hintText: "Sura Name ",
              hintStyle: AppStyle.bold16Whiteb,
            ),
          ),
          SizedBox(height: height * 0.02),
          Text("Most Recently", style: AppStyle.bold16Whiteb),
          SizedBox(height: height * 0.01),
          SizedBox(
            height: height * 0.16,
            width: double.infinity,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Al-Anbiya", style: AppStyle.bold24black),
                          SizedBox(height: height * 0.01),
                          Text("الانبياء", style: AppStyle.bold24black),
                          SizedBox(height: height * 0.01),
                          Text("112 variees", style: AppStyle.bold14black),
                        ],
                      ),
                      Image.asset(AppAssets.mostRecentImage),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(width: width * 0.02),
              itemCount: 10,
            ),
          ),
          SizedBox(height: height * 0.01),
          Text("Sura List", style: AppStyle.bold16Whiteb),
          SizedBox(height: height * 0.01),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return  InkWell(onTap:(){
                  Navigator.pushNamed(context, SuraDetailsScreen.routeName,arguments: index);
                },child: SuraItem(index: index));
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: width * 0.01),
              itemCount: QuranResources.ayaNumberList.length,
            ),
          ),
        ],
      ),
    );
  }
}
