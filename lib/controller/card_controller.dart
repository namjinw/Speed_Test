import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/tarot_card.dart';

class CardController {
  static List<TarotCard> soulList = [];
  static int? soulCardNum;
  static List<TarotCard> saveCardList = [];

  static List<TarotCard> fruitList = [];
  static int? fruitCardNum;

  static List<TarotCard> loveList = [];

  static TarotType? cardType;
  static TarotCard? best;

  static Future<void> getSoulCard() async {
    final String load = await rootBundle.loadString(
      'assets/data/soul_cards_data.json',
    );
    final List<dynamic> json = jsonDecode(load);

    soulList = json.map((e) => TarotCard.fromJson(e)).toList();
  }

  static Future<void> getFruitCard() async {
    final String load = await rootBundle.loadString(
      'assets/data/fruit_tarot_cards_data.json',
    );
    final List<dynamic> json = jsonDecode(load);

    fruitList = json.map((e) => TarotCard.fromJson(e)).toList();
  }

  static Future<void> getLoveCard() async {
    final String load = await rootBundle.loadString(
      'assets/data/loves_tarot_cards_data.json',
    );
    final List<dynamic> json = jsonDecode(load);

    loveList = json.map((e) => TarotCard.fromJson(e)).toList();
  }

  static Future<void> saveCards(TarotCard card) async {
    final cardList = SoulController.prefs.getStringList('card') ?? []; // 불러오기

    List<TarotCard> cards = cardList.map((e) => TarotCard.fromJson(jsonDecode(e))).toList();
    // json 인코딩 데이터 넣기

    if (cards.length > 3) {
      cards = cards.sublist(0, 3);
    }

    cards.insert(0, card); // 새로운 카드 추가

    List<String> jsonList = cards.map((e) => jsonEncode(e.toJson()),).toList();
    await SoulController.prefs.setStringList('card', jsonList);
    await getCardList();
  }

  static Future<void> getCardList() async {
    saveCardList.clear();
    final cardList = SoulController.prefs.getStringList('card') ?? [];
    saveCardList.addAll(
      cardList.take(3).map((e) => TarotCard.fromJson(jsonDecode(e))).toList(),
    );
    print(saveCardList.length);
  }

  static Future<void> saveBestCard(TarotCard card) async {
    final cardJson = jsonEncode(card.toJson());
    await SoulController.prefs.setString('best', cardJson);
  }

  static Future<void> getBestCard() async {
    final json = SoulController.prefs.getString('best');
    if (json != null) {
      best = TarotCard.fromJson(jsonDecode(json));
    }
  }
}
