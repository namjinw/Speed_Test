import 'package:check2/controller/flow_controller.dart';
import 'package:check2/page/flow.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await FlowController.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: nanum,
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const FlowPage(),
    );
  }
}