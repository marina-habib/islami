import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/model/hadeth_model.dart';
import 'package:islamy/uitils/app_assets.dart';
import 'package:islamy/uitils/app_colors.dart';
import 'package:islamy/uitils/app_text_style.dart';

class HadeethItem extends StatefulWidget {
  int index;

  HadeethItem({super.key, required this.index});

  @override
  State<HadeethItem> createState() => _HadeethItemState();
}

class _HadeethItemState extends State<HadeethItem> {
  Hadeth? hadeth;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadeethFile(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.gold,
      ),
      child: hadeth == null
          ? Center(child: CircularProgressIndicator(color: AppColors.blackBG))
          : Padding(
              padding: EdgeInsets.only(
                left: width * 0.02,
                right: width * 0.02,
                top: height * 0.02,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        AppAssets.cornerLeft,
                        color: AppColors.black,
                        width: width * 0.16,
                      ),
                      Expanded(
                        child: Text(
                          hadeth?.title ?? "",
                          style: AppStyle.bold16Whiteb.copyWith(
                            color: AppColors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Image.asset(
                        AppAssets.cornerRight,
                        color: AppColors.black,
                        width: width * 0.16,
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Image.asset(
                          AppAssets.hadithCardBackGround,
                          color: const Color.fromARGB(153, 66, 65, 65),
                        ),
                        SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.all(width * 0.01),
                            child: Text(
                              hadeth?.content ?? "",
                              style: AppStyle.bold14black,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(AppAssets.bottomImage, color: AppColors.blackBG),
                ],
              ),
            ),
    );
  }

  void loadHadeethFile(int index) async {
    String fileContent = await rootBundle.loadString(
      "assets/files/hadeeth/h${widget.index}.txt",
    );
    String title = fileContent.substring(0, fileContent.indexOf("\n"));
    String content = fileContent.substring(fileContent.indexOf("\n") + 1);
    hadeth = Hadeth(title: title, content: content);
    await Future.delayed(Duration(seconds: 1));
    if (!mounted) return;

    setState(() {
      hadeth = hadeth;
    });
  }
}
