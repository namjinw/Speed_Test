import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

AlertDialog baseAlertDialog(context, text, closeText, okText) => AlertDialog(
  backgroundColor: background.first.withAlpha(200),
  title: Center(
    child: SizedBox(
      width: 170,
      child: Image.asset('assets/images/Daily Tarot.png'),
    ),
  ),
  content: Column(
    mainAxisSize: .min,
    children: [Center(child: noto600Text(text, Colors.white, 18))],
  ),
  actionsOverflowAlignment: .center,
  actions: [
    alertButton(context, false, closeText),
    alertButton(context, true, okText),
  ],
);

Widget alertButton(context, success, text) => Container(
  width: 120,
  height: 40,
  decoration: BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: buttonColor.first.withAlpha(120),
        blurRadius: 5,
        offset: Offset(0, 5),
      ),
    ],
    borderRadius: .circular(8),
    color: success ? buttonColor.first : null,
    gradient: success
        ? null
        : LinearGradient(
            colors: background,
            begin: .topLeft,
            end: .bottomRight,
          ),
  ),
  child: Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: () {
        Navigator.pop(context, success);
      },
      borderRadius: .circular(8),
      child: Center(
        child: Text(
          text,
          textAlign: .center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: .w600,
            fontFamily: noto,
          ),
        ),
      ),
    ),
  ),
);

Widget baseFiled(context, TextEditingController controller, label, valid) =>
    TextFormField(
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(' '))],
      onEditingComplete: () {
        valid();
        FocusScope.of(context).unfocus();
      },
      style: TextStyle(
        color: Colors.white,
        fontFamily: noto,
        fontSize: 15,
        fontWeight: .w500,
      ),
      cursorColor: Colors.white,
      controller: controller,
      decoration: InputDecoration(
        border: .none,
        hintText: label,
        hintStyle: TextStyle(
          color: Colors.white.withAlpha(150),
          fontFamily: noto,
          fontSize: 15,
          fontWeight: .w500,
        ),
        contentPadding: .symmetric(horizontal: 25, vertical: 15),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.2, 1.3),
            color: Colors.white,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.1, 1.3),
            color: Colors.white.withAlpha(180),
          ),
        ),
      ),
    );

Text nanumText(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontSize: size, fontWeight: .w700),
);

Text nanum600Text(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontSize: size, fontWeight: .w600),
);

Text notoText(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w700,
    fontFamily: noto,
  ),
);

Text noto600Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w600,
    fontFamily: noto,
  ),
);

Text noto500Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w500,
    fontFamily: noto,
  ),
);

Widget cloudWidget() => SizedBox(
  height: 300,
  child: Stack(
    children: [
      cloudItem(-15, 70),
      cloudItem(-85, 40),
      cloudItem(195, 60, flip: true),
      cloudItem(175, -5, flip: true),
      cloudItem(5, -30),
    ],
  ),
);

Widget cloudItem(double right, double bottom, {flip = false}) => Positioned(
  right: right,
  bottom: bottom,
  child: Transform.flip(
    flipX: flip,
    child: SizedBox(width: 240, child: Image.asset('assets/images/cloud.png')),
  ),
);
