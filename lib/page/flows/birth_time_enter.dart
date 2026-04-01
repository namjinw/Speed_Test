import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class BirthTimeEnter extends StatefulWidget {
  const BirthTimeEnter({super.key});

  @override
  State<BirthTimeEnter> createState() => _BirthTimeEnterState();
}

class _BirthTimeEnterState extends State<BirthTimeEnter> {
  DateTime get birth => FlowController.user.value.birth;
  bool timeChange = false;

  bool get isAM => birth.hour < 12;
  double size = 180;

  void APChange(bool toAM) {
    final newHour = (birth.hour < 12 == toAM)
        ? birth.hour
        : (toAM ? birth.hour - 12 : birth.hour + 12);
    FlowController.user.value = FlowController.user.value.getDate(
      hour: newHour,
    );
    // 이거 틀림
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: 310,
      child: Column(
        mainAxisAlignment: .center,
        children: [
          title(),
          SizedBox(height: 30),
          clock(),
          SizedBox(height: 15),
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
          NaNumText('분을 선택해주세요.', Colors.white, 20),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: .center,
            spacing: 10,
            children: .generate(6, (index) => minuteItem(index * 10)),
          ),
        ],
      ),
    ),
  );

  Widget minuteItem(value) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(42),
      onTap: () async {
        FlowController.user.value = FlowController.user.value.getDate(
          minute: value,
        );
        await FlowController.saveUser(FlowController.user.value);
        if (FlowController.backIndex != null) {
          FlowController.back();
          return;
        }
        setState(() {});
        FlowController.pageIndex.value++;
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 150),
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          borderRadius: .circular(42),
          border: .all(
            width: pixel(context).clamp(1.2, 1.5),
            color: birth.minute == value ? Colors.white : Colors.transparent,
          ),
        ),
        child: Center(child: NaNumText('${value}', Colors.white, 22)),
      ),
    ),
  );

  Widget title() => Row(
    mainAxisSize: .min,
    children: [timeChangeWidget(), SizedBox(width: 15), toggle()],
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
          borderRadius: .circular(size),
          border: .all(color: Colors.white, width: pixel(context).clamp(1.2, 1.5)),
        ),
        child: clockBody(),
      ),
    ),
  );

  Widget clockBody() => Stack(
    alignment: .center,
    children: [
      CircleAvatar(radius: 3.5, backgroundColor: Colors.white),
      Hours(),
      hand(),
    ],
  );

  Widget hand() {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final angle = (h / 12) * math.pi * 2 - math.pi / 2;

    return Transform.rotate(
      angle: angle,
      child: Container(
        width: size,
        height: pixel(context).clamp(1.2, 1.5),
        padding: .symmetric(horizontal: 36),
        alignment: .centerRight,
        child: Container(width: size / 2 - 36, color: Colors.white),
      ),
    );
  }

  Widget Hours() => Stack(
    children: .generate(12, (index) {
      final number = index == 0 ? 12 : index;
      final angle = -(math.pi / 2) + index * (math.pi * 2 / 12);
      final center = size / 2;
      final radius = size / 2 - 19;
      final x = center + radius * math.cos(angle) - 19;
      final y = center + radius * math.sin(angle) - 19;

      return hourItem(number, x, y);
    }),
  );

  Widget hourItem(value, double x, double y) {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;
    final hour = isAM
        ? (value == 12 ? 0 : value)
        : (value == 12 ? 12 : value + 12);

    return Positioned(
      left: x,
      top: y,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(36),
          onTap: () {
            FlowController.user.value = FlowController.user.value.getDate(
              hour: hour,
            );
            timeChange = true;
            setState(() {});
          },
          child: AnimatedContainer(
            decoration: BoxDecoration(
              borderRadius: .circular(30),
              border: .all(
                width: pixel(context).clamp(1.2, 1.5),
                color: h == value ? Colors.white : Colors.transparent,
              ),
            ),
            width: 36,
            height: 36,
            duration: Duration(milliseconds: 140),
            child: Center(child: NaNumText('${value}', Colors.white, 17)),
          ),
        ),
      ),
    );
  }

  Widget toggle() => ToggleButtons(
    children: [toggleItem('AM', isAM), toggleItem('PM', !isAM)],
    direction: .vertical,
    onPressed: (index) {
      APChange(index == 0);
    },
    isSelected: [isAM, !isAM],
    borderRadius: .circular(8),
    selectedBorderColor: Colors.white,
    borderColor: Colors.white.withAlpha(100),
    disabledBorderColor: Colors.white.withAlpha(100),
    constraints: BoxConstraints(maxWidth: 40, maxHeight: 25),
  );

  Widget toggleItem(text, ap) => Center(
    child: NaNumText(text, ap ? Colors.white : Colors.white.withAlpha(100), 14),
  );

  Widget timeChangeWidget() {
    final h = birth.hour % 12 == 0 ? 12 : birth.hour % 12;

    return Row(
      spacing: 15,
      children: [
        changeTime('${h.toString().padLeft(2, '0')}', false),
        NaNumText(':', Colors.white, 28),
        changeTime('${birth.minute.toString().padLeft(2, '0')}', true),
      ],
    );
  }

  Widget changeTime(text, change) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(14),
      onTap: () {
        timeChange = change;
        setState(() {});
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          border: .all(
            color: timeChange == change
                ? Colors.white.withAlpha(120)
                : Colors.transparent,
            width: pixel(context).clamp(1.2, 1.5),
          ),
          borderRadius: .circular(14),
        ),
        padding: .symmetric(
          horizontal: timeChange == change ? 14 : 0,
          vertical: 5,
        ),
        child: Center(
          child: NaNumText(
            text,
            timeChange == change ? Colors.white : Colors.white.withAlpha(100),
            28,
          ),
        ),
      ),
    ),
  );
}
