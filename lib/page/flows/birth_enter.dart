import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class BirthEnter extends StatefulWidget {
  const BirthEnter({super.key});

  @override
  State<BirthEnter> createState() => _BirthEnterState();
}

class _BirthEnterState extends State<BirthEnter> {
  final now = DateTime.now();

  DateTime get birth => FlowController.user.value.birth;
  String genders = '';

  List<DateTime> getDate(DateTime nowMonth) {
    final first = DateTime(nowMonth.year, nowMonth.month, 1);
    final last = DateTime(nowMonth.year, nowMonth.month + 1, 0);
    final weekDay = last.day % 7;

    final total = weekDay + last.day;
    final totalSize = total > 35 ? 42 : 35;
    final nextDays = totalSize - total;

    List<DateTime> dats = [];

    List.generate(
      weekDay,
          (index) => dats.add(first.subtract(Duration(days: weekDay - index))),
    );
    List.generate(
      last.day,
          (index) =>
          dats.add(DateTime(nowMonth.year, nowMonth.month, index + 1)),
    );
    List.generate(
      nextDays,
          (index) =>
          dats.add(DateTime(nowMonth.year, nowMonth.month + 1, index + 1)),
    );

    return dats;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 40,
      right: 40,
      top: 305,
      child: Column(
        mainAxisAlignment: .center,
        children: [title(), SizedBox(height: 15), calender()],
      ),
    );
  }

  Widget title() => Row(mainAxisAlignment: .center, children: [titleText()]);

  Widget calender() {
    final dates = getDate(birth);

    return AnimatedSwitcher(
      transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child,),
      duration: Duration(milliseconds: 300),
      child: Container(
        key: ValueKey(birth.year + birth.month),
        height: 400,
        width: sizew(context),
        child: GridView(
          padding: .zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 6,
          ),
          children: .generate(dates.length, (index) => dateItem(dates[index])),
        ),
      ),
    );
  }

  Widget dateItem(DateTime days) {
    final isMonth = birth.month == days.month;
    final selected = birth.year == days.year && birth.month == days.month &&
        birth.day == days.day;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          if (days.year != (now.year - FlowController.user.value.age!.toInt() + 1)) {
            ShowSnackBar(context, Icons.calendar_today, '태어난 년도가 다릅니다!');
            return;
          }
          if (days.isAfter(now)) {
            ShowSnackBar(context, Icons.calendar_month, '생년월일은 오늘 이후 날짜로 선택하면 안됩니다!');
            return;
          }
          FlowController.user.value.birth = days;
          await FlowController.saveUser(FlowController.user.value);
          if (FlowController.backIndex != null) {
            FlowController.back();
            return;
          }
          setState(() {});
          FlowController.pageIndex.value++;
        },
        borderRadius: .circular(30),
        child: AnimatedContainer(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
              borderRadius: .circular(30),
              border: .all(width: pixel(context).clamp(1.2, 1.5), color: selected ? Colors.white : Colors.transparent)
          ),
          child: Center(
            child: NaNumText(
              '${days.day}',
              isMonth ? Colors.white : Colors.white.withAlpha(80),
              18,
            ),
          ),
          duration: Duration(milliseconds: 150),
        ),
      ),
    );
  }

  Widget titleText() =>
      Row(
        mainAxisSize: .min,
        children: [
          SizedBox(width: 12),
          year(),
          month(),
          Icon(Icons.arrow_drop_down, size: 20, color: Colors.white),
        ],
      );

  Widget month() =>
      basePopUp(
        '${birth.month}',
        20,
        List.generate(12, (index) => item(index + 1)),
            (value) {
          FlowController.user.value = FlowController.user.value.getDate(
              month: value,
              day: 1
          );
          setState(() {});
        },
      );

  Widget year() =>
      basePopUp(
        '${birth.year}.',
        -10,
        List.generate(99, (index) => item(now.year - index)),
            (value) {
          FlowController.user.value = FlowController.user.value.getDate(
              year: value,
              day: 1
          );
          setState(() {});
        },
      );

  PopupMenuItem item(value) =>
      PopupMenuItem(
        value: value,
        child: Center(child: NaNumText('${value}', Colors.white, 20)),
      );

  Widget basePopUp(text, double x, list, onChange) =>
      PopupMenuButton(
        clipBehavior: .hardEdge,
        color: background.first,
        child: NaNum600Text(text, Colors.white, 27),
        itemBuilder: (context) => list,
        constraints: BoxConstraints(maxWidth: 80, maxHeight: 350),
        offset: Offset(x, 38),
        onSelected: onChange,
      );
}
