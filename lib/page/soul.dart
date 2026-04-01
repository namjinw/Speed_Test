import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/page/widget/soul_show.dart';
import 'package:text/page/widget/soul_time_picker.dart';

import '../controller/soul_controller.dart';
import '../utils/base_widget.dart';
import '../utils/util.dart';

class SoulPage extends StatefulWidget {
  const SoulPage({super.key});

  @override
  State<SoulPage> createState() => _SoulPageState();
}

class _SoulPageState extends State<SoulPage> {
  int getSoulNumber(DateTime birth) {
    int sum = birth.year + birth.month + birth.day;

    while (sum > 9) {
      sum = sum
          .toString()
          .split('')
          .map((e) => int.parse(e))
          .reduce((a, b) => a + b);
      print(sum);
    }

    return sum;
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
      prev(),
      soulContent(),
    ],
  );

  Widget soulContent() => Column(
    children: [
      SizedBox(height: 100),
      title(),
      SizedBox(height: 25),
      texts(),
      SizedBox(height: 40),
      birthBox(),
      SizedBox(height: 50),
      button(),
      SizedBox(height: 10),
      Noto600Text('소울 카드에 사용되는 정보는', Colors.white.withAlpha(100), 11),
      Noto600Text('카드 조합 용도 외에 사용되지 않습니다.', Colors.white.withAlpha(100), 11),
    ],
  );

  Widget button() => Container(
    width: 280,
    height: 60,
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
        onTap: () async {
          if (SoulController.birth.value == null) {
            ShowSnackBar(context, Icons.calendar_today, '먼저 생년월일을 선택해주세요!');
            return;
          }
          if (SoulController.moon.value! < 10) {
            ShowSnackBar(context, Icons.motion_photos_on, '달이 부족합니다!');
            return;
          }

          await SoulController.saveMoon(-10);
          await SoulController.getMoon();

          int number = getSoulNumber(SoulController.birth.value!);
          CardController.soulCardNum = number - 1;

          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: SoulShowPage()),
            ),
            (route) => false,
          );
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            SizedBox(width: 35, child: Image.asset('assets/images/moon.png')),
            SizedBox(width: 5),
            NaNumText('달 10개로 소울카드 찾기', Colors.white, 17),
          ],
        ),
      ),
    ),
  );

  Widget birthBox() => ValueListenableBuilder(
    valueListenable: SoulController.birth,
    builder: (context, value, child) => GestureDetector(
      onTap: () async {
        showDialog(context: context, builder: (context) => SoulTimePicker());
      },
      child: Container(
        width: 230,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: .circular(50),
          border: .all(width: pixel(context).clamp(1.2, 1.5), color: Colors.white.withAlpha(150)),
        ),
        padding: .symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Noto500Text(
              '${value == null ? '생년월일 선택해주세요' : '${value.year}.${value.month}.${value.day}일생'}',
              Colors.white.withAlpha(120),
              16,
            ),
            value == null
                ? Transform.flip(
                    flipX: true,
                    child: SizedBox(
                      width: 20,
                      child: SvgPicture.asset(
                        'assets/icons/arrow.svg',
                        colorFilter: ColorFilter.mode(
                          Colors.white.withAlpha(120),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  )
                : SizedBox(),
          ],
        ),
      ),
    ),
  );

  Widget texts() {
    TextStyle mainStyle = TextStyle(
      color: Colors.yellow.shade600,
      fontSize: 13,
      fontFamily: noto,
      fontWeight: .w500,
      height: 2.3,
    );

    TextStyle subStyle = TextStyle(
      color: Colors.white,
      fontSize: 13,
      fontFamily: noto,
      fontWeight: .w500,
      height: 2.3,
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
          TextSpan(text: '이고,\n 소울 카드는 그 번호가 의미하는\n', style: subStyle),
          TextSpan(text: '영혼의 본질', style: mainStyle),
          TextSpan(text: '를 보여주는 상징인 셈입니다.', style: subStyle),
        ],
      ),
    );
  }

  Widget title() => Center(
    child: Column(
      children: [
        SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
        Transform.translate(
          offset: Offset(0, -8),
          child: NaNum600Text('나의 생일로 알아보는 소울카드', Colors.white, 20),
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
