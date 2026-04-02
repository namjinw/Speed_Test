import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/page/home.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

import '../../model/user.dart';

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
      left: 60,
      right: 60,
      top: 310,
      child: Column(
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(child: check(1, '이름 : ${user.name}')),
              SizedBox(width: 15),
              SizedBox(width: 50, child: profile(2)),
            ],
          ),
          Row(
            children: [
              Expanded(child: check(3, '나이 : ${user.age}세')),
              SizedBox(width: 15),
              SizedBox(width: 50, child: check(4, '', userIcon: true)),
              SizedBox(width: 10),
              SizedBox(
                width: 50,
                child: check(5, '${user.bloodType}', blood: true),
              ),
            ],
          ),
          check(6, '생일 : ${DateFormat('yyyy.MM.dd').format(user.birth)}'),
          check(7, '태어난 시간 : ${DateFormat('HH:mm').format(user.birth)}'),
          SizedBox(height: 30),
          button(),
        ],
      ),
    );
  }

  Widget button() => Container(
    width: 195,
    height: 60,
    decoration: BoxDecoration(
      borderRadius: .circular(60),
      gradient: LinearGradient(
        colors: buttonColor,
        begin: .topLeft,
        end: .bottomCenter,
        stops: [0.1, 0.9],
      ),
      boxShadow: [
        BoxShadow(
          color: buttonColor.first.withAlpha(60),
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
          final bool success = await showDialog(
            context: context,
            builder: (context) =>
                baseAlertDialog(context, '정말 입력하신 정보로\n하시겠습니까?', '닫기', '시작하기'),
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
            nanumText('시작하기', Colors.white, 18),
            SizedBox(width: 3),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset('assets/icons/arrow.svg', width: 25),
            ),
          ],
        ),
      ),
    ),
  );

  Widget profile(page) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 8;
    },
    child: Container(
      width: sizew(context),
      height: 50,
      alignment: .centerLeft,
      decoration: BoxDecoration(
        borderRadius: .circular(150),
        color: buttonColor.first,
        image: DecorationImage(
          image: user.profile.startsWith('assets')
              ? AssetImage(user.profile)
              : FileImage(File(user.profile)),
        ),
      ),
    ),
  );

  Widget check(page, text, {userIcon = false, blood = false}) =>
      GestureDetector(
        onTap: () {
          FlowController.pageIndex.value = page;
          FlowController.backIndex = 8;
        },
        child: Container(
          width: sizew(context),
          height: 50,
          alignment: blood ? .center : .centerLeft,
          decoration: BoxDecoration(
            borderRadius: .circular(50),
            border: .all(
              color: Colors.white.withAlpha(180),
              width: pixel(context).clamp(1.2, 1.4),
            ),
          ),
          padding: .symmetric(horizontal: userIcon ? 4 : (blood ? 0 : 25)),
          child: userIcon
              ? SvgPicture.asset(
                  'assets/icons/${user.gender == 'F' ? 'fe' : ''}male.svg',
                )
              : noto600Text(text, Colors.white, blood ? 28 : 15),
        ),
      );
}
