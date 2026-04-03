import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/home.dart';

import '../utils/base_widget.dart';
import '../utils/util.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  final cardInfo = CardController.cardType == .fruit
      ? CardController.fruitList[CardController.fruitCardNum!]
      : CardController.loveList[CardController.fruitCardNum!];

  bool change = false;
  bool pick = false;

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
      bestButton(),
    ],
  );

  Widget bestButton() => Positioned(
    right: 20,
    top: 50,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400),
        opacity: change ? 1 : 0,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: .circular(30),
            onTap: () async {
              pick = true;

              await CardController.saveBestCard(cardInfo);

              ShowSnackBar(context, Icons.star, '베스트 카드 등록이 되었습니다!');
              setState(() {});
            },
            child: Container(
              width: 40,
              padding: .all(7),
              child: SvgPicture.asset(
                'assets/icons/star${pick ? '' : '_border'}.svg',
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget screenContent() => Stack(
    children: [
      title(),
      card(),
      afterContent(),
      button(),
      afterButton('돌아가기', () {
        Navigator.pushAndRemoveUntil(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                FadeTransition(opacity: animation, child: HomePage()),
          ),
          (route) => false,
        );
      }),
    ],
  );

  afterButton(text, ontap) => Positioned(
    left: 0,
    right: 0,
    bottom: 120,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400),
        opacity: change ? 1 : 0,
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: .circular(50),
                onTap: ontap,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(20),
                    borderRadius: .circular(50),
                  ),
                  padding: .symmetric(horizontal: 30, vertical: 12),
                  child: Center(child: NotoText(text, Colors.white, 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget afterContent() => Positioned(
    left: 40,
    right: 40,
    top: 375,
    child: AnimatedOpacity(
      opacity: change ? 1 : 0,
      duration: Duration(milliseconds: 400),
      child: Container(
        width: sizew(context),
        height: 280,
        child: SingleChildScrollView(
          physics: RangeMaintainingScrollPhysics(),
          child: Noto600Text(
            '${cardInfo.storytelling.split('.').map((e) => e.trim()).join('.\n\n')}',
            Colors.white.withAlpha(180),
            15,
          ),
        ),
      ),
    ),
  );

  Widget button() => Positioned(
    left: 0,
    right: 0,
    bottom: 200,
    child: IgnorePointer(
      ignoring: change ? true : false,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400),
        opacity: change ? 0 : 1,
        child: Center(
          child: Container(
            width: 150,
            height: 55,
            decoration: BoxDecoration(
              borderRadius: .circular(55),
              boxShadow: [
                BoxShadow(
                  color: buttonColor.first.withAlpha(80),
                  offset: Offset(0, 10),
                  blurRadius: 18,
                ),
              ],
              gradient: LinearGradient(
                colors: buttonColor,
                stops: [0.0, 0.9],
                begin: .topLeft,
                end: .bottomCenter,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: .circular(55),
                onTap: () {
                  change = true;
                  setState(() {});
                },
                child: Row(
                  mainAxisAlignment: .center,
                  children: [NaNumText('결과 확인', Colors.white, 16)],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget card() => AnimatedPositioned(
    left: 0,
    right: 0,
    top: change ? 155 : 250,
    curve: Curves.easeOutCubic,
    child: Column(
      children: [
        AnimatedContainer(
          width: change ? 95 : 140,
          height: change ? 150 : 220,
          clipBehavior: .hardEdge,
          decoration: BoxDecoration(borderRadius: .circular(8)),
          duration: Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
          child: Hero(
            tag: CardController.fruitCardNum!,
            child: Image.asset(
              'assets/images/tarot_cards/${cardInfo.image}',
              fit: .cover,
            ),
          ),
        ),
        SizedBox(height: 12),
        NaNumText('${cardInfo.number}번 ${cardInfo.name}', Colors.white, 18),
      ],
    ),
    duration: Duration(milliseconds: 500),
  );

  Widget title() => Align(
    alignment: .topCenter,
    child: Column(
      children: [
        SizedBox(height: 40),
        SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
        Transform.translate(
          offset: Offset(0, -5),
          child: SizedBox(
            height: 70,
            child: AnimatedSwitcher(
              duration: Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: Column(
                key: ValueKey(change),
                children: [
                  NaNumText(
                    change ? '카드풀이' : '아래의 타로카드를 선택하셨군요',
                    Colors.white,
                    18,
                  ),
                  NaNumText(change ? '' : '결과를 확인해보세요', Colors.white, 18),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
