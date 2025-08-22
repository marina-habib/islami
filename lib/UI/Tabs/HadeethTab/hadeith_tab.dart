import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islamy/UI/Tabs/HadeethTab/hadeeth_item.dart';

class HadeithTab extends StatelessWidget {
  const HadeithTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.only(bottom: height * 0.04),
      child: CarouselSlider(
        options: CarouselOptions(
          height: height * 0.9,
          enlargeCenterPage: true,
          aspectRatio: 1 / 2,
        ),

        items: List.generate(50, (index) => index + 1).map((index) {
          return Builder(
            builder: (BuildContext context) {
              return HadeethItem(index: index);
            },
          );
        }).toList(),
      ),
    );
  }
}
