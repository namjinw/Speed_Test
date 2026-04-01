import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class GenderEnter extends StatefulWidget {
  const GenderEnter({super.key});

  @override
  State<GenderEnter> createState() => _GenderEnterState();
}

class _GenderEnterState extends State<GenderEnter> {
  User get user => FlowController.user.value;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 60,
      right: 60,
      top: 385,
      child: Row(
        mainAxisAlignment: .center,
        children: [
          genderButton('F', 75),
          SizedBox(width: 25),
          genderButton('M', 75),
        ],
      ),
    );
  }

  Widget genderButton(gender, double size) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(16),
      onTap: () async {
        FlowController.user.value.gender = gender;
        await FlowController.saveUser(FlowController.user.value);

        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }
        FlowController.pageIndex.value++;
        setState(() {});
      },
      child: AnimatedContainer(
        width: size,
        height: size,
        padding: .all(10),
        decoration: BoxDecoration(
          color: user.gender == gender ? Colors.white : Colors.transparent,
          borderRadius: .circular(16),
          border: .all(width: pixel(context).clamp(1.2, 1.5), color: Colors.white.withAlpha(180)),
        ),
        duration: Duration(milliseconds: 200),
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
