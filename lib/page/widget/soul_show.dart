import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/home.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class SoulShow extends StatefulWidget {
  const SoulShow({super.key});

  @override
  State<SoulShow> createState() => _SoulShowState();
}

class _SoulShowState extends State<SoulShow> {
  final cardInfo = CardController.soulList[CardController.SoulNumber];

  bool change = false;
  double angle = 0.0;
  bool opacity = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(milliseconds: 1500));
      change = true;
      angle = -(math.pi) * 2;
      setState(() {});

      await Future.delayed(Duration(milliseconds: 80));
      opacity = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 150));
      opacity = false;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: .symmetric(vertical: 10, horizontal: 20),
          child: content(),
        ),
      ),
    );
  }

  Widget content() => Stack(
    children: [
      beforeTitle(),
      card(),
      afterTitle(),
      afterContent(),
      afterButton(),
    ],
  );

  Widget afterButton() => Positioned(
    bottom: 60,
    left: 0,
    right: 0,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        opacity: change ? 1 : 0,
        duration: Duration(milliseconds: 350),
        child: Center(
          child: GestureDetector(
            onTap: () {

              SoulController.soulBirth.value = null;

              Navigator.pushAndRemoveUntil(
                context,
                PageRouteBuilder(
                  transitionDuration: Duration(milliseconds: 500),
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      FadeTransition(opacity: animation, child: HomePage()),
                ),
                (route) => false,
              );
            },
            child: Container(
              width: 50,
              height: 50,
              padding: .all(12),
              decoration: BoxDecoration(
                shape: .circle,
                border: .all(
                  width: pixel(context).clamp(1.3, 1.5),
                  color: Colors.white.withAlpha(150),
                ),
              ),
              child: Stack(
                alignment: .center,
                children: [
                  Transform.rotate(
                    angle: math.pi / 4,
                    child: Container(
                      width: pixel(context).clamp(1, 1.2),
                      color: Colors.white,
                    ),
                  ),
                  Transform.rotate(
                    angle: -math.pi / 4,
                    child: Container(
                      width: pixel(context).clamp(1, 1.2),
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget afterContent() => Positioned(
    left: 0,
    right: 0,
    top: 220,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 350),
        opacity: change ? 1 : 0,
        child: Container(
          height: 360,
          child: SingleChildScrollView(
            physics: PageScrollPhysics(),
            child: Text(
              textAlign: .center,
              '${cardInfo.storytelling.replaceAll('.', '.\n').replaceAll('관계,', '관계,\n').replaceAll('모습은', '모습은\n').replaceAll('따라', '따라\n').replaceAll('선택하고,', '선택하고,\n').replaceAll('발견하고', '발견하고\n').replaceAll('선택을 통해', '선택을 통해\n')}',
              style: TextStyle(
                fontSize: 15,
                fontWeight: .w700,
                color: Colors.white,
                height: 2,
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget afterTitle() => Positioned(
    top: 0,
    left: 125,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 350),
      opacity: change ? 1 : 0,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Transform.translate(
            offset: Offset(-10, 0),
            child: SizedBox(
              width: 65,
              child: Image.asset('assets/images/graphic.png'),
            ),
          ),
          Transform.translate(
            offset: Offset(0, -10),
            child: nanumText(
              '${SoulController.soulBirth.value!.year}년 ${SoulController.soulBirth.value!.month}월 ${SoulController.soulBirth.value!.day}일생.',
              Colors.white,
              16,
            ),
          ),
          SizedBox(height: 15),
          nanumText('당신의 소울카드는', Colors.white, 15),
          SizedBox(height: 8),
          nanumText(
            '${cardInfo.number}번 ${cardInfo.name}입니다.',
            Colors.white,
            15,
          ),
        ],
      ),
    ),
  );

  Widget card() => AnimatedAlign(
    alignment: change ? .topLeft : .center,
    curve: Curves.easeOutCubic,
    child: TweenAnimationBuilder(
      duration: Duration(milliseconds: 750),
      curve: Curves.easeOut,
      tween: Tween<double>(
        begin: 0.0,
        end: angle
      ),
      builder: (context, value, child) => Transform(
        alignment: .center,
        transform: .identity()..setEntry(3, 2, 0.003)..rotateY(value),
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 150),
          opacity: opacity ? 0.3 : 1,
          child: AnimatedContainer(
            width: change ? 110 : 200,
            height: change ? 160 : 290,
            clipBehavior: .hardEdge,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(borderRadius: .circular(15)),
            duration: Duration(milliseconds: 600),
            child: Image.asset(
              'assets/images/tarot_cards/${cardInfo.image}',
              fit: .cover,
            ),
          ),
        ),
      ),
    ),
    duration: Duration(milliseconds: 750),
  );

  Widget beforeTitle() => Positioned(
    left: 0,
    right: 0,
    top: 10,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 350),
      opacity: change ? 0 : 1,
      child: Column(
        children: [
          SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
          Transform.translate(
            offset: Offset(0, -10),
            child: nanumText(
              '${cardInfo.number}번 ${cardInfo.name}',
              Colors.white,
              18,
            ),
          ),
        ],
      ),
    ),
  );
}
