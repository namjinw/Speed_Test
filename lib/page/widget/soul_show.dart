import 'package:flutter/material.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/utils/base_widget.dart';

class SoulShowPage extends StatefulWidget {
  const SoulShowPage({super.key});

  @override
  State<SoulShowPage> createState() => _SoulShowPageState();
}

class _SoulShowPageState extends State<SoulShowPage> {
  final cardInfo = CardController.soulList[CardController.soulCardNum!];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: .symmetric(horizontal: 20, vertical: 40),
        child: Stack(children: [beforeTitle()]),
      ),
    );
  }

  Widget beforeTitle() => Positioned(
    top: 0,
    left: 0,
    right: 0,
    child: Column(
      children: [
        SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
        NaNumText('${cardInfo.number}번 ${cardInfo.name}', Colors.white, 20),
      ],
    ),
  );
}
