import 'dart:math';

import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../user/user.dart';

class BirthEnter extends StatefulWidget {
  const BirthEnter({super.key});

  @override
  State<BirthEnter> createState() => _BirthEnterState();
}

class _BirthEnterState extends State<BirthEnter> {
  User get user => FlowController.user.value;

  DateTime get birth => FlowController.user.value.birth;
  final DateTime now = DateTime.now();

  List<DateTime> getDate(DateTime nowMonth) {
    final first = DateTime(nowMonth.year, nowMonth.month, 1);
    final last = DateTime(nowMonth.year, nowMonth.month + 1, 0);
    final weekDays = first.weekday % 7;

    final total = weekDays + last.day;
    final totalSize = total > 35 ? 42 : 35;
    final nextDays = totalSize - total;

    List<DateTime> date = [];

    List.generate(
      weekDays,
      (index) => date.add(first.subtract(Duration(days: weekDays - index))),
    );
    List.generate(
      last.day,
      (index) => date.add(DateTime(nowMonth.year, nowMonth.month, index + 1)),
    );
    List.generate(
      nextDays,
      (index) =>
          date.add(DateTime(nowMonth.year, nowMonth.month + 1, index + 1)),
    );

    return date;
  }

  Future<void> valid() async {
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
      left: 35,
      right: 35,
      top: 300,
      child: Column(
        mainAxisSize: .min,
        children: [title(), SizedBox(height: 10), calender()],
      ),
    );
  }

  Widget calender() {
    final days = getDate(birth);

    return AnimatedSwitcher(
      duration: Duration(milliseconds: 400),
      transitionBuilder: (child, animation) => SlideTransition(
        position: Tween<Offset>(begin: Offset(0, 0.05), end: Offset(0, 0))
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: Container(
        key: ValueKey(birth.year + birth.month),
        height: 400,
        child: GridView(
          padding: .zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
          ),
          children: .generate(days.length, (index) => dayItem(days[index])),
        ),
      ),
    );
  }

  Widget dayItem(DateTime value) {
    final isMonth = value.month == birth.month;
    final selected =
        value.year == birth.year &&
        value.month == birth.month &&
        value.day == birth.day;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(30),
        onTap: () {
          if (value.year != now.year - user.age! + 1) {
            ShowSnackerBar(context, Icons.calendar_today, '태어난 년도가 ${now.year - user.age! + 1}년도로 다릅니다!');
            return;
          }
          FlowController.user.value = FlowController.user.value.setDate(
            day: value.day,
          );
          valid();
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: .circular(30),
            border: .all(
              color: selected ? Colors.white : Colors.transparent,
              width: pixel(context).clamp(1.1, 1.3),
            ),
          ),
          width: 30,
          height: 30,
          child: Center(
            child: nanum600Text(
              '${value.day}',
              isMonth ? Colors.white : Colors.white.withAlpha(100),
              18,
            ),
          ),
        ),
      ),
    );
  }

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [
      yearPicker(),
      monthPicker(),
      Icon(Icons.arrow_drop_down, size: 30, color: Colors.white),
    ],
  );

  Widget yearPicker() => basePopup(
    '${birth.year}.',
    List.generate(99, (index) => item(now.year - index)),
    (value) {
      FlowController.user.value = FlowController.user.value.setDate(
        year: value,
      );
      setState(() {});
    },
    -10,
  );

  Widget monthPicker() => basePopup(
    '${birth.month}',
    List.generate(12, (index) => item(index + 1)),
    (value) {
      FlowController.user.value = FlowController.user.value.setDate(
        month: value,
      );
      setState(() {});
    },
    10,
  );

  Widget basePopup(text, list, change, double x) => PopupMenuButton(
    constraints: BoxConstraints(maxWidth: 80, maxHeight: 300),
    color: background.first,
    offset: Offset(x, 36),
    clipBehavior: .hardEdge,
    itemBuilder: (context) => list,
    onSelected: change,
    child: nanum600Text(text, Colors.white, 27),
  );

  PopupMenuItem item(value) => PopupMenuItem(
    value: value,
    child: Center(child: nanum600Text('${value}', Colors.white, 20)),
  );
}
