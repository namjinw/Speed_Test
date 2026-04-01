import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../controller/soul_controller.dart';
import '../utils/base_widget.dart';
import '../utils/util.dart';

class MoonPage extends StatefulWidget {
  const MoonPage({super.key});

  @override
  State<MoonPage> createState() => _MoonPageState();
}

class _MoonPageState extends State<MoonPage> {
  final List count = [25, 50, 75, 100, 200, 350];
  final List discount = [750, 2600, 4750, 8000, 17000, 32500];
  final List price = [5500, 9900, 14000, 17000, 33000, 55000];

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
      prev(),
      moonContent(),
    ],
  );

  Widget moonContent() => Column(
    children: [
      SizedBox(height: 100),
      title(),
      SizedBox(height: 30),
      moonCount(),
      SizedBox(height: 20),
      buy(),
    ],
  );

  Widget buy() => Padding(
    padding: .symmetric(horizontal: 15),
    child: Column(children: .generate(6, (index) => buyItem(index))),
  );

  Widget buyItem(index) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: () async {
        final bool success = await showDialog(
          context: context,
          builder: (context) => baseAlertDialog(
            context,
            '달 ${count[index]}개를 구매하시겠습니까?',
            '닫기',
            '구매하기',
          ),
        );
        
        if (!success) return;

        await SoulController.saveMoon(count[index]);
        await SoulController.getMoon();
        await SoulController.message('달 ${count[index]}개가 성공적으로 구매되었습니다!');
      },
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          border: .fromLTRB(
            bottom: BorderSide(
              width: pixel(context).clamp(1.2, 1.5),
              color: index == 5
                  ? Colors.transparent
                  : Colors.white.withAlpha(50),
            ),
          ),
        ),
        child: Row(
          children: [
            moonIcon(index),
            SizedBox(width: 20),
            Expanded(child: priceItem(index)),
            Noto500Text(
              '${NumberFormat('#,###').format(price[index])}원',
              Colors.white,
              16,
            ),
            SizedBox(width: 10),
          ],
        ),
      ),
    ),
  );

  Widget priceItem(index) => Column(
    crossAxisAlignment: .start,
    mainAxisAlignment: .center,
    children: [
      Noto500Text('달 ${count[index]}개', Colors.white, 17),
      Noto500Text(
        '약 ${NumberFormat('#,###').format(discount[index])}원 할인',
        Colors.yellow.shade600,
        13,
      ),
    ],
  );

  Widget moonIcon(index) => Container(
    decoration: BoxDecoration(
      borderRadius: .circular(55),
      boxShadow: [BoxShadow(blurRadius: 18, color: moonColor.withAlpha(30))],
    ),
    width: 55,
    child: Stack(
      children: [
        index >= 4
            ? Positioned(
                right: 0,
                top: 0,
                child: SizedBox(
                  width: 35,
                  child: Image.asset('assets/images/moon.png'),
                ),
              )
            : SizedBox(),
        index >= 2
            ? Positioned(
                right: 5,
                bottom: 5,
                child: SizedBox(
                  width: 14,
                  child: Image.asset('assets/images/moon.png'),
                ),
              )
            : SizedBox(),
        Image.asset('assets/images/moon.png'),
      ],
    ),
  );

  Widget moonCount() => Column(
    children: [
      Noto600Text('현재 보유중인 달', Colors.white, 18),
      SizedBox(height: 10),
      moonTitle(),
    ],
  );

  Widget moonTitle() => ValueListenableBuilder(
    valueListenable: SoulController.moon,
    builder: (context, value, child) => Row(
      mainAxisSize: .min,
      children: [
        Container(
          width: 35,
          child: Image.asset('assets/images/moon.png'),
          decoration: BoxDecoration(
            borderRadius: .circular(35),
            boxShadow: [
              BoxShadow(blurRadius: 18, color: moonColor.withAlpha(50)),
            ],
          ),
        ),

        SizedBox(width: 5),

        NotoText('${value}', Colors.white, 22),
      ],
    ),
  );

  Widget title() => Center(
    child: Column(
      children: [
        SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
        Transform.translate(
          offset: Offset(0, -8),
          child: NaNum600Text('달 충전', Colors.white, 20),
        ),
      ],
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
