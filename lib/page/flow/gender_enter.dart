import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/model/user.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GenderEnter extends StatefulWidget {
  const GenderEnter({super.key});

  @override
  State<GenderEnter> createState() => _GenderEnterState();
}

class _GenderEnterState extends State<GenderEnter> {
  User get user => FlowController.user.value;

  void valid(String gender) {
    FlowController.user.value.gender = gender;

    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }

    FlowController.pageIndex.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      bottom: 380,
      child: Row(
        mainAxisAlignment: .center,
        children: [genderBox('F', 75), SizedBox(width: 25), genderBox('M', 75)],
      ),
    );
  }

  Widget genderBox(gender, double size) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(16),
      onTap: () {
        valid(gender);
      },
      child: AnimatedContainer(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: .circular(16),
          border: .all(
            width: pixel(context).clamp(1.2, 1.3),
            color: Colors.white.withAlpha(200),
          ),
          color: gender == user.gender ? Colors.white : Colors.transparent,
        ),
        padding: .all(10),
        duration: Duration(milliseconds: 250),
        curve: Curves.easeOutCirc,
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
