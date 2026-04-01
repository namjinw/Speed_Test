import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/user.dart';

class FlowController {
  static ValueNotifier<User> user = ValueNotifier(User.empty());
  static ValueNotifier<int> pageIndex = ValueNotifier(0);
  static int? backIndex;

  static Future<void> back() async {
    pageIndex.value = backIndex!;
    await Future.delayed(Duration(milliseconds: 200));
    backIndex = null;
  }

  static Future<void> saveUser(User data) async {
    // 저장
    await SoulController.prefs.setString('user', jsonEncode(data.toJson()));
    await SoulController.prefs.setInt('page', pageIndex.value);
  }

  static Future<void> getInfo() async {
    // 가져오기
    final String? load = SoulController.prefs.getString('user');
    if (load != null) {
      final Map<String, dynamic> json = jsonDecode(load);
      user.value = User.fromJson(json);
      return; // 이거 안하면 및줄도 실행시켜버림
    }

    user.value = User.empty();
  }

  static Future<void> getPageIndex() async {
    pageIndex.value = SoulController.prefs.getInt('page') ?? 1;
  }
}
