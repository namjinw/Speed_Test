import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:text/controller/card_controller.dart';

class SoulController {
  static ValueNotifier<int?> moon = ValueNotifier(null);
  static late SharedPreferences prefs;
  static ValueNotifier<DateTime?> soulBirth = ValueNotifier(null);

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    await getMoon();
    await CardController.getSoulList();
  }

  static Future<void> getMoon() async {
    moon.value = prefs.getInt('moon') ?? 10;
  }

  static Future<void> saveMoon(int moon) async {
    final count = prefs.getInt('moon') ?? 10;
    prefs.setInt('moon', moon + count < 0 ? 0 : moon + count);
  }

  static Future<void> Message(String message) async {
    await MethodChannel('toast').invokeMethod('message', {
      'text' : message
    });
  }
}

enum TarotType { fruit, love }
