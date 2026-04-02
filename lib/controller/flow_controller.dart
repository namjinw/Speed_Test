import 'dart:convert';

import 'package:check2/user/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FlowController {
  static ValueNotifier<User> user = ValueNotifier(User.empty());
  static ValueNotifier<int> pageIndex = ValueNotifier(0);
  static int? backIndex;
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> back() async {
    pageIndex.value = backIndex!;
    await Future.delayed(Duration(milliseconds: 200));
    backIndex = null;
  }

  static Future<void> saveUser() async {
    final jsonDate = jsonEncode(user.value.toJson());
    prefs.setString('user', jsonDate);
    prefs.setInt('page', pageIndex.value);
  }

  static Future<void> getPage() async {
    pageIndex.value = prefs.getInt('page') ?? 1;
  }

  static Future<bool> getUser() async {
    final jsonUser = prefs.getString('user');
    if (jsonUser != null) {
      final Map<String, dynamic> json = jsonDecode(jsonUser);
      user.value = User.fromJson(json);
      return true;
    }
    user.value = User.empty();
    return false;
  }
}