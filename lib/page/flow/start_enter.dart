import 'package:check2/controller/flow_controller.dart';
import 'package:check2/user/user.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
      bottom: 280,
      child: Column(mainAxisAlignment: .spaceBetween, children: [button()]),
    );
  }

  Widget button() => IgnorePointer(
    ignoring: FlowController.pageIndex.value == 0 ? false : true,
    child: Container(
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
            final notEmpty = await FlowController.getUser();
            print(FlowController.user.value);
            if (notEmpty) {
              final success = await showDialog(
                context: context,
                builder: (context) => baseAlertDialog(
                  context,
                  '이전에 입력하던 정보가 있습니다.\n이어서 하시겠습니까?',
                  '새로하기',
                  '이어하기',
                ),
              );
              if (success) {
                await FlowController.getPage();
                return;
              }
            }

            FlowController.user.value = User.empty();
            FlowController.pageIndex.value++;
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
    ),
  );
}
