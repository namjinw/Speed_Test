import 'dart:io';
import 'dart:math';

import 'package:check2/controller/flow_controller.dart';
import 'package:check2/page/home.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../user/user.dart';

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
      top: 300,
      child: Column(
        mainAxisAlignment: .center,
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
          check(4, '생일 : ${DateFormat('yyyy.MM.dd').format(user.birth)}'),
          Row(
            children: [
              Expanded(
                child: check(
                  5,
                  '태어난 시간 : ${DateFormat('HH:mm').format(user.birth)}',
                ),
              ),
              SizedBox(width: 15),
              SizedBox(width: 50, child: profile(6)),
            ],
          ),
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
          color: buttonColor.first.withAlpha(50),
          blurRadius: 12,
          offset: Offset(0, 12),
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
                baseAlertDialog(context, '정말 입력하신 정보로 하시겠습니까?', '닫기', '수정하기'),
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
            nanumText('시작하기', Colors.white, 17),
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

  Widget profile(page) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 7;
    },
    child: Container(
      width: sizew(context),
      height: 50,
      decoration: BoxDecoration(
        border: .all(
          width: pixel(context).clamp(1.1, 1.3),
          color: Colors.white.withAlpha(180),
        ),
        image: DecorationImage(
          image: user.profile.startsWith('assets')
              ? AssetImage(user.profile)
              : FileImage(File(user.profile)),
        ),
        borderRadius: .circular(50),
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
      padding: .symmetric(horizontal: userIcon ? 4 : 25),
      alignment: .centerLeft,
      decoration: BoxDecoration(
        border: .all(
          width: pixel(context).clamp(1.1, 1.3),
          color: Colors.white.withAlpha(180),
        ),
        borderRadius: .circular(50),
      ),
      child: userIcon
          ? SvgPicture.asset(
              'assets/icons/${user.gender == 'F' ? 'fe' : ''}male.svg',
            )
          : noto600Text(text, Colors.white, 15),
    ),
  );
}
