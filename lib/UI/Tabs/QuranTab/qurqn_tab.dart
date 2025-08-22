import 'package:flutter/material.dart';
import 'package:islamy/Caching/cashing.dart';
import 'package:islamy/UI/SuraDetailsScreen/suraDetailsScreen.dart';
import 'package:islamy/UI/Tabs/QuranTab/mostRecent.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/UI/Tabs/QuranTab/suraItem.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_text_style.dart';

class QurqnTab extends StatefulWidget {
  QurqnTab({super.key});

  @override
  State<QurqnTab> createState() => _QurqnTabState();
}

class _QurqnTabState extends State<QurqnTab> {
  List<int> filterList = List.generate(114, (index) => index);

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
            onChanged: (newText) {
              search(newText);
            },
            style: TextStyle(color: AppColors.white),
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
          MostRecent(),

          SizedBox(height: height * 0.01),
          Text("Sura List", style: AppStyle.bold16Whiteb),
          SizedBox(height: height * 0.01),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Cashing.saveLastSuraIndex(filterList[index]);
                    Navigator.pushNamed(
                      context,
                      SuraDetailsScreen.routeName,
                      arguments: filterList[index],
                    );
                  },
                  child: SuraItem(index: filterList[index]),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: width * 0.01),
              itemCount: filterList.length,
            ),
          ),
        ],
      ),
    );
  }

  void search(String newText) {
    List<int> searchFilterList = [];
    for (int i = 0; i < QuranResources.arabicAuranList.length; i++) {
      if (QuranResources.arabicAuranList[i].contains(newText)) {
        searchFilterList.add(i);
      }
      if (QuranResources.englishQuranList[i].toLowerCase().contains(
        newText.toLowerCase(),
      )) {
        searchFilterList.add(i);
      }
    }
    filterList = searchFilterList;
    setState(() {});
  }
}
