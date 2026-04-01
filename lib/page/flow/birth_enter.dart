import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class BirthEnter extends StatefulWidget {
  const BirthEnter({super.key});

  @override
  State<BirthEnter> createState() => _BirthEnterState();
}

class _BirthEnterState extends State<BirthEnter> {
  final DateTime now = DateTime.now();

  DateTime get birt => FlowController.user.value.birth;

  List<DateTime> getDates(DateTime nowMonth) {
    final first = DateTime(nowMonth.year, nowMonth.month, 1);
    final last = DateTime(nowMonth.year, nowMonth.month + 1, 0);
    final weekDays = last.day % 7;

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
      left: 25,
      right: 25,
      top: 295,
      child: Center(
        child: Column(
          mainAxisSize: .min,
          children: [title(), SizedBox(height: 10), calender()],
        ),
      ),
    );
  }

  Widget calender() {
    final date = getDates(birt);

    return Container(
      height: 400,
      width: sizew(context),
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(begin: Offset(0, 0.1), end: Offset(0, 0.0))
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          ),
        ),
        child: GridView(
          key: ValueKey(birt.year + birt.month),
          padding: .zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 5,
          ),
          children: .generate(date.length, (index) => dayItem(date[index])),
        ),
      ),
    );
  }

  Widget dayItem(DateTime value) {
    final isMonth = value.month == birt.month;
    final selected =
        value.year == birt.year &&
        value.month == birt.month &&
        value.day == birt.day;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (value.year !=
              (now.year - FlowController.user.value.age!.toInt()) + 1) {
            ShowSnackerBar(context, Icons.calendar_today, '태어난 년도가 다릅니다!');
            return;
          }

          FlowController.user.value = FlowController.user.value.getDate(
            year: value.year,
            month: value.month,
            day: value.day,
          );

          if (FlowController.backIndex != null) {
            FlowController.back();
            return;
          }

          FlowController.pageIndex.value++;
          setState(() {});
        },
        borderRadius: .circular(35),
        child: AnimatedContainer(
          decoration: BoxDecoration(
            borderRadius: .circular(35),
            border: .all(
              width: pixel(context).clamp(1.2, 1.5),
              color: selected ? Colors.white : Colors.transparent,
            ),
          ),
          duration: Duration(milliseconds: 250),
          width: 35,
          height: 35,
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

  Widget title() => Row(
    mainAxisAlignment: .center,
    children: [
      yearButton(),
      monthButton(),
      Icon(Icons.arrow_drop_down, size: 20, color: Colors.white),
    ],
  );

  Widget yearButton() => basePopup(
    List.generate(99, (index) => item(now.year - index)),
    (value) {
      FlowController.user.value = FlowController.user.value.getDate(
        year: value,
        day: 1,
      );
      setState(() {});
    },
    -10,
    '${birt.year}.',
  );

  Widget monthButton() => basePopup(
    List.generate(12, (index) => item(index + 1)),
    (value) {
      FlowController.user.value = FlowController.user.value.getDate(
        month: value,
        day: 1,
      );
      setState(() {});
    },
    20,
    '${birt.month}',
  );

  PopupMenuItem item(value) => PopupMenuItem(
    value: value,
    child: Center(child: nanum600Text('${value}', Colors.white, 20)),
  );

  Widget basePopup(list, onChange, double x, text) => PopupMenuButton(
    constraints: BoxConstraints(maxWidth: 80, maxHeight: 350),
    clipBehavior: .hardEdge,
    offset: Offset(x, 36),
    color: background.first,
    itemBuilder: (context) => list,
    onSelected: onChange,
    child: nanum600Text(text, Colors.white, 26),
  );
}
