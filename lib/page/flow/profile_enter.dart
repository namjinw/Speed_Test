import 'dart:io';

import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/model/user.dart';
import 'package:dvas/utils/base_widget.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class ProfileEnter extends StatefulWidget {
  const ProfileEnter({super.key});

  @override
  State<ProfileEnter> createState() => _ProfileEnterState();
}

class _ProfileEnterState extends State<ProfileEnter> {
  User get user => FlowController.user.value;

  Future<void> getImage(ImageSource source) async {
    ImagePicker picker = ImagePicker();
    XFile? file = await picker.pickImage(source: source);
    if (file != null) {
      FlowController.user.value.profile = file.path;
      if (FlowController.backIndex != null) {
        FlowController.back();
        return;
      }
      FlowController.pageIndex.value++;
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 325,
      child: Column(children: [profile(), SizedBox(height: 75), button()]),
    );
  }

  Widget button() => Container(
    width: 200,
    height: 55,
    decoration: BoxDecoration(
      borderRadius: .circular(60),
      gradient: LinearGradient(
        colors: buttonColor,
        begin: .topLeft,
        end: .bottomCenter,
        stops: [0.1, 0.9],
      ),
      boxShadow: [
        BoxShadow(
          color: buttonColor.first.withAlpha(50),
          blurRadius: 15,
          offset: Offset(0, 15),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(60),
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => bottomSheet(context),
          );
        },
        child: Row(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [nanumText('이미지 선택하기', Colors.white, 18)],
        ),
      ),
    ),
  );

  Widget bottomSheet(context) => SafeArea(
    child: Container(
      width: sizew(context),
      height: 160,
      decoration: BoxDecoration(color: background.first),
      child: Column(
        children: [
          sheetButton(Icons.image_outlined, '갤러리에서 가져오기', ImageSource.gallery),
          sheetButton(
            Icons.camera_alt_outlined,
            '카메라 촬영하기',
            ImageSource.camera,
          ),
        ],
      ),
    ),
  );

  Widget sheetButton(icon, text, ImageSource source) => Expanded(
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          await getImage(source);
          Navigator.pop(context);
          setState(() {});
        },
        child: Container(
          padding: .symmetric(horizontal: 25),
          width: sizew(context),
          alignment: .centerLeft,
          child: Row(
            children: [
              Icon(icon, size: 35, color: Colors.white),
              SizedBox(width: 15),
              noto600Text(text, Colors.white, 20),
            ],
          ),
        ),
      ),
    ),
  );

  Widget profile() => Container(
    width: 150,
    height: 150,
    decoration: BoxDecoration(
      shape: .circle,
      border: .all(width: pixel(context).clamp(1.3, 1.4), color: Colors.white),
      image: user.profile != null
          ? DecorationImage(image: FileImage(File(user.profile!)))
          : null,
    ),
    child: user.profile == null
        ? Center(child: noto600Text('프로필 추가', Colors.white, 18))
        : null,
  );
}
