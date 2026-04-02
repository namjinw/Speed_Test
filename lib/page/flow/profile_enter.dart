import 'dart:io';
import 'dart:math';

import 'package:check2/controller/flow_controller.dart';
import 'package:check2/util/base_widget.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../user/user.dart';

class ProfileEnter extends StatefulWidget {
  const ProfileEnter({super.key});

  @override
  State<ProfileEnter> createState() => _ProfileEnterState();
}

class _ProfileEnterState extends State<ProfileEnter> {
  User get user => FlowController.user.value;

  Future<void> getImage() async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: .gallery);
    print(image);

    if (image != null) {
      FlowController.user.value.profile = image.path;
      await FlowController.saveUser();
      if (FlowController.backIndex != null) {
        FlowController.back();
        return;
      }
      FlowController.pageIndex.value++;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 55,
      right: 55,
      top: 300,
      child: Column(
        mainAxisAlignment: .center,
        children: [profile(), SizedBox(height: 90), button()],
      ),
    );
  }

  Widget button() => Container(
    width: 205,
    height: 60,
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
          blurRadius: 12,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(60),
        onTap: () async {
          getImage();
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.image_outlined, size: 30, color: Colors.white),
            SizedBox(width: 6),
            nanumText('갤러리에서 선택', Colors.white, 17),
          ],
        ),
      ),
    ),
  );

  Widget profile() => CircleAvatar(
    radius: 50,
    child: Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: user.profile.startsWith('assets')
              ? AssetImage(user.profile)
              : FileImage(File(user.profile)),
        ),
      ),
    ),
  );
}
