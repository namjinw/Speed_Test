import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class StartEnter extends StatefulWidget {
  const StartEnter({super.key});

  @override
  State<StartEnter> createState() => _StartEnterState();
}

class _StartEnterState extends State<StartEnter> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      bottom: 290,
      child: Column(mainAxisSize: .min, children: [button()]),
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
          onTap: () {
            FlowController.pageIndex.value++;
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
    ),
  );
}
