import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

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

  Future<void> valid(String text) async {
    if (text.isEmpty) {
      ShowSanckerBar(context, Icons.error_outline, '나이를 입력해주세요!');
      return;
    }
    if (int.tryParse(text) == null) {
      ShowSanckerBar(context, Icons.error_outline, '나이에 숫자만을 입력해주세요!');
      return;
    }
    if (int.parse(text) < 0 || int.parse(text) > 120) {
      ShowSanckerBar(
        context,
        Icons.error_outline,
        '나이는 최소 1살부터 최대 120살 이내만 입력이 가능합니다!',
      );
      return;
    }

    FlowController.user.value.age = int.parse(text);
    await FlowController.saveUser();

    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }

    FlowController.pageIndex.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 60,
      right: 60,
      top: 310,
      child: Column(
        mainAxisSize: .min,
        children: [
          baseFiled(context, age, '나이를 입력해주세요.', () => valid(age.text)),
        ],
      ),
    );
  }
}
