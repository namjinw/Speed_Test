import 'package:flutter/material.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class SoulTimePicker extends StatefulWidget {
  const SoulTimePicker({super.key});

  @override
  State<SoulTimePicker> createState() => _SoulTimePickerState();
}

class _SoulTimePickerState extends State<SoulTimePicker> {
  final DateTime now = DateTime.now();
  DateTime selected = DateTime(DateTime.now().year, 1, 1);

  final FixedExtentScrollController yearController =
      FixedExtentScrollController(initialItem: 100);

  int getDay(DateTime nowMonth) {
    return DateTime(nowMonth.year, nowMonth.month + 1, 0).day;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: sizew(context),
        height: 310,
        padding: .only(left: 20, right: 20, bottom: 10, top: 20),
        decoration: BoxDecoration(
          borderRadius: .circular(16),
          gradient: LinearGradient(
            colors: background,
            begin: .topLeft,
            end: .bottomRight,
            stops: [0.0, 0.5],
          ),
        ),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisAlignment: .spaceBetween,
          children: [
            Noto600Text('생년월일 선택', Colors.white, 20),
            picker(),
            buttons(),
          ],
        ),
      ),
    );
  }

  Widget buttons() => Row(
    mainAxisAlignment: .end,
    children: [
      TextButton(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size(0, 0)),
          padding: WidgetStateProperty.all(
            .symmetric(horizontal: 16, vertical: 5),
          ),
        ),
        onPressed: () {
          Navigator.pop(context);
        },
        child: Noto600Text('취소', Colors.white, 18),
      ),
      TextButton(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size(0, 0)),
          padding: WidgetStateProperty.all(
            .symmetric(horizontal: 16, vertical: 5),
          ),
        ),
        onPressed: () {
          if (selected.isAfter(now)) {
            showDialog(
              context: context,
              builder: (context) =>
                  baseDialog(context, '오늘 날짜보다\n 이전 날짜만 선택 \n가능합니다.', '확인'),
            );
            return;
          }
          SoulController.birth.value = selected;
          setState(() {});
          Navigator.pop(context);
        },
        child: Noto600Text('선택', Colors.white, 18),
      ),
    ],
  );

  Widget picker() => Container(
    width: sizew(context),
    height: 190,
    decoration: BoxDecoration(
      border: .symmetric(
        horizontal: BorderSide(width: 1, color: Colors.white.withAlpha(60)),
      ),
    ),
    child: Row(children: [yearPicker(), monthPicker(), dayPicker()]),
  );

  Widget yearPicker() => Expanded(
    child: basePicker(
      ListWheelChildLoopingListDelegate(
        children: .generate(
          101,
          (index) => Center(
            child: Noto600Text(
              '${now.year - 100 + index}',
              now.year - 100 + index == selected.year
                  ? Colors.white
                  : Colors.white.withAlpha(100),
              22,
            ),
          ),
        ),
      ),
      (int value) {
        selected = DateTime(
          now.year - 100 + value,
          selected.month,
          selected.day,
        );
        setState(() {});
      },
      controller: yearController,
    ),
  );

  Widget monthPicker() => Expanded(
    child: basePicker(
      ListWheelChildLoopingListDelegate(
        children: .generate(
          12,
          (index) => Center(
            child: Noto600Text(
              '${index + 1}',
              index + 1 == selected.month
                  ? Colors.white
                  : Colors.white.withAlpha(100),
              22,
            ),
          ),
        ),
      ),
      (int value) {
        selected = DateTime(selected.year, value + 1, selected.day);
        setState(() {});
      },
    ),
  );

  Widget dayPicker() => Expanded(
    child: basePicker(
      ListWheelChildLoopingListDelegate(
        children: .generate(
          getDay(selected),
          (index) => Center(
            child: Noto600Text(
              '${index + 1}',
              index + 1 == selected.day
                  ? Colors.white
                  : Colors.white.withAlpha(100),
              22,
            ),
          ),
        ),
      ),
      (int value) {
        selected = DateTime(selected.year, selected.month, value + 1);
        setState(() {});
      },
    ),
  );

  Widget basePicker(child, onchange, {controller}) => Stack(
    alignment: .center,
    children: [
      ListWheelScrollView.useDelegate(
        onSelectedItemChanged: onchange,
        controller: controller,
        perspective: 0.003,
        diameterRatio: 120,
        itemExtent: 60,
        physics: FixedExtentScrollPhysics(),
        childDelegate: child,
      ),
      overlay(),
    ],
  );

  Widget overlay() => Container(
    width: 14,
    height: 60,
    decoration: BoxDecoration(
      border: .symmetric(
        horizontal: BorderSide(width: 2, color: Colors.white.withAlpha(180)),
      ),
    ),
  );
}
