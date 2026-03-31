import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class NameEnter extends StatefulWidget {
  const NameEnter({super.key});

  @override
  State<NameEnter> createState() => _NameEnterState();
}

class _NameEnterState extends State<NameEnter> {
  final TextEditingController name = TextEditingController(
    text: FlowController.user.value.name,
  );

  void valid(String text) {
    if (text.isEmpty) {
      ShowSnackerBar(context, Icons.error_outline, '이름을 입력해주세요!');
      return;
    }
    if (text.length < 2 || text.length > 20) {
      ShowSnackerBar(context, Icons.error_outline, '이름은 최소 2자에서 최대 20지 이상까지만 입력가능합니다!');
      return;
    }

    FlowController.user.value.name = text;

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
            baseFiled(context, name, '이름을 입력해주세요.', () => valid(name.text)),
          ],
        ),
      ),
    );
  }
}
