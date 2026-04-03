import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/tarot_card.dart';
import 'package:text/page/card.dart';
import 'package:text/page/home.dart';
import 'package:text/page/widget/soul_show.dart';
import 'package:text/utils/base_widget.dart';

import '../../utils/util.dart';

class SoulHistory extends StatefulWidget {
  const SoulHistory({super.key});

  @override
  State<SoulHistory> createState() => _SoulHistoryState();
}

class _SoulHistoryState extends State<SoulHistory> {
  final cardList = CardController.saveCardList;
  int selected = 0;
  int? cardIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.black, body: content());
  }

  Widget content() => Stack(
    children: [
      prev(),
      Align(alignment: .bottomCenter, child: cardListWidget()),
      cardIndex != null ? section() : SizedBox(),
      button('카드 다시보기', () {
        showDialog(context: context, builder: (context) => showStory(context));
      }),
    ],
  );

  button(text, ontap) => Positioned(
    bottom: 250,
    left: 0,
    right: 0,
    child: IgnorePointer(
      ignoring: cardIndex != null ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 200),
        opacity: cardIndex != null ? 1 : 0,
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: .circular(50),
                onTap: ontap,
                child: Container(
                  constraints: BoxConstraints(minWidth: 100),
                  decoration: BoxDecoration(
                    color: buttonColor.first.withAlpha(120),
                    borderRadius: .circular(50),
                  ),
                  padding: .symmetric(vertical: 12, horizontal: 20),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [NotoText(text, Colors.white, 18)],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Dialog showStory(context) => Dialog(
    backgroundColor: Colors.transparent,
    child: Container(
      padding: .symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: background.last.withAlpha(220),
        borderRadius: .circular(16),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          NaNumText('카드 설명', Colors.white, 25),
          SizedBox(height: 20),
          SizedBox(
            height: 280,
            child: SingleChildScrollView(
              physics: RangeMaintainingScrollPhysics(),
              child: Text(
                '${cardList[cardIndex!].storytelling.split('.').join('.\n\n')}',
                textAlign: .center,
                style: TextStyle(
                  fontFamily: noto,
                  color: Colors.white.withAlpha(200),
                  fontSize: 15,
                  fontWeight: .w700,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          button('확인', () => Navigator.pop(context)),
        ],
      ),
    ),
  );

  Widget section() => Positioned(
    left: 0,
    right: 0,
    bottom: 340,
    child: AnimatedSwitcher(
      duration: Duration(milliseconds: 400),
      transitionBuilder: (child, animation) =>
          FadeTransition(opacity: animation, child: child),
      child: Column(
        key: ValueKey(cardIndex!),
        mainAxisSize: .min,
        children: [
          NaNumText(
            '${cardList[cardIndex!].number}번 ${cardList[cardIndex!].name}',
            Colors.white,
            22,
          ),
        ],
      ),
    ),
  );

  Widget cardListWidget() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 35.0),
    child: Stack(
      children: .generate(
        cardList.length,
        (index) =>
            card(cardList[index], index * (sizew(context) / 3 - 15), index),
      ),
    ),
  );

  Widget card(TarotCard card, double left, index) => AnimatedPositioned(
    duration: Duration(milliseconds: 700),
    curve: Curves.easeOutCirc,
    left: selected == card.number && cardIndex == index ? sizew(context) / 2 - 130 : left,
    bottom: selected == card.number && cardIndex == index ? sizeh(context) / 2 - 20 : 40,
    child: GestureDetector(
      onTap: () {
        selected = card.number;
        cardIndex = index;
        setState(() {});
      },
      child: Hero(
        tag: card.number,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 750),
          curve: Curves.easeOutCirc,
          width: selected == card.number && cardIndex == index ? 190 : 88,
          height: selected == card.number && cardIndex == index ? 310 : 140,
          clipBehavior: .hardEdge,
          decoration: BoxDecoration(
            borderRadius: .circular(8),
            color: Colors.white.withAlpha(60),
          ),
          child: selected == card.number && cardIndex == index
              ? Image.asset(
                  'assets/images/tarot_cards/${card.image}',
                  fit: .cover,
                )
              : Image.asset('assets/images/tarot_card_back.png', fit: .cover),
        ),
      ),
    ),
  );

  Widget prev() => Positioned(
    left: 0,
    top: 0,
    child: SafeArea(
      child: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: SvgPicture.asset('assets/icons/arrow.svg', width: 25),
      ),
    ),
  );
}
