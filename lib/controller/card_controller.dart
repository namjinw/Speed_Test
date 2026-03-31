import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/card.dart';

class CardController {
  static List<Card> soulList = [];
  static int? soulCardNum;

  static List<Card> fruitList = [];
  static int? fruitCardNum;

  static List<Card> loveList = [];

  static TarotType? cardType;

  static Future<void> getSoulCard() async {
    final String load = await rootBundle.loadString('assets/data/soul_cards_data.json');
    final List<dynamic> json = jsonDecode(load);

    soulList = json.map((e) => Card.fromJson(e),).toList();
  }

  static Future<void> getFruitCard() async {
    final String load = await rootBundle.loadString('assets/data/fruit_tarot_cards_data.json');
    final List<dynamic> json = jsonDecode(load);

    fruitList = json.map((e) => Card.fromJson(e),).toList();
  }

  static Future<void> getLoveCard() async {
    final String load = await rootBundle.loadString('assets/data/loves_tarot_cards_data.json');
    final List<dynamic> json = jsonDecode(load);

    loveList = json.map((e) => Card.fromJson(e),).toList();
  }
}