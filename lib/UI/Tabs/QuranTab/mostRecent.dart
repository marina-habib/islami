import 'package:flutter/material.dart';
import 'package:islamy/Caching/cashing.dart';
import 'package:islamy/Provider/most_recent_provider.dart';
import 'package:islamy/UI/Tabs/QuranTab/quran_resources.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_text_style.dart';
import 'package:provider/provider.dart';

class MostRecent extends StatefulWidget {
  MostRecent({super.key});

  @override
  State<MostRecent> createState() => _MostRecentState();
}

class _MostRecentState extends State<MostRecent> {
  late MostRecentProvider mostRecentProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mostRecentProvider.getLastSuraIndex();
    });
  }

  @override
  Widget build(BuildContext context) {
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                          Text(
                            QuranResources.englishQuranList[mostRecentProvider
                                .mostRecentList[index]],
                            style: AppStyle.bold24black,
                          ),
                          SizedBox(height: height * 0.01),
                          Text(
                            QuranResources.arabicAuranList[mostRecentProvider
                                .mostRecentList[index]],
                            style: AppStyle.bold24black,
                          ),
                          SizedBox(height: height * 0.01),
                          Text(
                            QuranResources.ayaNumberList[mostRecentProvider
                                .mostRecentList[index]],
                            style: AppStyle.bold14black,
                          ),
                        ],
                      ),
                      Image.asset(AppAssets.mostRecentImage),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(width: width * 0.02),
              itemCount: mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
