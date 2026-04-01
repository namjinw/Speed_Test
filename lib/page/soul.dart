import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/widget/soul_picker.dart';
import 'package:text/page/widget/soul_show.dart';

import '../utils/base_widget.dart';
import '../utils/util.dart';

class SoulPage extends StatefulWidget {
  const SoulPage({super.key});

  @override
  State<SoulPage> createState() => _SoulPageState();
}

class _SoulPageState extends State<SoulPage> {
  int numbers(DateTime birth) {
    int sum = birth.year + birth.month + birth.day;

    while (sum > 9) {
      sum = sum
          .toString()
          .split('')
          .map((e) => int.parse(e))
          .reduce((a, b) => a + b);
    }

    return sum;
  }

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
      soulContent(),
      prev(),
    ],
  );

  Widget soulContent() => Center(
    child: Column(
      children: [
        SizedBox(height: 100),
        title(),
        SizedBox(height: 30),
        texts(),
        SizedBox(height: 35),
        birthBox(),
        SizedBox(height: 45),
        button(),
      ],
    ),
  );

  Widget button() => Container(
    width: 280,
    height: 60,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: buttonColors,
        begin: .topLeft,
        end: .bottomCenter,
        stops: [0.1, 0.9],
      ),
      borderRadius: .circular(60),
      boxShadow: [
        BoxShadow(
          color: buttonColors.first.withAlpha(60),
          offset: Offset(0, 10),
          blurRadius: 10,
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(60),
        onTap: () async {
          if (SoulController.soulBirth.value == null) {
            ShowSnackerBar(context, Icons.calendar_today, '먼저 생년월일을 입력해주세요!');
            return;
          }
          if (SoulController.moon.value! < 10) {
            ShowSnackerBar(
              context,
              Icons.motion_photos_on_rounded,
              '달이 부족합니다!',
            );
            return;
          }

          int soulNum = numbers(SoulController.soulBirth.value!);
          CardController.SoulNumber = soulNum - 1;

          await SoulController.saveMoon(-10);
          await SoulController.getMoon();

          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: SoulShow()),
            ),
            (route) => false,
          );
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            SizedBox(width: 35, child: Image.asset('assets/images/moon.png')),
            SizedBox(width: 5),
            nanumText('달 10개로 소울카드 찾기', Colors.white, 18),
            SizedBox(width: 8),
          ],
        ),
      ),
    ),
  );

  Widget birthBox() => ValueListenableBuilder(
    valueListenable: SoulController.soulBirth,
    builder: (context, value, child) => GestureDetector(
      onTap: () => showDialog(
        context: context,
        builder: (context) => SoulPickerDialog(),
      ),
      child: Container(
        width: 230,
        height: 50,
        decoration: BoxDecoration(
          border: .all(
            width: pixel(context).clamp(1.2, 1.5),
            color: Colors.white.withAlpha(160),
          ),
          borderRadius: .circular(40),
        ),
        padding: .symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            noto600Text(
              '${value == null ? '생년월일을 입력해주세요' : '${value.year}년 ${value.month}월 ${value.day}일생'}',
              Colors.white.withAlpha(150),
              15,
            ),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset(
                'assets/icons/arrow.svg',
                width: 20,
                colorFilter: ColorFilter.mode(
                  value == null
                      ? Colors.white.withAlpha(130)
                      : Colors.transparent,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget texts() {
    TextStyle mainStyle = TextStyle(
      color: Colors.yellow.shade600,
      fontSize: 13,
      height: 2.2,
      fontFamily: noto,
      fontWeight: .w500,
    );
    TextStyle subStyle = TextStyle(
      color: Colors.white,
      fontSize: 13,
      height: 2.2,
      fontFamily: noto,
      fontWeight: .w500,
    );

    return Text.rich(
      textAlign: .center,
      TextSpan(
        children: [
          TextSpan(text: '소울 넘버', style: mainStyle),
          TextSpan(
            text:
                '는 생년월일의 숫자를 모두 더해\n얻는 최종적인 한 자리 숫자로,\n당신의 핵심적인 에너지와 삶의 테마를 나타냅니다.\n이 소울 넘버에 해당하는\n메이저 아르카나 타로 카드가 바로 ',
            style: subStyle,
          ),
          TextSpan(text: '소울 카드', style: mainStyle),
          TextSpan(
            text: '이며,\n이는 당신의 타고난 성격, 기질,\n그리고 삶의 목적을 상징합니다.\n즉,소울 넘버는 당신의 ',
            style: subStyle,
          ),
          TextSpan(text: '영혼의 번호', style: mainStyle),
          TextSpan(text: '이고,\n소울 카드는 그 번호가 의미하는\n', style: subStyle),
          TextSpan(text: '영혼의 본질', style: mainStyle),
          TextSpan(text: '을 보여주는 상징인 셈입니다.', style: subStyle),
        ],
      ),
    );
  }

  Widget title() => Column(
    children: [
      SizedBox(width: 65, child: Image.asset('assets/images/graphic.png')),
      Transform.translate(
        offset: Offset(0, -10),
        child: nanum600Text('나의 생일로 알아보는 소울카드', Colors.white, 20),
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
