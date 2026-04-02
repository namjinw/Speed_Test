import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../user/user.dart';

class NameEnter extends StatefulWidget {
  const NameEnter({super.key});

  @override
  State<NameEnter> createState() => _NameEnterState();
}

class _NameEnterState extends State<NameEnter> {
  User get user => FlowController.user.value;
  final TextEditingController name = TextEditingController(
    text: FlowController.user.value.name,
  );

  Future<void> valid(String text) async {
    if (text.isEmpty) {
      ShowSnackerBar(context, Icons.error_outline, '이름을 입력해주세요!');
      return;
    }
    if (text.length < 2 || text.length > 20) {
      ShowSnackerBar(context, Icons.error_outline, '이름은 최소 2자에서 20자 이내여야합니다!');
      return;
    }

    FlowController.user.value.name = text;
    await FlowController.saveUser();
    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }

    FlowController.pageIndex.value++;
  }

  @override
  void dispose() {
    name.dispose();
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
          baseFiled(context, name, '이름을 입력해주세요', () => valid(name.text)),
        ],
      ),
    );
  }
}
