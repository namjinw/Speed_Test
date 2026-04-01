import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/model/user.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

class NameEnter extends StatefulWidget {
  const NameEnter({super.key});

  @override
  State<NameEnter> createState() => _NameEnterState();
}

class _NameEnterState extends State<NameEnter> {
  late final TextEditingController name;

  @override
  void initState() {
    super.initState();
    name = TextEditingController(
      text: FlowController.user.value.name
    );
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> valid(String text) async {
    if (text.isEmpty) {
      ShowSnackBar(context, Icons.error_outline, '이름을 입력해주세요!');
      return;
    }
    if (text.length < 2 || text.length > 100) {
      ShowSnackBar(context, Icons.error_outline, '이름은 최소 2장에서 최대 20자 이내여야합니다!');
      return;
    }

    FlowController.user.value.name = text;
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
          baseFlied(context, name, '이름을 입력해주세요.', () => valid(name.text)),
        ],
      ),
    );
  }
}
