import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class BirthTimeEnter extends StatefulWidget {
  const BirthTimeEnter({super.key});

  @override
  State<BirthTimeEnter> createState() => _BirthTimeEnterState();
}

class _BirthTimeEnterState extends State<BirthTimeEnter> {
  final DateTime now = DateTime.now();
  bool timeChange = false;

  DateTime get birt => FlowController.user.value.birth;

  bool get isAM => birt.hour < 12;
  double size = 180;

  void APChange(bool toAM) {
    final h = birt.hour;
    final nweHour = (h < 12 == toAM) ? h : (toAM ? h - 12 : h + 12);
    FlowController.user.value = FlowController.user.value.getDate(
      hour: nweHour,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 25,
      right: 25,
      top: 295,
      child: Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            title(),
            SizedBox(height: 30),
            clock(),
            SizedBox(height: 35),
            minute(),
          ],
        ),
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
          nanumText('분을 선택해주세요.', Colors.white, 18),
          SizedBox(height: 10),
          minuteNumbers(),
        ],
      ),
    ),
  );

  Widget minuteNumbers() => Row(
    mainAxisAlignment: .center,
    spacing: 10,
    children: .generate(6, (index) => minuteItem(index * 10)),
  );

  Widget minuteItem(value) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(40),
      onTap: () {
        FlowController.user.value = FlowController.user.value.getDate(minute: value);
        setState(() {});

        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }

        FlowController.pageIndex.value++;
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        width: 45,
        decoration: BoxDecoration(
          borderRadius: .circular(45),
          border: .all(width: pixel(context).clamp(1.2, 1.5), color: value == birt.minute ? Colors.white : Colors.transparent)
        ),
        height: 45,
        child: Center(child: nanumText('${value}', Colors.white, 22)),
      ),
    ),
  );

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [timeChangeTitle(), SizedBox(width: 15), toggle()],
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
          shape: .circle,
          border: .all(width: pixel(context).clamp(1.2, 1.5), color: Colors.white),
        ),
        child: clockBody(),
      ),
    ),
  );

  Widget clockBody() => Stack(
    alignment: .center,
    children: [
      CircleAvatar(radius: 3.5, backgroundColor: Colors.white),
      hand(),
      numbers(),
    ],
  );

  Widget hand() {
    final h = birt.hour % 12 == 0 ? 12 : birt.hour % 12;
    final angle = (h / 12) * math.pi * 2 - (math.pi / 2);

    return Transform.rotate(
      angle: angle,
      child: Container(
        width: sizew(context),
        height: pixel(context).clamp(1.1, 1.2),
        alignment: .centerRight,
        padding: .symmetric(horizontal: 35),
        child: Container(width: size / 2 - 35, color: Colors.white),
      ),
    );
  }

  Widget numbers() => Stack(
    children: .generate(12, (index) {
      final angel = -(math.pi / 2) + index * (math.pi * 2 / 12);
      final center = size / 2;
      final radius = size / 2 - 19;

      final number = index == 0 ? 12 : index;
      final x = center + radius * math.cos(angel) - 18;
      final y = center + radius * math.sin(angel) - 18;

      return HourItem(number, x, y);
    }),
  );

  Widget HourItem(number, double x, double y) {
    final h = birt.hour % 12 == 0 ? 12 : birt.hour % 12;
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
            FlowController.user.value = FlowController.user.value.getDate(
              hour: newHour,
            );
            timeChange = true;
            print(birt.hour);
            setState(() {});
          },
          child: AnimatedContainer(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              borderRadius: .circular(35),
              border: .all(
                width: pixel(context).clamp(1.2, 1.5),
                color: number == h ? Colors.white : Colors.transparent,
              ),
            ),
            duration: Duration(milliseconds: 200),
            child: Center(child: nanumText('${number}', Colors.white, 15)),
          ),
        ),
      ),
    );
  }

  Widget toggle() => ToggleButtons(
    borderRadius: .circular(10),
    direction: .vertical,
    constraints: BoxConstraints(maxWidth: 40, minHeight: 25),
    borderColor: Colors.white.withAlpha(100),
    disabledBorderColor: Colors.white.withAlpha(100),
    selectedBorderColor: Colors.white,
    onPressed: (index) {
      APChange(index == 0);
    },
    children: [apItem('AM', isAM), apItem('PM', !isAM)],
    isSelected: [isAM, !isAM],
  );

  Widget apItem(text, ap) => Center(
    child: nanumText(text, ap ? Colors.white : Colors.white.withAlpha(100), 15),
  );

  Widget timeChangeTitle() {
    final h = birt.hour % 12 == 0 ? 12 : birt.hour % 12;

    return Row(
      mainAxisAlignment: .center,
      spacing: 12,
      children: [
        changeButton(false, '${h.toString().padLeft(2, '0')}'),
        nanumText(':', Colors.white, 28),
        changeButton(true, '${birt.minute.toString().padLeft(2, '0')}'),
      ],
    );
  }

  Widget changeButton(change, text) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(12),
      onTap: () {
        timeChange = change;
        setState(() {});
      },
      child: AnimatedContainer(
        decoration: BoxDecoration(
          borderRadius: .circular(12),
          border: .all(
            width: pixel(context).clamp(1.2, 1.5),
            color: timeChange == change
                ? Colors.white.withAlpha(100)
                : Colors.transparent,
          ),
        ),
        duration: Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        padding: .symmetric(
          horizontal: timeChange == change ? 14 : 0,
          vertical: 5,
        ),
        child: nanumText(
          text,
          timeChange == change ? Colors.white : Colors.white.withAlpha(100),
          28,
        ),
      ),
    ),
  );
}
