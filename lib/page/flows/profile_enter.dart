import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../../model/user.dart';

class ProfileEnter extends StatefulWidget {
  const ProfileEnter({super.key});

  @override
  State<ProfileEnter> createState() => _ProfileEnterState();
}

class _ProfileEnterState extends State<ProfileEnter> {
  User get user => FlowController.user.value;

  Future<void> getImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
    );

    if (file != null) {
      FlowController.user.value.profile = file.path;
      await FlowController.saveUser(user);
      FlowController.pageIndex.value++;
      setState(() {});
    }

    print(user.profile);

    if (FlowController.backIndex != null) {
      FlowController.back();
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 60,
      right: 60,
      top: 315,
      child: Column(mainAxisAlignment: .center, children: [profileItem(), SizedBox(height: 55,), button()]),
    );
  }

  Widget button() => Container(
    width: 180,
    height: 55,
    decoration: BoxDecoration(
      borderRadius: .circular(55),
      boxShadow: [
        BoxShadow(
          color: buttonColor.first.withAlpha(80),
          offset: Offset(0, 10),
          blurRadius: 18,
        ),
      ],
      gradient: LinearGradient(
        colors: buttonColor,
        stops: [0.0, 0.9],
        begin: .topLeft,
        end: .bottomCenter,
      ),
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(55),
        onTap: () async {
          getImage();
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            NaNumText('이미지 선택하기', Colors.white, 17),
          ],
        ),
      ),
    ),
  );

  Widget profileItem() => Container(
    width: 150,
    height: 150,
    decoration: BoxDecoration(
      borderRadius: .circular(150),
      border: .all(width: 1.5, color: Colors.white.withAlpha(200)),
      image: DecorationImage(
        image: user.profile.startsWith('assets')
            ? AssetImage(user.profile)
            : FileImage(File(user.profile)),
        fit: .cover,
      ),
    ),
  );
}
