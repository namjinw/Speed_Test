import 'dart:math';

import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../user/user.dart';

class GenderEnter extends StatefulWidget {
  const GenderEnter({super.key});

  @override
  State<GenderEnter> createState() => _GenderEnterState();
}

class _GenderEnterState extends State<GenderEnter> {
  User get user => FlowController.user.value;

  Future<void> valid(String text) async {
    FlowController.user.value.gender = text;
    await FlowController.saveUser();
    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }
    setState(() {});

    FlowController.pageIndex.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 380,
      child: Row(
        mainAxisAlignment: .center,
        children: [
          genderButton('F', 75),
          SizedBox(width: 25),
          genderButton('Mz', 75),
        ],
      ),
    );
  }

  Widget genderButton(gender, double size) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(16),
      onTap: () => valid(gender),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: size,
        height: size,
        padding: .all(10),
        decoration: BoxDecoration(
          color: gender == user.gender ? Colors.white : Colors.transparent,
          border: .all(
            width: pixel(context).clamp(1.2, 1.4),
            color: Colors.white,
          ),
          borderRadius: .circular(16),
        ),
        child: SvgPicture.asset(
          'assets/icons/${gender == 'F' ? 'fe' : ''}male.svg',
          colorFilter: ColorFilter.mode(
            gender == user.gender ? background.last : Colors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),
  );
}
