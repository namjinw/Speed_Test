import 'dart:math';
import 'dart:math' as math;

import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../user/user.dart';

class BirthTimeEnter extends StatefulWidget {
  const BirthTimeEnter({super.key});

  @override
  State<BirthTimeEnter> createState() => _BirthTimeEnterState();
}

class _BirthTimeEnterState extends State<BirthTimeEnter> {
  User get user => FlowController.user.value;

  DateTime get birth => FlowController.user.value.birth;
  bool timeChange = false;

  bool get isAM => FlowController.user.value.birth.hour < 12;

  void APChange(bool toAM) {
    final h = birth.hour;
    final newHour = (h < 12 == toAM) ? h : (toAM ? h - 12 : h + 12);
    FlowController.user.value = FlowController.user.value.setDate(
      hour: newHour,
    );
    setState(() {});
  }

  final DateTime now = DateTime.now();

  Future<void> valid() async {
    await FlowController.saveUser();
    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }
    setState(() {});

    FlowController.pageIndex.value++;
  }

  double size = 180;

  @override
  Widget build(BuildContext context) {
    print('BirthTimeEnter build - birth: ${birth}, timeChange: $timeChange');
    
    return Positioned(
      left: 35,
      right: 35,
      top: 300,
      child: Column(
        mainAxisSize: .min,
        children: [
          title(),
          SizedBox(height: 30),
          clock(),
          SizedBox(height: 30),
          minuteWidget(),
        ],
      ),
    );
  }

  Widget minuteWidget() => IgnorePointer(
    ignoring: timeChange ? false : true,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: timeChange ? 1 : 0,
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
      onTap: () {
        FlowController.user.value = FlowController.user.value.setDate(minute: value);
        valid();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 45,
        height: 45,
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
          shape: .circle,
          border: .all(width: pixel(context).clamp(1.2, 1.3), color: Colors.white),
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
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final angle = (h / 12) * math.pi * 2 - math.pi / 2;

    return Transform.rotate(
      angle: angle,
      child: Container(
        width: size,
        height: pixel(context).clamp(1.2, 1.3),
        padding: .symmetric(horizontal: 33),
        alignment: .centerRight,
        child: Container(color: Colors.white, width: size / 2 - 34),
      ),
    );
  }

  Widget numbers() => Stack(
    children: .generate(12, (index) {
      final angle = -(math.pi / 2) + index * (math.pi * 2 / 12);

      final center = size / 2;
      final radius = size / 2 - (35 / 2);

      final value = index == 0 ? 12 : index;
      final x = center + radius * math.cos(angle) - (35 / 2) - 1;
      final y = center + radius * math.sin(angle) - (35 / 2) - 1;

      return numberItem(value, x, y);
    }),
  );

  Widget numberItem(value, double x, double y) {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final newHour = isAM
        ? (value == 12 ? 0 : value)
        : (value == 12 ? 12 : value + 12);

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
            print(birth.hour);
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(
                width: pixel(context).clamp(1.1, 1.2),
                color: value == h ? Colors.white : Colors.transparent,
              ),
            ),
            child: Center(child: nanum600Text('${value}', Colors.white, 18)),
          ),
        ),
      ),
    );
  }

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [timeTitle(), SizedBox(width: 10), toggle()],
  );

  Widget toggle() => ToggleButtons(
    direction: .vertical,
    borderWidth: 1.3,
    borderColor: Colors.white.withAlpha(100),
    disabledBorderColor: Colors.white.withAlpha(100),
    selectedBorderColor: Colors.white,
    onPressed: (index) {
      APChange(index == 0);
    },
    constraints: BoxConstraints(maxWidth: 40, maxHeight: 25),
    borderRadius: .circular(10),
    children: [apButton('AM', isAM), apButton('PM', !isAM)],
    isSelected: [isAM, !isAM],
  );

  Widget apButton(text, ap) => Center(
    child: nanumText(text, ap ? Colors.white : Colors.white.withAlpha(100), 15),
  );

  Widget timeTitle() => Row(
    spacing: 15,
    children: [
      changeItem(false, '${DateFormat('hh').format(birth)}'),
      nanumText(':', Colors.white, 28),
      changeItem(true, '${DateFormat('mm').format(birth)}'),
    ],
  );

  Widget changeItem(cahnge, text) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(16),
      onTap: () {
        timeChange = cahnge;
        setState(() {});
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: .symmetric(
          horizontal: cahnge == timeChange ? 15 : 0,
          vertical: 6,
        ),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          border: .all(
            width: pixel(context).clamp(1.1, 1.3),
            color: cahnge == timeChange
                ? Colors.white.withAlpha(100)
                : Colors.transparent,
          ),
          borderRadius: .circular(16),
        ),
        child: nanumText(
          text,
          cahnge == timeChange ? Colors.white : Colors.white.withAlpha(100),
          28,
        ),
      ),
    ),
  );
}
