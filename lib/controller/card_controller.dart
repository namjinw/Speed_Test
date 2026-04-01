import 'dart:convert';
import 'package:flutter/services.dart';

import '../medel/card.dart';

class CardController {
  // Card는 위젯 즉 이미 있는 에약어여서 안됨
  static List<CardItem> soulList = [];
  static int SoulNumber = 0;

  static Future<void> getSoulList() async {
    final String load = await rootBundle.loadString('assets/data/soul_cards_data.json');
    final List<dynamic> json = jsonDecode(load);
    soulList = json.map((e) => CardItem.fromJson(e)).toList();
  }
}