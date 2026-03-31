import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class AgeEnter extends StatefulWidget {
  const AgeEnter({super.key});

  @override
  State<AgeEnter> createState() => _AgeEnterState();
}

class _AgeEnterState extends State<AgeEnter> {
  final TextEditingController age = TextEditingController(
    text: FlowController.user.value.age == null ? '' : FlowController.user.value.age.toString(),
  );

  void valid(String text) {
    if (text.isEmpty) {
      ShowSnackerBar(context, Icons.error_outline, '나이를 입력해주세요!');
      return;
    }
    if (int.tryParse(text) == null) {
      ShowSnackerBar(context, Icons.error_outline, '나이는 숫자만 입력이 가능합니다!');
      return;
    }
    if (int.parse(text) < 0 || int.parse(text) > 100) {
      ShowSnackerBar(context, Icons.error_outline, '나이는 최소 1살에서 최대 100살 이내여야합니다!');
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
      top: 315,
      child: Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            baseFiled(context, age, '나이를 입력해주세요.', () => valid(age.text)),
          ],
        ),
      ),
    );
  }
}
