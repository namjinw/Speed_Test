import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';

class AgeEnter extends StatefulWidget {
  const AgeEnter({super.key});

  @override
  State<AgeEnter> createState() => _AgeEnterState();
}

class _AgeEnterState extends State<AgeEnter> {
  final TextEditingController age = TextEditingController(
    text: FlowController.user.value.age == null
        ? ''
        : FlowController.user.value.age.toString(),
  );

  void valid(String text) {
    if (text.isEmpty) {
      ShowSnackerBar(context, Icons.error_outline, '나이를 입력해주세요!');
      return;
    }
    if (int.tryParse(text) == null) {
      ShowSnackerBar(
        context,
        Icons.error_outline,
        '나이에 숫자만을 입력해주세요!',
      );
      return;
    }
    if (int.parse(text) < 0 || int.parse(text) > 120) {
      ShowSnackerBar(
        context,
        Icons.error_outline,
        '나이는 최소 1살에서 최대 120살 이내로 입력해주세요!',
      );
      return;
    }

    FlowController.user.value.age = int.parse(text);

    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }

    FlowController.pageIndex.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 310,
      child: Column(
        children: [
          baseFiled(context, age, '나이를 입력해주세요.', () => valid(age.text)),
        ],
      ),
    );
  }
}
