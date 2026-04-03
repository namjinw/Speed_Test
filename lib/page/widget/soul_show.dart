import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/home.dart';
import 'package:text/utils/base_widget.dart';

import '../../utils/util.dart';

class SoulShowPage extends StatefulWidget {
  const SoulShowPage({super.key});

  @override
  State<SoulShowPage> createState() => _SoulShowPageState();
}

class _SoulShowPageState extends State<SoulShowPage> {
  final cardInfo = CardController.soulList[CardController.soulCardNum!];
  bool change = false;
  bool opacity = false;
  final birth = SoulController.birth.value!;
  double angle = 0.0;

  final GlobalKey key = GlobalKey();
  String type = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await Future.delayed(Duration(milliseconds: 1200));
      change = true;
      angle = -(math.pi * 2);
      setState(() {});

      await Future.delayed(Duration(milliseconds: 100));
      opacity = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 120));
      opacity = false;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        RepaintBoundary(
          key: key,
          child: Scaffold(
            backgroundColor: Colors.black,
            body: Padding(
              padding: .symmetric(horizontal: 20, vertical: 60),
              child: Stack(
                children: [
                  beforeTitle(),
                  card(),
                  afterTitle(),
                  afterContent(),
                ],
              ),
            ),
          ),
        ),
        afterButton(),
        afterSave(),
      ],
    );
  }

  Widget afterSave() => Positioned(
    right: 15,
    bottom: 50,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        opacity: change ? 1 : 0,
        duration: Duration(milliseconds: 400),
        child: IconButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => StatefulBuilder(
                builder: (context, dialogSetState) =>
                    saveDialog(context, dialogSetState),
              ),
            );
          },
          icon: Column(
            children: [
              SvgPicture.asset('assets/icons/download.svg', width: 35),
              Noto600Text('결과 저장하기', Colors.white, 12),
            ],
          ),
        ),
      ),
    ),
  );

  Widget saveDialog(context, dialogSetState) => IgnorePointer(
    ignoring: change ? false : true,
    child: AnimatedOpacity(
      opacity: change ? 1 : 0,
      duration: Duration(milliseconds: 400),
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: .circular(16),
            color: background.first.withAlpha(220),
          ),
          padding: .symmetric(vertical: 20, horizontal: 15),
          child: Column(
            mainAxisSize: .min,
            children: [
              NotoText('저장하기', Colors.white, 20),
              saveType(dialogSetState),
              SizedBox(height: 20),
              buttons(),
            ],
          ),
        ),
      ),
    ),
  );

  Widget buttons() => Row(
    mainAxisAlignment: .center,
    children: [
      button('닫기', () => Navigator.pop(context)),
      SizedBox(width: 25),
      button('저장하기', () async {
        if (type.isEmpty) return;
        print(type);
        type == 'png' ? SoulController.saveImage(key) : SoulController.saveTextFile(cardInfo, birth);
        Navigator.pop(context);
      }),
    ],
  );

  button(text, ontap) => Row(
    mainAxisSize: .min,
    children: [
      Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(50),
          onTap: ontap,
          child: Container(
            constraints: BoxConstraints(minWidth: 80),
            decoration: BoxDecoration(
              color: buttonColor.first.withAlpha(120),
              borderRadius: .circular(50),
            ),
            padding: .symmetric(vertical: 7, horizontal: 12),
            child: Row(
              mainAxisAlignment: .center,
              children: [NotoText(text, Colors.white, 18)],
            ),
          ),
        ),
      ),
    ],
  );

  Widget saveType(dialogSetState) => RadioGroup(
    onChanged: (value) {
      print(value);
      type = value!;
      dialogSetState(() {});
    },
    groupValue: type,
    child: Column(
      mainAxisSize: .min,
      children: [
        RadioListTile(
          value: 'png',
          title: Noto600Text('PNG', Colors.white, 18),
          contentPadding: .zero,
          visualDensity: .compact,
        ),
        RadioListTile(
          value: 'txt',
          title: Noto600Text('TXT', Colors.white, 18),
          contentPadding: .zero,
          visualDensity: .compact,
        ),
      ],
    ),
  );

  Widget afterButton() => Positioned(
    left: 0,
    right: 0,
    bottom: 95,
    child: IgnorePointer(
      ignoring: change ? false : true,
      child: AnimatedOpacity(
        opacity: change ? 1 : 0,
        duration: Duration(milliseconds: 400),
        child: GestureDetector(
          onTap: () {
            SoulController.birth.value = null;
            CardController.soulCardNum = null;
            CardController.saveCards(cardInfo);
            Navigator.pushAndRemoveUntil(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    FadeTransition(opacity: animation, child: HomePage()),
              ),
              (route) => false,
            );
          },
          child: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(
                color: Colors.white.withAlpha(120),
                width: pixel(context).clamp(1.2, 1.5),
              ),
            ),
            padding: .all(12),
            child: Stack(
              alignment: .center,
              children: [
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Container(width: 1, color: Colors.white),
                ),
                Transform.rotate(
                  angle: -math.pi / 4,
                  child: Container(width: 1, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget afterContent() {
    final text =
        '${cardInfo.storytelling.replaceAll('.', '.\n').replaceAll('그리고', '\n그리고').replaceAll('모습은', '모습은\n').replaceAll('에 따라', '에 따라\n').replaceAll('선택하고,', '선택하고,\n').replaceAll('발견하고', '발견하고\n').replaceAll('선택을 통해', '선택을 통해\n')}';

    return Positioned(
      left: 0,
      right: 0,
      top: 220,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400),
        opacity: change ? 1 : 0,
        child: SizedBox(
          height: 360,
          child: SingleChildScrollView(
            physics: PageScrollPhysics(),
            child: Text(
              text,
              textAlign: .center,
              style: TextStyle(
                height: 2,
                color: Colors.white,
                fontSize: 15,
                fontWeight: .w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget afterTitle() => Positioned(
    left: 130,
    top: 5,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 400),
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
            child: NaNumText(
              '${birth.year}년 ${birth.month}월 ${birth.day}일생.',
              Colors.white,
              16,
            ),
          ),
          SizedBox(height: 15),
          NaNumText('당신의 소울카드는', Colors.white, 16),
          SizedBox(height: 10),
          NaNumText(
            '${cardInfo.number}번 ${cardInfo.name} 입니다.',
            Colors.white,
            15,
          ),
        ],
      ),
    ),
  );

  Widget card() => AnimatedAlign(
    alignment: change ? .topLeft : .center,
    duration: Duration(milliseconds: 750),
    curve: Curves.easeOutCubic,
    child: AnimatedOpacity(
      opacity: opacity ? 0.4 : 1,
      duration: Duration(milliseconds: 120),
      child: TweenAnimationBuilder(
        duration: Duration(milliseconds: 700),
        curve: Curves.easeOut,
        tween: Tween<double>(begin: 0.0, end: angle),
        builder: (context, value, child) => Transform(
          transform: .identity()
            ..setEntry(3, 2, 0.002)
            ..rotateY(value),
          alignment: .center,
          child: AnimatedContainer(
            width: change ? 115 : 225,
            height: change ? 165 : 325,
            clipBehavior: .hardEdge,
            decoration: BoxDecoration(borderRadius: .circular(16)),
            duration: Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            child: Image.asset(
              'assets/images/tarot_cards/${cardInfo.image}',
              fit: .cover,
            ),
          ),
        ),
      ),
    ),
  );

  Widget beforeTitle() => Positioned(
    top: 20,
    left: 0,
    right: 0,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 400),
      opacity: change ? 0 : 1,
      child: Column(
        children: [
          SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
          Transform.translate(
            offset: Offset(0, -10),
            child: NaNumText(
              '${cardInfo.number}번 ${cardInfo.name}',
              Colors.white,
              20,
            ),
          ),
        ],
      ),
    ),
  );
}
