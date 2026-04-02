import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/page/flow.dart';
import 'package:job/util/util.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await FlowController.init();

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
      home: const FlowPage(),
    );
  }
}