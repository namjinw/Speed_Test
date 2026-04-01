import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/daily_flow.dart';
import 'package:text/utils/util.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: .light,
      statusBarColor: Colors.transparent,
    ),
  );
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await SoulController.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: nanum,
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DailyFlowPage(),
    );
  }
}
