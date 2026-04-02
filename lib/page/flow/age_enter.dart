import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../user/user.dart';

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
      ShowSnackerBar(context, Icons.error_outline, '나이를 입력해주세요!');
      return;
    }
    if (int.tryParse(text) == null) {
      ShowSnackerBar(context, Icons.error_outline, '나이에 숫자만을 입력해주세요!');
      return;
    }
    if (int.parse(text) < 0  || int.parse(text) > 120) {
      ShowSnackerBar(context, Icons.error_outline, '나이는 최소 1살에서 최대 120살 이내여야합니다!');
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
  void dispose() {
    age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 320,
      child: Column(
        mainAxisAlignment: .spaceBetween,
        children: [
          baseFiled(context, age, '나이를 입력해주세요', () => valid(age.text)),
        ],
      ),
    );
  }
}
