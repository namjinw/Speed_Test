import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class BirthEnter extends StatefulWidget {
  const BirthEnter({super.key});

  @override
  State<BirthEnter> createState() => _BirthEnterState();
}

class _BirthEnterState extends State<BirthEnter> {
  final DateTime now = DateTime.now();

  DateTime get birth => FlowController.user.value.birth;

  List<DateTime> getDate(DateTime nowMonth) {
    final first = DateTime(nowMonth.year, nowMonth.month, 1);
    final last = DateTime(nowMonth.year, nowMonth.month + 1, 0);
    final weekDays = first.weekday % 7;

    final total = last.day + weekDays;
    final totalSize = total > 35 ? 42 : 35;
    final nextDays = totalSize - total;

    List<DateTime> dates = [];

    List.generate(
      weekDays,
      (index) => dates.add(first.subtract(Duration(days: weekDays - index))),
    );
    List.generate(
      last.day,
      (index) => dates.add(DateTime(nowMonth.year, nowMonth.month, index + 1)),
    );
    List.generate(
      nextDays,
      (index) =>
          dates.add(DateTime(nowMonth.year, nowMonth.month + 1, index + 1)),
    );

    return dates;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 40,
      right: 40,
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
      duration: Duration(milliseconds: 500),
      transitionBuilder: (child, animation) => SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0, 0.08),
          end: Offset(0, 0),
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: Container(
        key: ValueKey(birth.year + birth.month),
        height: 400,
        child: GridView(
          physics: NeverScrollableScrollPhysics(),
          padding: .zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 5,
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
        borderRadius: .circular(50),
        onTap: () async {
          if (value.year != (now.year - FlowController.user.value.age! + 1)) {
            ShowSanckerBar(
              context,
              Icons.calendar_today,
              '태어난 년도가 ${now.year - FlowController.user.value.age! + 1}년 입니다!',
            );
            return;
          }
          if (value.isAfter(now)) {
            ShowSanckerBar(
              context,
              Icons.calendar_today,
              '오늘 보다 이전 날짜를 선택해주세요!',
            );
            return;
          }

          FlowController.user.value = FlowController.user.value.setDate(
            day: value.day,
          );
          await FlowController.saveUser();

          if (FlowController.backIndex != null) {
            FlowController.back();
            return;
          }

          FlowController.pageIndex.value++;
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          decoration: BoxDecoration(
            shape: .circle,
            border: .all(
              width: pixel(context).clamp(1.1, 1.3),
              color: selected ? Colors.white : Colors.transparent,
            ),
          ),
          child: Center(
            child: nanum600Text(
              '${value.day}',
              isMonth ? Colors.white : Colors.white.withAlpha(100),
              19,
            ),
          ),
        ),
      ),
    );
  }

  Widget title() =>
      Row(mainAxisAlignment: .center, children: [yearPicker(), monthPicker()]);

  Widget monthPicker() => basePopup(
    List.generate(12, (index) => item(index + 1)),
    '${birth.month}',
    (value) {
      FlowController.user.value = FlowController.user.value.setDate(
        month: value,
      );
      setState(() {});
    },
    10,
  );

  Widget yearPicker() => basePopup(
    List.generate(99, (index) => item(now.year - index)),
    '${birth.year}.',
    (value) {
      FlowController.user.value = FlowController.user.value.setDate(
        year: value,
      );
      setState(() {});
    },
    -10,
  );

  Widget basePopup(list, text, change, double x) => PopupMenuButton(
    clipBehavior: .hardEdge,
    itemBuilder: (context) => list,
    onSelected: change,
    color: background.first,
    constraints: BoxConstraints(maxHeight: 300, maxWidth: 80),
    offset: Offset(x, 36),
    child: nanum600Text(text, Colors.white, 26),
  );

  PopupMenuItem item(value) => PopupMenuItem(
    value: value,
    child: Center(child: nanum600Text('${value}', Colors.white, 20)),
  );
}
