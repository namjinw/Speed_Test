import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class GenderEnter extends StatefulWidget {
  const GenderEnter({super.key});

  @override
  State<GenderEnter> createState() => _GenderEnterState();
}

class _GenderEnterState extends State<GenderEnter> {
  Future<void> valid(String gender) async {
    FlowController.user.value.gender = gender;
    await FlowController.saveUser();

    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }

    FlowController.pageIndex.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 50,
      right: 50,
      top: 375,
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
        await valid(gender);
      },
      child: AnimatedContainer(
        width: size,
        height: size,
        padding: .all(10),
        duration: Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: gender == FlowController.user.value.gender
              ? Colors.white
              : Colors.transparent,
          border: .all(
            width: pixel(context).clamp(1.1, 1.3),
            color: Colors.white,
          ),
          borderRadius: .circular(16),
        ),
        child: SvgPicture.asset(
          'assets/icons/${gender == 'F' ? 'fe' : ''}male.svg',
          colorFilter: ColorFilter.mode(
            gender == FlowController.user.value.gender
                ? background.last
                : Colors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
    ),
  );
}
