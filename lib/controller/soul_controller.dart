import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/flow_controller.dart';
import 'dart:ui' as ui;

import 'package:text/model/tarot_card.dart';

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
    await MethodChannel('toast').invokeMethod('message', {'text': text});
  }

  static Future<void> saveImage(GlobalKey key) async {
    RenderRepaintBoundary boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;

    ui.Image image = await boundary.toImage(pixelRatio: 3);
    ByteData? formatDate = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List bytes = formatDate!.buffer.asUint8List();

    await MethodChannel('save').invokeMethod('image', {
      'bytes' : bytes
    });

    await message('성공적으로 이미지가 저장 되었습니다!');
  }

  static Future<void> saveTextFile(TarotCard card, DateTime birth) async {
    final text = '''
${birth.year}년 ${birth.month}월 ${birth.day}일생
      
타로 결과 : ${card.number}번 ${card.name}
      
- 카드 설명
      
${card.storytelling.split('.').map((e) => e.trim(),).join('.\n\n')}
    ''';

    await MethodChannel('save').invokeMethod('txt', {
      'text' : text
    });

    await message('성공적으로 텍스트 파일이 저장 되었습니다!');
    print('ddd');
  }
}

enum TarotType { fruit, love, soul }
