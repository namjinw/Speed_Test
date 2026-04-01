import 'package:flutter/material.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class SoulPickerDialog extends StatefulWidget {
  const SoulPickerDialog({super.key});

  @override
  State<SoulPickerDialog> createState() => _SoulPickerDialogState();
}

class _SoulPickerDialogState extends State<SoulPickerDialog> {
  final DateTime now = DateTime.now();
  DateTime selected = DateTime(DateTime.now().year, 1, 1);

  final FixedExtentScrollController _controller = FixedExtentScrollController(
    initialItem: 100,
  );

  int getDays(DateTime nowMonth) {
    return DateTime(nowMonth.year, nowMonth.month + 1, 0).day;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: .symmetric(horizontal: 25, vertical: 15),
        height: 300,
        decoration: BoxDecoration(
          borderRadius: .circular(15),
          gradient: LinearGradient(
            colors: background,
            begin: .topLeft,
            end: .bottomRight,
            stops: [0.0, 0.6],
          ),
        ),
        child: content(),
      ),
    );
  }

  Widget content() => Column(
    crossAxisAlignment: .start,
    mainAxisAlignment: .spaceBetween,
    children: [
      noto500Text('생년월일 선택', Colors.white, 21),
      SizedBox(height: 5),
      picker(),
      buttons(),
    ],
  );

  Widget buttons() => Row(
    mainAxisAlignment: .end,
    children: [
      buttonItem(() => Navigator.pop(context), '취소'),
      buttonItem(() {
        if (selected.isAfter(now)) {
          showDialog(
            context: context,
            builder: (context) =>
                baseDialog(context, '오늘 날짜보다 이전 날짜를 입력해주세요.', '확인'),
          );
          return;
        }
        SoulController.soulBirth.value = selected;

        Navigator.pop(context);
      }, '선택'),
    ],
  );

  Widget buttonItem(ontap, text) =>
      TextButton(onPressed: ontap, child: noto600Text(text, Colors.white, 17));

  Widget picker() => Container(
    height: 180,
    width: sizew(context),
    decoration: BoxDecoration(
      border: .symmetric(
        horizontal: BorderSide(
          width: pixel(context).clamp(1.2, 1.3),
          color: Colors.white.withAlpha(90),
        ),
      ),
    ),
    child: Row(
      children: [
        Expanded(child: yearPicker()),
        Expanded(child: monthPicker()),
        Expanded(child: dayPicker()),
      ],
    ),
  );

  Widget dayPicker() => basePicker(
    ListWheelChildLoopingListDelegate(
      children: .generate(
        getDays(selected),
        (index) => Center(
          child: noto600Text(
            '${index + 1}',
            index + 1 == selected.day
                ? Colors.white
                : Colors.white.withAlpha(100),
            20,
          ),
        ),
      ),
    ),
    (int value) {
      selected = DateTime(selected.year, selected.month, value + 1);
      setState(() {});
    },
  );

  Widget monthPicker() => basePicker(
    ListWheelChildLoopingListDelegate(
      children: .generate(
        12,
        (index) => Center(
          child: noto600Text(
            '${index + 1}',
            index + 1 == selected.month
                ? Colors.white
                : Colors.white.withAlpha(100),
            20,
          ),
        ),
      ),
    ),
    (int value) {
      selected = DateTime(selected.year, value + 1, selected.day);
      print(selected);
      setState(() {});
    },
  );

  Widget yearPicker() => basePicker(
    ListWheelChildLoopingListDelegate(
      children: .generate(
        101,
        (index) => Center(
          child: noto600Text(
            '${now.year - 100 + index}',
            now.year - 100 + index == selected.year
                ? Colors.white
                : Colors.white.withAlpha(100),
            20,
          ),
        ),
      ),
    ),
    (int value) {
      print(value);
      selected = DateTime(now.year - 100 + value, selected.month, selected.day);
      print(selected);
      setState(() {});
    },
    controller: _controller,
  );

  Widget basePicker(child, onChange, {controller}) => Stack(
    alignment: .center,
    children: [
      ListWheelScrollView.useDelegate(
        physics: FixedExtentScrollPhysics(),
        perspective: 0.003,
        diameterRatio: 120,
        itemExtent: 60,
        controller: controller,
        childDelegate: child,
        onSelectedItemChanged: onChange,
      ),
      overlay(),
    ],
  );

  Widget overlay() => IgnorePointer(
    ignoring: true,
    child: Container(
      height: 60,
      width: 15,
      decoration: BoxDecoration(
        border: .symmetric(
          horizontal: BorderSide(width: 2, color: Colors.white.withAlpha(120)),
        ),
      ),
    ),
  );
}
