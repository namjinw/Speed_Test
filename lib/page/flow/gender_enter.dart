import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../medel/user.dart';

class GenderEnter extends StatefulWidget {
  const GenderEnter({super.key});

  @override
  State<GenderEnter> createState() => _GenderEnterState();
}

class _GenderEnterState extends State<GenderEnter> {
  String gender = '';

  User get user => FlowController.user.value;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 385,
      child: Center(
        child: Row(
          mainAxisSize: .min,
          children: [
            genderButton('F', 75),
            SizedBox(width: 25),
            genderButton('M', 75),
          ],
        ),
      ),
    );
  }

  Widget genderButton(gender, double size) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(16),
      onTap: () {
        FlowController.user.value.gender = gender;

        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }

        FlowController.pageIndex.value++;
        setState(() {});
      },
      child: AnimatedContainer(
        padding: .all(10),
        duration: Duration(milliseconds: 400),
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: .circular(16),
          color: user.gender == gender ? Colors.white : Colors.transparent,
          border: .all(width: pixel(context).clamp(1.2, 1.5), color: Colors.white.withAlpha(200)),
        ),
        child: SvgPicture.asset(
          'assets/icons/${gender == 'F' ? 'fe' : ''}male.svg',
          colorFilter: ColorFilter.mode(
            user.gender == gender ? background.last : Colors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),
  );
}
