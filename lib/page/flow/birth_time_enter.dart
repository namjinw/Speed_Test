import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class BirthTimeEnter extends StatefulWidget {
  const BirthTimeEnter({super.key});

  @override
  State<BirthTimeEnter> createState() => _BirthTimeEnterState();
}

class _BirthTimeEnterState extends State<BirthTimeEnter> {
  final DateTime now = DateTime.now();
  bool timeChange = false;

  bool get isAm => birth.hour < 12;

  DateTime get birth => FlowController.user.value.birth;

  void APChange(bool toAM) {
    final newHour = (birth.hour < 12 == toAM)
        ? birth.hour
        : (toAM ? birth.hour - 12 : birth.hour + 12);
    FlowController.user.value = FlowController.user.value.setDate(
      hour: newHour,
    );
    setState(() {});
  }

  double size = 180;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 30,
      right: 30,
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
      opacity: timeChange ? 1 : 0,
      duration: Duration(milliseconds: 200),
      child: Column(
        children: [
          nanumText('분을 선택해주세요.', Colors.white, 20),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: .spaceBetween,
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
      onTap: () async {
        FlowController.user.value = FlowController.user.value.setDate(
          minute: value,
        );
        setState(() {});

        await FlowController.saveUser();

        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }

        FlowController.pageIndex.value++;
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          shape: .circle,
          border: .all(
            width: pixel(context).clamp(1.2, 1.3),
            color: value == birth.minute ? Colors.white : Colors.transparent,
          ),
        ),
        child: Center(child: nanum600Text('${value}', Colors.white, 22)),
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
            width: pixel(context).clamp(1.3, 1.4),
            color: Colors.white,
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
      CircleAvatar(backgroundColor: Colors.white, radius: 3.5),
      hand(),
      numbers(),
    ],
  );

  Widget hand() {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final angle = (h / 12) * math.pi * 2 - math.pi / 2;

    return Transform.rotate(
      angle: angle,
      child: Container(
        height: pixel(context).clamp(1.2, 1.3),
        padding: .symmetric(horizontal: 33),
        width: size,
        alignment: .centerRight,
        child: Container(width: size / 2 - 36, color: Colors.white),
      ),
    );
  }

  Widget numbers() => Stack(
    children: .generate(12, (index) {
      final number = index == 0 ? 12 : index;
      final angle = -(math.pi / 2) + index * (math.pi * 2 / 12);
      final center = size / 2 - 18;
      final radius = size / 2 - 18;

      final double x = radius + center * math.cos(angle);
      final double y = radius + center * math.sin(angle);

      return numberItem(number, x, y);
    }),
  );

  Widget numberItem(number, double x, double y) {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final newHour = isAm
        ? (number == 12 ? 0 : number)
        : (number == 12 ? 12 : number + 12);

    return Positioned(
      left: x - 1.5,
      top: y - 1.5,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(34),
          onTap: () {
            FlowController.user.value = FlowController.user.value.setDate(
              hour: newHour,
            );
            timeChange = true;
            setState(() {});
          },
          child: AnimatedContainer(
            width: 35,
            height: 35,
            duration: Duration(milliseconds: 200),
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(
                width: pixel(context).clamp(1.2, 1.3),
                color: number == h ? Colors.white : Colors.transparent,
              ),
            ),
            child: Center(child: nanum600Text('${number}', Colors.white, 17)),
          ),
        ),
      ),
    );
  }

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [changeWidget(), SizedBox(width: 10), toggle()],
  );

  Widget toggle() => ToggleButtons(
    children: [apItem(isAm, 'AM'), apItem(!isAm, 'PM')],
    isSelected: [isAm, !isAm],
    borderRadius: .circular(10),
    constraints: BoxConstraints(maxWidth: 38, minHeight: 28),
    direction: .vertical,
    borderWidth: pixel(context).clamp(1.1, 1.3),
    selectedBorderColor: Colors.white,
    disabledBorderColor: Colors.white.withAlpha(100),
    borderColor: Colors.white.withAlpha(100),
    onPressed: (index) {
      APChange(index == 0);
    },
  );

  Widget apItem(ap, text) => Center(
    child: nanumText(text, ap ? Colors.white : Colors.white.withAlpha(100), 15),
  );

  Widget changeWidget() => Row(
    spacing: 15,
    children: [
      changeItem(false, '${DateFormat('hh').format(birth)}'),
      nanumText(':', Colors.white, 28),
      changeItem(true, '${DateFormat('mm').format(birth)}'),
    ],
  );

  Widget changeItem(changes, text) => Material(
    color: Colors.transparent,

    child: InkWell(
      borderRadius: .circular(14),
      onTap: () {
        timeChange = changes;
        setState(() {});
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: .symmetric(
          horizontal: timeChange == changes ? 15 : 0,
          vertical: 6,
        ),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: .circular(14),
          border: .all(
            width: pixel(context).clamp(1.2, 1.3),
            color: timeChange == changes
                ? Colors.white.withAlpha(100)
                : Colors.transparent,
          ),
        ),
        child: nanumText(
          text,
          timeChange == changes ? Colors.white : Colors.white.withAlpha(100),
          28,
        ),
      ),
    ),
  );
}
