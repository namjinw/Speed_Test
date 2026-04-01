import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class AgeEnter extends StatefulWidget {
  const AgeEnter({super.key});

  @override
  State<AgeEnter> createState() => _AgeEnterState();
}

class _AgeEnterState extends State<AgeEnter> {
  User get user => FlowController.user.value;
  final TextEditingController age = TextEditingController(
    text: FlowController.user.value.age == null ? '' : FlowController.user.value.age.toString(),
  );

  Future<void> valid(String text) async {
    if (text.isEmpty) {
      ShowSnackBar(context, Icons.error_outline, '나이를 입력해주세요!');
      return;
    }
    if (int.tryParse(text) == null) {
      ShowSnackBar(context, Icons.error_outline, '나이는 숫자만 입력가능합니다!');
      return;
    }

    if (int.parse(text) < 0 || int.parse(text) > 100) {
      ShowSnackBar(context, Icons.error_outline, '나이는 최소 1살부터 최대 100살 이내여야합니다!!');
      return;
    }

    FlowController.user.value.age = int.parse(text);
    await FlowController.saveUser(FlowController.user.value);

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
      top: 325,
      child: Column(
        mainAxisSize: .min,
        children: [
          baseFlied(context, age, '나이를 입력해주세요.', () => valid(age.text)),
        ],
      ),
    );
  }
}
