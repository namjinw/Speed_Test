import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:text/controller/soul_controller.dart';

import '../utils/base_widget.dart';
import '../utils/util.dart';

class MoonPage extends StatefulWidget {
  const MoonPage({super.key});

  @override
  State<MoonPage> createState() => _MoonPageState();
}

class _MoonPageState extends State<MoonPage> {
  final List<int> count = [25, 50, 75, 100, 200, 350];
  final List<int> discount = [750, 2600, 4750, 8000, 17000, 32500];
  final List<int> price = [5500, 9900, 14000, 17000, 33000, 55000];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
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
          stops: [0.0, 0.5],
        ),
      ),
      child: content(),
    ),
  );

  Widget content() => Stack(
    children: [
      Positioned(
        top: -55,
        left: 0,
        right: 0,
        child: Transform.flip(flipY: true, child: cloudWidget()),
      ),
      Positioned(bottom: -30, left: 0, right: 0, child: cloudWidget()),
      scroll(),
      prev(),
    ],
  );

  Widget scroll() => Center(
    child: Column(
      children: [
        SizedBox(height: 100),
        title(),
        SizedBox(height: 15),
        moonCount(),
        SizedBox(height: 25),
        buy(),
      ],
    ),
  );

  Widget buy() => Padding(
    padding: .symmetric(horizontal: 15),
    child: Column(children: .generate(6, (index) => buyItem(index))),
  );

  Widget buyItem(index) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: () async {
        final success = await showDialog(
          context: context,
          builder: (context) => baseAlertDialog(
            context,
            '달 ${count[index]}개를 구매하시겠습니까?',
            '취소',
            '구매하기',
          ),
        );

        if (!success) return;

        await SoulController.saveMoon(count[index]);
        await SoulController.getMoon();
        await SoulController.Message('달 ${count[index]}개가 성공적으로 구매되었습니다!');
      },
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          border: .fromLTRB(
            bottom: BorderSide(
              width: 1,
              color: index == 5
                  ? Colors.transparent
                  : Colors.white.withAlpha(80),
            ),
          ),
        ),
        child: Row(
          children: [
            moonIcon(index),
            SizedBox(width: 15),
            Expanded(child: buyPrice(index)),
            noto500Text(
              '${NumberFormat('#,###').format(price[index])}원',
              Colors.white.withAlpha(230),
              17,
            ),
            SizedBox(width: 10),
          ],
        ),
      ),
    ),
  );

  Widget buyPrice(index) => Column(
    mainAxisAlignment: .center,
    crossAxisAlignment: .start,
    children: [
      noto500Text('달 ${count[index]}개', Colors.white, 17),
      noto500Text(
        '약 ${NumberFormat('#,###').format(discount[index])}원 할인',
        Colors.yellow.shade600,
        13,
      ),
    ],
  );

  Widget moonIcon(index) => Container(
    width: 55,
    height: 55,
    child: Stack(
      alignment: .center,
      children: [
        4 <= index
            ? Positioned(
                right: 4,
                bottom: 4,
                child: SizedBox(
                  width: 15,
                  child: Image.asset('assets/images/moon.png'),
                ),
              )
            : SizedBox(),

        2 <= index
            ? Positioned(
                right: 0,
                top: 0,
                child: SizedBox(
                  width: 35,
                  child: Image.asset('assets/images/moon.png'),
                ),
              )
            : SizedBox(),
        SizedBox(width: 50, child: Image.asset('assets/images/moon.png')),
      ],
    ),
  );

  Widget moonCount() => ValueListenableBuilder(
    valueListenable: SoulController.moon,
    builder: (context, value, child) => Column(
      children: [
        noto600Text('현재 보유중인 달', Colors.white, 18),
        SizedBox(height: 5),
        Row(
          mainAxisSize: .min,
          children: [
            Container(
              width: 40,
              decoration: BoxDecoration(
                borderRadius: .circular(35),
                boxShadow: [
                  BoxShadow(color: moonColor.withAlpha(70), blurRadius: 20),
                ],
              ),
              child: Image.asset('assets/images/moon.png'),
            ),
            SizedBox(width: 5),
            notoText('${value}', Colors.white, 20),
          ],
        ),
      ],
    ),
  );

  Widget title() => Column(
    children: [
      SizedBox(width: 65, child: Image.asset('assets/images/graphic.png')),
      Transform.translate(
        offset: Offset(0, -10),
        child: nanum600Text('달 충전', Colors.white, 22),
      ),
    ],
  );

  Widget prev() => Positioned(
    left: 5,
    top: 0,
    child: SafeArea(
      child: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: SvgPicture.asset('assets/icons/arrow.svg', width: 30),
      ),
    ),
  );
}
