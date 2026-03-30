import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/flow.dart';
import 'package:text/utils/util.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: .light,
    systemNavigationBarColor: Colors.transparent
  ));
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await SoulController.init();

  runApp(const DailyTarotApp());
}

class DailyTarotApp extends StatelessWidget {
  const DailyTarotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Tarot',
      theme: ThemeData(
        fontFamily: nanum
      ),
      home: const FlowPage(),
    );
  }
}
