import 'package:flutter/cupertino.dart';
import 'package:islamy/Caching/cashing_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
  List<int> mostRecentList = [];

  void getLastSuraIndex() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> mostRecentIndecesAsString =
        pref.getStringList(CashingKeys.getRecent) ?? [];
    mostRecentList = mostRecentIndecesAsString
        .map((element) => int.parse(element))
        .toList();
    notifyListeners();
  }
}
