import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
      ShowSnackerBar(
        context,
        Icons.error_outline,
        '이름은 최소 2자에서 최대 20자 이내여야합니다!',
      );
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
      top: 310,
      child: Column(
        children: [
          baseFiled(context, name, '이름을 입력해주세요.', () => valid(name.text)),
        ],
      ),
    );
  }
}
