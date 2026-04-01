import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/page/home.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../medel/user.dart';

class CheckEnter extends StatefulWidget {
  const CheckEnter({super.key});

  @override
  State<CheckEnter> createState() => _CheckEnterState();
}

class _CheckEnterState extends State<CheckEnter> {
  User get user => FlowController.user.value;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 315,
      child: Center(
        child: Column(
          mainAxisSize: .min,
          spacing: 12,
          children: [
            check(1, '이름 : ${user.name}'),
            Row(
              children: [
                Expanded(child: check(2, '나이 : ${user.age}세')),
                SizedBox(width: 15),
                SizedBox(width: 50, child: check(3, '', userIcon: true)),
              ],
            ),
            check(4, '${DateFormat('생일 : yyyy.MM.dd').format(user.birth)}'),
            check(5, '${DateFormat('태어난 시간 : HH:mm').format(user.birth)}'),
            SizedBox(height: 35),
            button(),
          ],
        ),
      ),
    );
  }

  Widget button() => Container(
    width: 190,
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
          final success = await showDialog(
            context: context,
            builder: (context) =>
                baseAlertDialog(context, '정말 입력하신 정보로 하시겠습니까?', '닫기', '시작하기'),
          );

          print(success);

          if (!success) return;
          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              transitionDuration: Duration(milliseconds: 700),
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: HomePage(),),
            ),
            (route) => false,
          );
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            nanumText('시작하기', Colors.white, 18),
            SizedBox(width: 5),
            Transform.flip(
              flipX: true,
              child: SizedBox(
                width: 25,
                child: SvgPicture.asset('assets/icons/arrow.svg'),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget check(page, text, {userIcon = false}) => GestureDetector(
    onTap: () {
      FlowController.backIndex = 6;
      FlowController.pageIndex.value = page;
    },
    child: Container(
      width: sizew(context),
      height: 50,
      padding: .symmetric(horizontal: userIcon ? 5 : 25),
      alignment: .centerLeft,
      child: userIcon
          ? SvgPicture.asset(
              'assets/icons/${user.gender == 'F' ? 'fe' : ''}male.svg',
            )
          : noto600Text(text, Colors.white, 14),
      decoration: BoxDecoration(
        borderRadius: .circular(50),
        border: .all(color: Colors.white.withAlpha(180), width: pixel(context).clamp(1.2, 1.3)),
      ),
    ),
  );
}
