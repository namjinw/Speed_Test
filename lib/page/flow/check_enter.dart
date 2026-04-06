import 'dart:io';

import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/model/user.dart';
import 'package:dvas/page/home.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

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
      top: 310,
      child: Column(
        spacing: 12,
        children: [
          check(1, '이름 : ${user.name}'),
          Row(
            children: [
              Expanded(child: check(2, '나이 : ${user.age}세')),
              SizedBox(width: 12),
              SizedBox(width: 55, child: check(3, '', useIcon: true)),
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
              SizedBox(width: 12),
              SizedBox(width: 55, child: profile(6)),
            ],
          ),
          SizedBox(height: 30),
          button(),
        ],
      ),
    );
  }

  Widget profile(page) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 7;
    },
    child: Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        border: .all(
          width: pixel(context).clamp(1.2, 1.3),
          color: Colors.white.withAlpha(150),
        ),
        image: user.profile != null
            ? DecorationImage(image: FileImage(File(user.profile!)))
            : null,
        borderRadius: .circular(50),
      ),
      child: user.profile == null ? Center(
        child: noto600Text('미등록', Colors.white, 15),
      ) : null,
    ),
  );

  Widget button() => Container(
    width: 200,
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
          blurRadius: 15,
          offset: Offset(0, 15),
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
                baseAlertDialog(context, '입력하신 정보로 하시겠습니까?', '닫기', '시작하기'),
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
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [
            nanumText('시작하기', Colors.white, 18),
            SizedBox(width: 5),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset('assets/icons/arrow.svg', width: 25),
            ),
          ],
        ),
      ),
    ),
  );

  Widget check(page, text, {useIcon = false}) => GestureDetector(
    onTap: () {
      FlowController.pageIndex.value = page;
      FlowController.backIndex = 7;
    },
    child: Container(
      padding: .symmetric(horizontal: useIcon ? 6 : 25),
      width: sizew(context),
      height: 55,
      decoration: BoxDecoration(
        border: .all(
          width: pixel(context).clamp(1.2, 1.3),
          color: Colors.white.withAlpha(150),
        ),
        borderRadius: .circular(50),
      ),
      alignment: .centerLeft,
      child: useIcon
          ? SvgPicture.asset(
              'assets/icons/${user.gender == 'F' ? 'fe' : ''}male.svg',
            )
          : noto500Text(text, Colors.white, 15),
    ),
  );
}
