import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:job/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FlowController {
  static ValueNotifier<User> user = ValueNotifier(User.empty());
  static ValueNotifier<int> pageIndex = ValueNotifier(0);
  static int? backIndex;
  static late SharedPreferences prefs;

  static Future<void> back() async {
    pageIndex.value = backIndex!;
    await Future.delayed(Duration(milliseconds: 200));
    backIndex = null;
  }

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveUser() async {
    final json = jsonEncode(user.value.toJson());
    await prefs.setString('user', json);
  }
}