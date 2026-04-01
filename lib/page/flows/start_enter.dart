import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/model/user.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class StartEnter extends StatefulWidget {
  const StartEnter({super.key});

  @override
  State<StartEnter> createState() => _StartEnterState();
}

class _StartEnterState extends State<StartEnter> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 285,
      child: Column(mainAxisSize: .min, children: [button()]),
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
          final bool empty = FlowController.user.value.isEmpty;
          print(empty);

          if (!empty) {
            final bool success = await showDialog(
              context: context,
              builder: (context) => baseAlertDialog(
                context,
                '이전에 입력하던 정보가 있습니다. 이어서 하시겠습니까?',
                '새로하기',
                '이어하기',
              ),
            );

            if (success) {
              await FlowController.getPageIndex();
              return;
            }
          }
          FlowController.user.value = User.empty();
          FlowController.pageIndex.value++;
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
}
