import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/card.dart';

class CardController {
  static List<Card> soulList = [];
  static int? soulCardNum;

  static Future<void> getSoulCard() async {
    final String load = await rootBundle.loadString('assets/data/soul_cards_data.json');
    final List<dynamic> json = jsonDecode(load);

    soulList = json.map((e) => Card.fromJson(e),).toList();
  }
}