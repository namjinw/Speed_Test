import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class BloodEnter extends StatefulWidget {
  const BloodEnter({super.key});

  @override
  State<BloodEnter> createState() => _BloodEnterState();
}

class _BloodEnterState extends State<BloodEnter> {
  Future<void> valid(String blood) async {
    FlowController.user.value.bloodType = blood;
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
      top: 310,
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            height: 300,
            child: GridView(
              padding: .symmetric(horizontal: 30),
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 2,
              ),
              children: [
                bloodButton('A', 90),
                bloodButton('B', 90),
                bloodButton('O', 90),
                bloodButton('AB', 90),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget bloodButton(blood, double size) => Center(
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(16),
        onTap: () async {
          await valid(blood);
        },
        child: AnimatedContainer(
          width: size,
          height: size,
          duration: Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: blood == FlowController.user.value.bloodType
                ? Colors.white
                : Colors.transparent,
            border: .all(
              width: pixel(context).clamp(1.1, 1.3),
              color: Colors.white,
            ),
            borderRadius: .circular(16),
          ),
          child: Center(
            child: noto600Text(
              blood,
              blood == FlowController.user.value.bloodType
                  ? background.last
                  : Colors.white,
              28,
            ),
          ),
        ),
      ),
    ),
  );
}
