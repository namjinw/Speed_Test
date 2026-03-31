import 'package:flutter/cupertino.dart';
import 'package:text/medel/user.dart';

class FlowController {
  static ValueNotifier<int> pageIndex = ValueNotifier(0);
  static ValueNotifier<User> user = ValueNotifier(User.empty());
  static int? backIndex;

  static Future<void> back() async {
    pageIndex.value = backIndex!;
    await Future.delayed(Duration(milliseconds: 200));
    backIndex = null;
  }
}