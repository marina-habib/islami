import 'package:islamy/Caching/app_shared_data.dart';
import 'package:islamy/Caching/cashing_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cashing {
  static late SharedPreferences sharedPreferences;
  static Future<void> iniApp() async {
    sharedPreferences = await SharedPreferences.getInstance();
    AppSharedData.isShowIntro =
        sharedPreferences.getBool(CashingKeys.showintro) ?? true;
  }

  static void saveLastSuraIndex(int newindex) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> mostRecentindricesString =
        pref.getStringList(CashingKeys.getRecent) ?? [];
    if (mostRecentindricesString.contains("$newindex")) {
      mostRecentindricesString.remove("$newindex");
      mostRecentindricesString.insert(0, "$newindex");
    } else {
      mostRecentindricesString.insert(0, "$newindex");
    }
    if (mostRecentindricesString.length > 5) {
      mostRecentindricesString = mostRecentindricesString.sublist(0, 5);
    }

    await pref.setStringList(CashingKeys.getRecent, mostRecentindricesString);
  }
}
