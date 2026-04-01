import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/page/home.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class CheckEnter extends StatefulWidget {
  const CheckEnter({super.key});

  @override
  State<CheckEnter> createState() => _CheckEnterState();
}

class _CheckEnterState extends State<CheckEnter> {
  User get user => FlowController.user.value!;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 60,
      right: 60,
      top: 325,
      child: Column(
        spacing: 15,
        mainAxisAlignment: .center,
        children: [
          check(1, '이름 : ${user.name}'),
          Row(
            children: [
              Expanded(child: check(2, '나이 : ${user.age!.toInt()}세')),
              SizedBox(width: 15),
              SizedBox(width: 50, child: check(3, '', userIcon: true)),
            ],
          ),
          check(4, '${DateFormat('생일 : yyyy.MM.dd').format(user.birth)}'),
          Row(
            children: [
              Expanded(
                child: check(
                  5,
                  '${DateFormat('태어난 시간 : HH:mm').format(user.birth)}',
                ),
              ),
              SizedBox(width: 15),
              SizedBox(width: 50, child: profileCheck(6)),
            ],
          ),
          SizedBox(height: 20),
          button(),
        ],
      ),
    );
  }

  Widget button() => Container(
    width: 180,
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
        onTap: () async {
          final now = DateTime.now();
          if ((now.year - user.age!.toInt() + 1) != user.birth.year) {
            ShowSnackBar(context, Icons.calendar_today, '태어난 년도가 다릅니다!');
            return;
          }

          final bool success = await showDialog(
            context: context,
            builder: (context) =>
                baseAlertDialog(context, '정말 입력하신 정보로 하시겠습니까?', '닫기', '시작하기'),
          );

          if (!success) return;

          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: HomePage()),
            ),
            (route) => false,
          );
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            SizedBox(width: 9),
            NaNumText('시작하기', Colors.white, 17),
            SizedBox(width: 4),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset('assets/icons/arrow.svg', width: 25),
            ),
          ],
        ),
      ),
    ),
  );

  Widget profileCheck(page) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 7;
    },
    child: Container(
      height: 50,
      clipBehavior: .hardEdge,
      decoration: BoxDecoration(
        shape: .circle,
        border: .all(width: pixel(context).clamp(1.2, 1.5), color: Colors.white.withAlpha(180)),
        image: DecorationImage(
          image: user.profile.startsWith('assets')
              ? AssetImage(user.profile)
              : FileImage(File(user.profile)),
        ),
      ),
    ),
  );

  Widget check(page, text, {userIcon = false}) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 7;
    },
    child: Container(
      width: sizew(context),
      height: 50,
      padding: .symmetric(horizontal: userIcon ? 6 : 22),
      alignment: .centerLeft,
      decoration: BoxDecoration(
        borderRadius: .circular(55),
        border: .all(
          width: pixel(context).clamp(1.2, 1.5),
          color: Colors.white.withAlpha(180),
        ),
      ),
      child: userIcon
          ? SvgPicture.asset(
              'assets/icons/${user.gender == 'F' ? 'fe' : ''}male.svg',
            )
          : Noto600Text(text, Colors.white, 15),
    ),
  );
}
