import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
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
      left: 55,
      right: 55,
      bottom: 270,
      child: Column(children: [button()]),
    );
  }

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
        onTap: () {
          if (FlowController.pageIndex.value == 0) {
            FlowController.pageIndex.value++;
          }
        },
        child: Row(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [
            nanumText('시작하기', Colors.white, 18),
            SizedBox(width: 5,),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset('assets/icons/arrow.svg', width: 25,),
            ),
          ],
        ),
      ),
    ),
  );
}
