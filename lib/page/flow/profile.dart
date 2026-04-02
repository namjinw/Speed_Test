import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/model/user.dart';
import 'package:job/util/base_widget.dart';
import 'package:job/util/util.dart';

class ProfileEnter extends StatefulWidget {
  const ProfileEnter({super.key});

  @override
  State<ProfileEnter> createState() => _ProfileEnterState();
}

class _ProfileEnterState extends State<ProfileEnter> {
  User get user => FlowController.user.value;

  Future<void> getImage() async {
    ImagePicker picker = ImagePicker();

    XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      FlowController.user.value.profile = file.path;
      await FlowController.saveUser();

      if (FlowController.backIndex != null) {
        FlowController.back();
        return;
      }

      FlowController.pageIndex.value++;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: 290,
      child: Column(
        mainAxisSize: .min,
        children: [profile(), SizedBox(height: 80), buttons()],
      ),
    );
  }

  Widget buttons() => Row(
    mainAxisAlignment: .center,
    children: [
      button(() async {}, '갤러리에서 선택', buttonColor.first),
      SizedBox(width: 15),
      button(
        () => FlowController.pageIndex.value++,
        '기본 이미지 사용',
        Colors.white.withAlpha(20),
      ),
    ],
  );

  Widget button(ontap, text, color) => Container(
    width: 155,
    height: 55,
    decoration: BoxDecoration(
      borderRadius: .circular(60),
      color: color,
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(60),
        onTap: ontap,
        child: Row(
          mainAxisAlignment: .center,
          children: [noto600Text(text, Colors.white, 17)],
        ),
      ),
    ),
  );

  Widget profile() => Container(
    width: 150,
    height: 150,
    clipBehavior: .hardEdge,
    decoration: BoxDecoration(
      borderRadius: .circular(150),
      color: Colors.white.withAlpha(50),
      image: DecorationImage(
        image: user.profile.startsWith('assets')
            ? AssetImage(user.profile)
            : FileImage(File(user.profile)),
      ),
    ),
  );
}
