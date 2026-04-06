import 'dart:math';
import 'dart:math' as math;

import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/model/user.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class BirthTimeEnter extends StatefulWidget {
  const BirthTimeEnter({super.key});

  @override
  State<BirthTimeEnter> createState() => _BirthTimeEnterState();
}

class _BirthTimeEnterState extends State<BirthTimeEnter> {
  User get user => FlowController.user.value;
  final DateTime now = DateTime.now();

  DateTime get birth => FlowController.user.value.birth;
  bool timeChange = false;

  bool get isAM => birth.hour < 12;

  void APChange(bool toAM) {
    final h = birth.hour;
    final newHour = (h < 12 == toAM) ? h : (toAM ? h - 12 : h + 12);
    FlowController.user.value = FlowController.user.value.setDate(
      hour: newHour,
    );
    setState(() {});
  }

  double size = 190;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: 300,
      child: Column(
        mainAxisAlignment: .center,
        children: [
          title(),
          SizedBox(height: 25),
          clock(),
          SizedBox(height: 30),
          minute(),
        ],
      ),
    );
  }

  Widget minute() => IgnorePointer(
    ignoring: timeChange ? false : true,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: timeChange ? 1 : 0,
      child: Column(
        children: [
          nanumText('분을 선택해주세요.', Colors.white, 20),
          SizedBox(height: 10),
          Row(
            spacing: 10,
            mainAxisAlignment: .center,
            children: .generate(6, (index) => minuteItem(index * 10)),
          ),
        ],
      ),
    ),
  );

  Widget minuteItem(value) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(45),
      onTap: () {
        FlowController.user.value = FlowController.user.value.setDate(
          minute: value,
        );

        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }

        FlowController.pageIndex.value++;
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: .circle,
          border: .all(
            color: birth.minute == value ? Colors.white : Colors.transparent,
            width: pixel(context).clamp(1.2, 1.3),
          ),
        ),
        child: Center(child: nanum600Text('${value}', Colors.white, 20)),
      ),
    ),
  );

  Widget clock() => IgnorePointer(
    ignoring: timeChange ? true : false,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: timeChange ? 0.5 : 1,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          border: .all(
            color: Colors.white,
            width: pixel(context).clamp(1.2, 1.3),
          ),
          shape: .circle,
        ),
        child: clockBody(),
      ),
    ),
  );

  Widget clockBody() => Stack(
    alignment: .center,
    children: [
      CircleAvatar(radius: 4, backgroundColor: Colors.white),
      hand(),
      numbers(),
    ],
  );

  Widget hand() {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final angle = (h / 12) * math.pi * 2 - (math.pi / 2);

    return Transform.rotate(
      angle: angle,
      child: Container(
        width: size,
        padding: .symmetric(horizontal: 38),
        alignment: .centerRight,
        child: Container(
          height: pixel(context).clamp(1.2, 1.3),
          width: size / 2 - 38,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget numbers() => Stack(
    children: .generate(12, (index) {
      final angle = -(math.pi / 2) + index * (math.pi * 2 / 12);
      final center = size / 2;
      final radius = size / 2 - 20;

      final x = center + radius * math.cos(angle) - 21;
      final y = center + radius * math.sin(angle) - 21;
      final number = index == 0 ? 12 : index;

      return hourItem(number, x, y);
    }),
  );

  Widget hourItem(number, double x, double y) {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final newHour = isAM
        ? (number == 12 ? 0 : number)
        : (number == 12 ? 12 : number + 12);

    return Positioned(
      left: x,
      top: y,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(40),
          onTap: () {
            FlowController.user.value = FlowController.user.value.setDate(
              hour: newHour,
            );
            timeChange = true;
            setState(() {});
          },
          child: AnimatedContainer(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(
                width: pixel(context).clamp(1.2, 1.3),
                color: number == h ? Colors.white : Colors.transparent,
              ),
            ),
            duration: Duration(milliseconds: 200),
            child: Center(child: nanum600Text('${number}', Colors.white, 18)),
          ),
        ),
      ),
    );
  }

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [changeTime(), SizedBox(width: 15), toggle()],
  );

  Widget toggle() => ToggleButtons(
    borderRadius: .circular(14),
    constraints: BoxConstraints(maxWidth: 40, maxHeight: 28),
    splashColor: Colors.white.withAlpha(60),
    direction: .vertical,
    borderWidth: pixel(context).clamp(1.2, 1.3),
    selectedBorderColor: Colors.white,
    borderColor: Colors.white.withAlpha(100),
    disabledBorderColor: Colors.white.withAlpha(100),
    onPressed: (index) {
      APChange(index == 0);
    },
    children: [APItem('AM', isAM), APItem('PM', !isAM)],
    isSelected: [isAM, !isAM],
  );

  Widget APItem(text, ap) => Center(
    child: nanumText(text, ap ? Colors.white : Colors.white.withAlpha(100), 16),
  );

  Widget changeTime() => Row(
    spacing: 15,
    mainAxisSize: .min,
    children: [
      changeItem('${DateFormat('hh').format(birth)}', false),
      nanumText(':', Colors.white, 30),
      changeItem('${DateFormat('mm').format(birth)}', true),
    ],
  );

  Widget changeItem(text, change) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(12),
      onTap: () {
        timeChange = change;
        setState(() {});
      },
      child: AnimatedContainer(
        curve: Curves.easeOutCubic,
        padding: .symmetric(
          horizontal: change == timeChange ? 12 : 0,
          vertical: 5,
        ),
        duration: Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: .circular(12),
          border: .all(
            width: pixel(context).clamp(1.2, 1.3),
            color: change == timeChange
                ? Colors.white.withAlpha(100)
                : Colors.transparent,
          ),
        ),
        child: nanum600Text(
          text,
          change == timeChange ? Colors.white : Colors.white.withAlpha(100),
          30,
        ),
      ),
    ),
  );
}
