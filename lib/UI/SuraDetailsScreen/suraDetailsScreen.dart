import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/Provider/most_recent_provider.dart';
import 'package:islamy/UI/SuraDetailsScreen/sura_content_item.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_text_style.dart';
import 'package:provider/provider.dart';

import '../../uitils/app_assets.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = "SuraDetailsScreen";

  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  int? selectedVerseIndex;
  late MostRecentProvider mostRecentProvider;
  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
    mostRecentProvider.getLastSuraIndex();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
      mostRecentProvider = Provider.of<MostRecentProvider>(context);
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: Text(
          QuranResources.englishQuranList[index],
          style: AppStyle.bold20gold,
        ),
      ),
      body: Container(
        // padding: EdgeInsets.symmetric(horizontal: width*0.02),
        height: double.infinity,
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
              ],
            ),
            SizedBox(height: height * 0.02),
            Expanded(
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(color: AppColors.gold),
                    )
                  : ListView.separated(
                      separatorBuilder: (context, index) =>
                          SizedBox(height: height * 0.01),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              if (selectedVerseIndex == index) {
                                selectedVerseIndex = null;
                              } else {
                                selectedVerseIndex = index;
                              }
                            });
                          },
                          child: SuraContentItem(
                            index: index,
                            suraContent: verses[index],
                            isSelected: selectedVerseIndex == index,
                          ),
                        );
                      },
                      itemCount: verses.length,
                    ),
            ),
            Image.asset(AppAssets.bottomImage),
          ],
        ),
      ),
    );
  }

  Future<void> loadSuraFile(int index) async {
    String contentOfFile = await rootBundle.loadString(
      "assets/files/Sura/${index + 1}.txt",
    );
    List<String> lines = contentOfFile.split("\n");
    verses = lines.where((line) => line.trim().isNotEmpty).toList();

    Future.delayed(Duration(milliseconds: 500), () => setState(() {}));
  }
}
