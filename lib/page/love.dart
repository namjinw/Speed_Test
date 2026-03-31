import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../controller/card_controller.dart';
import '../utils/base_widget.dart';
import '../utils/util.dart';
import 'card.dart';

class LovePage extends StatefulWidget {
  const LovePage({super.key});

  @override
  State<LovePage> createState() => _LovePageState();
}

class _LovePageState extends State<LovePage> {
  List<int> cardValues = [0, 1, 2, 3, 4, 5, 6, 7, 8];
  double center = 4;
  int? selected;

  @override
  void initState() {
    super.initState();
    cardValues.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      body: back(),
    );
  }

  Widget back() => SizedBox.expand(
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: background,
          begin: .topCenter,
          end: .bottomCenter,
          stops: [0.0, 0.7],
        ),
      ),
      child: content(),
    ),
  );

  Widget content() => Stack(
    children: [
      Positioned(
        left: 0,
        right: 0,
        top: -20,
        child: Transform.flip(flipY: true, child: cloudWidget()),
      ),
      Positioned(left: 0, right: 0, bottom: -30, child: cloudWidget()),
      screenContent(),
      tarot(),
    ],
  );

  Widget tarot() => Positioned(
    left: 0,
    right: 0,
    bottom: 10,
    child: SizedBox(
      height: 350,
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          selected = null;
          center -= details.delta.dx / 70;
          center = center.clamp(1.7, 6);
          setState(() {});
        },
        child: SizedBox(
          height: 320,
          child: Stack(
            clipBehavior: .none,
            alignment: .bottomCenter,
            children: .generate(cardValues.length, (index) {
              final diff = index - center;
              final double angle = diff * 0.15;
              final double offsetY = math.pow(diff.abs(), 2) * 1.5;

              return card(index, angle, offsetY);
            }),
          ),
        ),
      ),
    ),
  );

  Widget card(index, double angle, double offsetY) => AnimatedContainer(
    width: 150,
    clipBehavior: .hardEdge,
    decoration: BoxDecoration(
      borderRadius: .circular(8),
      boxShadow: [
        BoxShadow(color: Colors.black.withAlpha(100), blurRadius: 15),
      ],
    ),
    transform: .identity()
      ..translate(
        0.0,
        600.0 + offsetY + (selected == cardValues[index] ? -40 : 0),
      )
      ..rotateZ(angle)
      ..translate(0.0, -600.0),
    duration: Duration(milliseconds: 350),
    curve: Curves.easeOutCubic,
    child: GestureDetector(
      onTap: () {
        if (selected == cardValues[index]) {
          CardController.cardType = .love;
          CardController.fruitCardNum = selected;
          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: CardPage()),
            ),
            (route) => false,
          );
        }

        selected = cardValues[index];
        setState(() {});
      },
      child: Hero(
        tag: cardValues[index],
        child: Image.asset('assets/images/tarot_card_back.png'),
      ),
    ),
  );

  Widget screenContent() => Center(
    child: Column(
      children: [
        SizedBox(height: 80),
        title(),
        SizedBox(height: 160),
        Noto600Text('좌우로 스크롤하여', Colors.white.withAlpha(180), 17),
        SizedBox(height: 5),
        Noto600Text('카드 한 장을 골라보세요!', Colors.white.withAlpha(180), 17),
      ],
    ),
  );

  Widget title() => Column(
    children: [
      SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
      Transform.translate(
        offset: Offset(0, -5),
        child: Column(
          children: [
            NaNumText('인연타로를 선택하셨네요.', Colors.white, 18),
            NaNumText('신중하게 카드 1장을 선택해주세요.', Colors.white, 18),
          ],
        ),
      ),
      SizedBox(height: 4),
      Noto600Text(
        '생각하고 있는 그 사람과 인연이 될 수 있을까요?',
        Colors.white.withAlpha(180),
        13,
      ),
    ],
  );
}
