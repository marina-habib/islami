import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/UI/SuraDetailsScreen/sura_content_item.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_textStyle.dart';

import '../../uitils/app_assets.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = "SuraDetailsScreen";

  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranList[index],
          style: AppStyle.bold20gold,
        ),
      ),
      body: Container(
        color: AppColors.black,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.cornerLeft),
                Text(
                  QuranResources.arabicAuranList[index],
                  style: AppStyle.bold24gold,
                ),
                Image.asset(AppAssets.cornerRight),
                Expanded(
                  child: verses.isEmpty
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.gold,
                          ),
                        )
                      : ListView.builder(
                          itemBuilder: (context, index) {
                            return SuraContentItem( index: index, suraContent: verses[index]);
                          },
                          itemCount: verses.length,
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadSuraFile(int index) async {
    String contentOfFile = await rootBundle.loadString(
      "assets/files/${index + 1}.txt",
    );
    List<String> lines = contentOfFile.split("\n");
    verses = lines;
    Future.delayed(Duration(seconds: 1), () => setState(() {}));
  }
}
