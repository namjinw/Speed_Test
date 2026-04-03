import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/flow_controller.dart';

class SoulController {
  static ValueNotifier<int?> moon = ValueNotifier(null);
  static ValueNotifier<DateTime?> birth = ValueNotifier(null);
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    await FlowController.getInfo();
    await getMoon();
    await CardController.getSoulCard();
    await CardController.getFruitCard();
    await CardController.getLoveCard();
    await CardController.getCardList();
  }

  static Future<void> getMoon() async {
    moon.value = prefs.getInt('moon') ?? 10;
  }

  static Future<void> saveMoon(int moon) async {
    final count = prefs.getInt('moon') ?? 10;
    prefs.setInt('moon', count + moon < 0 ? 0 : count + moon);
  }

  static Future<void> message(String text) async {
    await MethodChannel('toast').invokeMethod('message', {
      'text' : text
    });
  }
}

enum TarotType {
  fruit,
  love
}