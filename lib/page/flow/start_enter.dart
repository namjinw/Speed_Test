import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class StartEnter extends StatefulWidget {
  const StartEnter({super.key});

  @override
  State<StartEnter> createState() => _StartEnterState();
}

class _StartEnterState extends State<StartEnter> {
  final TextEditingController name = TextEditingController(
    text: FlowController.user.value.name,
  );

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 295,
      child: Center(
        child: Column(mainAxisSize: .min, children: [button()]),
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
          FlowController.pageIndex.value++;
          await Future.delayed(Duration(milliseconds: 100));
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
}
