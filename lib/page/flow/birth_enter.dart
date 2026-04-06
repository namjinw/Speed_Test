import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/model/user.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BirthEnter extends StatefulWidget {
  const BirthEnter({super.key});

  @override
  State<BirthEnter> createState() => _BirthEnterState();
}

class _BirthEnterState extends State<BirthEnter> {
  List<DateTime> getDates(DateTime nowMonth) {
    final first = DateTime(nowMonth.year, nowMonth.month, 1);
    final last = DateTime(nowMonth.year, nowMonth.month + 1, 0);
    final weekDays = first.weekday % 7;

    final total = weekDays + last.day;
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

  User get user => FlowController.user.value;
  final DateTime now = DateTime.now();

  DateTime get birth => FlowController.user.value.birth;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 30,
      right: 30,
      top: 300,
      child: Column(
        mainAxisAlignment: .center,
        children: [title(), SizedBox(height: 10), calender()],
      ),
    );
  }

  Widget calender() {
    final date = getDates(birth);

    return AnimatedSwitcher(
      duration: Duration(milliseconds: 300),
      transitionBuilder: (child, animation) =>
          FadeTransition(opacity: animation, child: child),
      child: Container(
        key: ValueKey(birth.month + birth.year),
        height: 400,
        child: GridView(
          padding: .zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
          ),
          children: .generate(date.length, (index) => days(date[index])),
        ),
      ),
    );
  }

  Widget days(DateTime value) {
    final isMonth = value.month == birth.month;
    final selected =
        value.year == birth.year &&
        value.month == birth.month &&
        value.day == birth.day;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(40),
        onTap: () {
          if (value.year != now.year - user.age! + 1) {
            ShowSnackerBar(context, Icons.calendar_today, '태어난 년도가 다릅니다!');
            return;
          }
          if (value.isAfter(now)) {
            ShowSnackerBar(
              context,
              Icons.calendar_today,
              '태어난 날짜는 오늘 이후 날짜로 입력할 수 없습니다!',
            );
            return;
          }
          FlowController.user.value = FlowController.user.value.setDate(
            day: value.day,
          );

          if (FlowController.backIndex != null) {
            FlowController.back();
            return;
          }

          FlowController.pageIndex.value++;
        },
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: .circular(40),
            border: .all(
              width: pixel(context).clamp(1.1, 1.3),
              color: selected ? Colors.white : Colors.transparent,
            ),
          ),
          child: Center(
            child: nanum600Text(
              '${value.day}',
              isMonth ? Colors.white : Colors.white.withAlpha(100),
              20,
            ),
          ),
        ),
      ),
    );
  }

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [
      year(),
      month(),
      Icon(Icons.arrow_drop_down, size: 25, color: Colors.white),
    ],
  );

  Widget month() => basePopup(
    '${birth.month}',
    List.generate(12, (index) => item(index + 1)),
    (value) {
      print(value);
      FlowController.user.value = FlowController.user.value.setDate(
        month: value,
      );
      setState(() {});
    },
    20,
  );

  Widget year() => basePopup(
    '${birth.year}.',
    List.generate(99, (index) => item(now.year - index)),
    (value) {
      print(value);
      FlowController.user.value = FlowController.user.value.setDate(
        year: value,
      );
      setState(() {});
    },
    -10,
  );

  PopupMenuItem item(value) => PopupMenuItem(
    child: Center(child: nanum600Text('${value}', Colors.white, 20)),
    value: value,
  );

  Widget basePopup(text, list, change, double x) => PopupMenuButton(
    constraints: BoxConstraints(maxHeight: 300, maxWidth: 80),
    clipBehavior: .hardEdge,
    color: background.first,
    offset: Offset(x, 40),
    onSelected: change,
    child: nanum600Text(text, Colors.white, 28),
    itemBuilder: (context) => list,
  );
}
